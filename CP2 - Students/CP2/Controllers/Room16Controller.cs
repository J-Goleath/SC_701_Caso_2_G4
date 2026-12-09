using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.CodeAnalysis;
using Microsoft.CodeAnalysis.CSharp.Scripting;
using Microsoft.CodeAnalysis.Scripting;

namespace CP2.Controllers
{
    [Authorize]
    public class Room16Controller : Controller
    {
        // Versiones correctas de los seis ejercicios.
        private static readonly Dictionary<int, string> Exercises = new()
        {
            [1] = """
                int result = 1;

                for (int i = 0; i < 5; i++)
                {
                    result *= 2;
                }

                Console.WriteLine(result);
                """,

            [2] = """
                int[] values = { 8, 12, 16, 20, 24 };

                var result = values
                    .Where(x => x % 3 == 0)
                    .Sum() * 2;

                Console.WriteLine(result);
                """,

            [3] = """
                int Calculate(int n)
                {
                    if (n <= 1)
                        return 0;

                    return n + Calculate(n - 2);
                }

                Console.WriteLine(Calculate(8) - 2);
                """,

            [4] = """
                Func<int, int> square = x => x * x;

                int number = 3;

                int result = square(square(number));

                Console.WriteLine(result);
                """,

            [5] = """
                int number = 0b00000111;

                int result = number << 3;

                Console.WriteLine(result);
                """,

            [6] = """
                int[] numbers = { 3, 7, 9, 14, 21 };

                int total = 0;

                foreach (int n in numbers)
                {
                    if (n % 7 == 0)
                        total += n;
                }

                Console.WriteLine(total);
                """
        };

        // Versiones con errores intencionales.
        private static readonly Dictionary<int, string> BrokenExercises =
            new()
            {
                [1] = Exercises[1].Replace(
                    "i++", "i+"),

                [2] = Exercises[2].Replace(
                    "x % 3 == 0",
                    "x % 3 = 0"),

                [3] = Exercises[3].Replace(
                    "Calculate(n - 2);",
                    "Calculate(n - 2;"),

                [4] = Exercises[4].Replace(
                    "x => x * x",
                    "x -> x * x"),

                [5] = Exercises[5].Replace(
                    "number << 3",
                    "number <<< 3"),

                [6] = Exercises[6].Replace(
                    "n % 7 == 0",
                    "n % 7 = 0")
            };

        // Configuración del compilador C#.
        private static readonly ScriptOptions Options =
            ScriptOptions.Default
                .AddReferences(typeof(Enumerable).Assembly)
                .AddImports(
                    "System",
                    "System.Linq",
                    "System.Collections.Generic"
                );

        // Mostrar la habitación especial.
        [HttpGet]
        public IActionResult Index()
        {
            return View("~/Views/Rooms/Room16.cshtml");
        }

        // Ignorar diferencias de espacios y saltos de línea.
        private static string Normalize(string code)
        {
            return string.Concat(
                code.Where(c => !char.IsWhiteSpace(c))
            );
        }

        // Ejecutar únicamente los fragmentos autorizados.
        private static async Task<int> RunExerciseAsync(
            string approvedCode)
        {
            const string prefix = "Console.WriteLine(";

            int start = approvedCode.LastIndexOf(
                prefix,
                StringComparison.Ordinal
            );

            string expression = approvedCode
                .Substring(start + prefix.Length)
                .Trim();

            expression = expression.Substring(
                0,
                expression.Length - 2
            );

            string script =
                approvedCode.Substring(0, start)
                + "\nreturn " + expression + ";";

            return await CSharpScript.EvaluateAsync<int>(
                script,
                Options
            );
        }

        // Compilar y ejecutar desde la consola.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Execute(
            [FromBody] ExecuteRequest? request)
        {
            if (request == null ||
                string.IsNullOrWhiteSpace(request.Code))
            {
                return Json(new
                {
                    success = false,
                    output = "Debes ingresar código C#."
                });
            }

            if (!Exercises.TryGetValue(
                request.ChallengeId,
                out string? approvedCode))
            {
                return Json(new
                {
                    success = false,
                    output = "Ejercicio no encontrado."
                });
            }

            if (request.Code.Length > 10000)
            {
                return Json(new
                {
                    success = false,
                    output = "El fragmento supera el tamaño permitido."
                });
            }

            string brokenCode =
                BrokenExercises[request.ChallengeId];

            string submittedCode =
                Normalize(request.Code);

            try
            {
                // Detectar el error intencional del ejercicio.
                if (submittedCode == Normalize(brokenCode))
                {
                    var script = CSharpScript.Create(
                        brokenCode,
                        Options
                    );

                    var errors = script.Compile()
                        .Where(d =>
                            d.Severity == DiagnosticSeverity.Error)
                        .Select(d =>
                            $"{d.Id}: {d.GetMessage()}")
                        .ToArray();

                    return Json(new
                    {
                        success = false,

                        output = errors.Length > 0
                            ? "Error de compilación:\n\n"
                                + string.Join("\n", errors)
                            : "El código necesita una corrección."
                    });
                }

                // Rechazar fragmentos no autorizados.
                if (submittedCode != Normalize(approvedCode))
                {
                    return Json(new
                    {
                        success = false,

                        output =
                            "La corrección todavía no coincide con la solución esperada. Revisa el fragmento."
                    });
                }

                // Ejecutar el código corregido.
                int result = await RunExerciseAsync(
                    approvedCode
                );

                return Json(new
                {
                    success = true,

                    output =
                        $"Compilación correcta.\n\n{result}"
                });
            }
            catch (CompilationErrorException ex)
            {
                return Json(new
                {
                    success = false,

                    output =
                        "Error de compilación:\n\n"
                        + string.Join(
                            "\n",
                            ex.Diagnostics.Select(
                                d => $"{d.Id}: {d.GetMessage()}"
                            )
                        )
                });
            }
            catch (Exception)
            {
                return Json(new
                {
                    success = false,

                    output =
                        "Ocurrió un error durante la ejecución."
                });
            }
        }

        // Validar el resultado ingresado por el jugador.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Validate(
            [FromBody] ValidateRequest? request)
        {
            if (request == null ||
                !ModelState.IsValid ||
                !Exercises.TryGetValue(
                    request.ChallengeId,
                    out string? approvedCode))
            {
                return Json(new
                {
                    success = false
                });
            }

            try
            {
                int expectedResult =
                    await RunExerciseAsync(approvedCode);

                return Json(new
                {
                    success =
                        request.Answer == expectedResult
                });
            }
            catch (Exception)
            {
                return Json(new
                {
                    success = false
                });
            }
        }

        // Datos recibidos desde la consola.
        public class ExecuteRequest
        {
            public int ChallengeId { get; set; }

            public string? Code { get; set; }
        }

        // Datos recibidos al validar el resultado.
        public class ValidateRequest
        {
            public int ChallengeId { get; set; }

            public int Answer { get; set; }
        }
    }
}