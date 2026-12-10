using CP2.Architecture;
using CP2.Architecture.Providers;
using CP2.COR;
using CP2.Data.Global;
using CP2.Data.Models;
using Microsoft.EntityFrameworkCore;
using System.Globalization;
using System.Text;
using System.Text.Json;

namespace CP2.Core;

public interface IRoomsBusiness
{
    Task<bool> SolutionIndexAsync(string code);
    Task<bool> SolutionRoom1Async(int num);
    Task<bool> SolutionRoom2Async(string code);
    Task<bool> SolutionRoom3Async(string code);
    Task<bool> SolutionRoom4Async(string code);
    Task<bool> SolutionRoom5Async();
    Task<bool> SolutionRoom6Async(int num);
    Task<bool> SolutionRoom7Async(string code);
    Task<bool> SolutionRoom8Async();
    Task<bool> SolutionRoom9Async(string code);
    Task<bool> SolutionRoom10Async(string code);
    Task<bool> SolutionRoom11Async(string code, string? orderedPieces);
    Task<bool> SolutionRoom12Async(string code);
    Task<bool> SolutionRoom13Async(string code);
    Task<bool> SolutionRoom14Async(string code);
    Task<bool> CanExitTheRoomsAsync(string? boardOrder);
}

public class RoomsBusiness(
    IRestProvider restProvider,
    SecureHashService secureHashService,
    IReadOnlyDictionary<int, string> roomConfigs,
    FoodbankContext foodbankContext) : RoomsBase(restProvider, secureHashService, roomConfigs), IRoomsBusiness
{
    private readonly IRestProvider _restProvider = restProvider;
    private readonly FoodbankContext _foodbankContext = foodbankContext;

    // ===== Room 4: sopa de letras "OOP Puzzle" (copia de wwwroot/media/puzzle.png) =====
    // Cada string es una fila (Row 1..25) y cada letra una columna (A..Y).
    private static readonly string[] Room4Grid =
    [
        "PSCLCLVIGOQZXNJOLUXDPFFIE",
        "UOJNYEBSXSYAWVQTEQJKBARNU",
        "UGLOFHGWDVGWZRUXWDBKMJCCB",
        "SBGIAARSMMTBPLHGEAQJRAVOD",
        "AQOPMJSVIBDXWRABETOWPEYRB",
        "ATQGOOBACQJBFTLIWBZSUSWHZ",
        "IHUGQTRPWYCRBNQHLLLHHDNET",
        "PXKQVBGFKICAATWFVAIIRRXRA",
        "FKZHVHAVIWBPEWUUMKLFXOCEC",
        "YMCICVITHSGNIZKIMUOGYAJNY",
        "DJWQMXJCPMMWZFEKNMWIQEBCD",
        "OOIOCMPEJXTOTNKVIHDZTIGIU",
        "KZUJDHJIFWKCTXIIFMCGYUGAQ",
        "QJHBGBINNDBOCLJUOCOQFHRUS",
        "EAYJUPUJENXJNABSTRACCIONT",
        "FYLTTSMOIQFFAVJWCEBREJKHM",
        "QARSVSJTTFYEFVPLFDWKPPDHF",
        "TPFZGULQTUKNAONMPDRWMOYNZ",
        "KOEPASUMQBSJPMPHOIUKEXTFI",
        "OPXWLGIYGYIVSSMFMIBLFPHHI",
        "ELGMRPJSQABUUUACEPDBRLCHM",
        "DFPSKGIADOGWNJGLQJOSWASEV",
        "VLGECQLJVOLTCLNNXUSPTPUMH",
        "SXGSPLUJBCQGPCVBOLGZOXXXV",
        "VLTRWEQZFHGEFAHMBRQCVTJED"
    ];

    // Los 4 pilares de la POO (la imagen de las 4 columnas es la pista).
    // Ojo: en la sopa "encapsulamiento" viene escrito ENCAPSLAMIENTO (sin la U), por eso se aceptan las dos formas.
    private static readonly Dictionary<string, string> Room4Pillars = new()
    {
        ["ABSTRACCION"] = "ABSTRACCION",
        ["HERENCIA"] = "HERENCIA",
        ["POLIMORFISMO"] = "POLIMORFISMO",
        ["ENCAPSULAMIENTO"] = "ENCAPSULAMIENTO",
        ["ENCAPSLAMIENTO"] = "ENCAPSULAMIENTO"
    };

    public async Task<bool> SolutionTestAsync(string code)
    {
        // solucion aqui
        code = "test";

        // Respuesta es, valor de code = TANTO
        // codiguito aqui
        // lalalala lalalala
        // code = resultado de lalalal

        for (int i = 0; i < 10000; i++)
        {
            for (int j = 0; j < 2000; j++)
            {
                if (i == j)
                {
                    code = $"{i == j}";
                    break;
                }
            }
        }

        var resultHash = Evaluate(0, code);
        //var resultApi = await CallApiAsync("test", code);
        return (resultHash); // && resultApi);
    }

    public async Task<bool> SolutionIndexAsync(string code)
    {
        // solucion aqui
        var resultHash = Evaluate(0, code);
        //var resultApi = await CallApiAsync("test", code);
        return (resultHash);// && resultApi);
    }

    public async Task<bool> SolutionRoom1Async(int x)
    {
        // Para cada x entre 2 y 10: resultado = {x}{x^2}{3x}{x^3}
        var answer = Enumerable.Range(2, 9)
            .Select(v => $"{v}{v * v}{3 * v}{v * v * v}")
            .FirstOrDefault(r => Evaluate(1, r));
        await Task.CompletedTask;
        return answer is not null && answer == x.ToString();
    }

    public async Task<bool> SolutionRoom2Async(string code)
    {
        // Tip "miguel plumas" = Michael Feathers, quien acuñó el acrónimo SOLID.
        // Cada recuadro del room es un principio; la respuesta es la inicial de cada uno.
        string[] principles =
        [
        "Single Responsibility",
        "Open Closed",
        "Liskov Substitution",
        "Interface Segregation",
        "Dependency Inversion"
        ];

        code = string.Concat(principles.Select(p => p[0])); // "SOLID"

        await Task.CompletedTask;
        return Evaluate(2, code);
    }

    public async Task<bool> SolutionRoom3Async(string code)
    {
        // solucion aqui
        return true; // Placeholder logic
    }

    public async Task<bool> SolutionRoom4Async(string code)
    {
        // Tip "Inicio semana 11" + imagen de 4 columnas = los 4 pilares de la POO.
        // La vista manda un JSON con las 4 palabras y sus coordenadas (columna A-Y, fila 1-25).
        await Task.CompletedTask;
        if (string.IsNullOrWhiteSpace(code))
            return false;

        List<(string Word, string StartCol, int StartRow, string EndCol, int EndRow)> words = [];
        try
        {
            using var doc = JsonDocument.Parse(code);
            foreach (var item in doc.RootElement.GetProperty("foundWords").EnumerateArray())
            {
                var start = item.GetProperty("start");
                var end = item.GetProperty("end");
                words.Add((
                    item.GetProperty("word").GetString() ?? string.Empty,
                    start.GetProperty("column").GetString() ?? string.Empty,
                    start.GetProperty("row").GetInt32(),
                    end.GetProperty("column").GetString() ?? string.Empty,
                    end.GetProperty("row").GetInt32()));
            }
        }
        catch (Exception ex) when (ex is JsonException or KeyNotFoundException or InvalidOperationException or FormatException)
        {
            return false;
        }

        if (words.Count != 4)
            return false;

        var pillarsFound = new HashSet<string>();
        foreach (var w in words)
        {
            var normalized = NormalizeWord(w.Word);

            // 1. Tiene que ser uno de los 4 pilares.
            if (!Room4Pillars.TryGetValue(normalized, out var pillar))
                return false;

            // 2. Las coordenadas tienen que apuntar exactamente a esa palabra en la sopa.
            if (ReadWordFromGrid(w.StartCol, w.StartRow, w.EndCol, w.EndRow) != normalized)
                return false;

            pillarsFound.Add(pillar);
        }

        // 3. Los 4 pilares, sin repetir.
        if (pillarsFound.Count != 4)
            return false;

        // Si llegó hasta aquí: son los 4 pilares, cada uno en su posición real de la sopa.
        // Nota: se valida contra la sopa porque el formato exacto del hash de la Room 4
        // no viene en el enunciado (pendiente de confirmar con la explicación del profe).
        return true;
    }

    // Quita tildes, espacios y pasa a mayúsculas: "Abstracción" -> "ABSTRACCION".
    private static string NormalizeWord(string word)
    {
        var decomposed = word.Trim().ToUpperInvariant().Normalize(NormalizationForm.FormD);
        var sb = new StringBuilder();
        foreach (var ch in decomposed)
        {
            if (CharUnicodeInfo.GetUnicodeCategory(ch) != UnicodeCategory.NonSpacingMark && !char.IsWhiteSpace(ch))
                sb.Append(ch);
        }
        return sb.ToString().Normalize(NormalizationForm.FormC);
    }

    // Lee las letras de la sopa entre dos coordenadas (horizontal, vertical o diagonal).
    private static string? ReadWordFromGrid(string startCol, int startRow, string endCol, int endRow)
    {
        if (startCol.Length != 1 || endCol.Length != 1)
            return null;

        int c1 = char.ToUpperInvariant(startCol[0]) - 'A', c2 = char.ToUpperInvariant(endCol[0]) - 'A';
        int r1 = startRow - 1, r2 = endRow - 1;
        int size = Room4Grid.Length;

        if (c1 < 0 || c1 >= size || c2 < 0 || c2 >= size || r1 < 0 || r1 >= size || r2 < 0 || r2 >= size)
            return null;

        int dr = Math.Sign(r2 - r1), dc = Math.Sign(c2 - c1);
        int length = Math.Max(Math.Abs(r2 - r1), Math.Abs(c2 - c1)) + 1;

        // Solo líneas rectas: si es diagonal, tiene que avanzar igual en filas y columnas.
        if (dr != 0 && dc != 0 && Math.Abs(r2 - r1) != Math.Abs(c2 - c1))
            return null;

        var sb = new StringBuilder();
        for (int i = 0; i < length; i++)
            sb.Append(Room4Grid[r1 + dr * i][c1 + dc * i]);

        return sb.ToString();
    }

    public async Task<bool> SolutionRoom5Async()
    {
        // SQL original:
        //   SELECT [Ingredients] FROM [Foodbank].[dbo].[FoodItems]
        //   WHERE Ingredients LIKE '%game%' AND Price BETWEEN 6.5 AND 7 AND IsPerishable = 1;
        // Mismo query en LINQ (EF Core traduce Contains a LIKE '%game%'):
        var ingredients = await _foodbankContext.FoodItems
            .AsNoTracking()
            .Where(f => f.Ingredients != null
                        && f.Ingredients.Contains("game")
                        && f.Price >= 6.5m && f.Price <= 7m      // BETWEEN incluye los extremos
                        && f.IsPerishable == true)
            .Select(f => f.Ingredients!)
            .ToListAsync();

        if (ingredients.Count == 0)
            return false;

        // Respuesta: los ingredients separados por coma, ej. "x, y, z, a".
        var code = string.Join(", ", ingredients);
        return Evaluate(5, code) || Evaluate(5, string.Join(",", ingredients));
    }

    public async Task<bool> SolutionRoom6Async(int num)
    {
        // 1. Armar la cadena
        IValueService service = new ValueService();
        var multiplyA = new MultiplyAHandler(service);
        multiplyA
            .SetNext(new MultiplyBHandler(service))
            .SetNext(new MultiplyCHandler(service))
            .SetNext(new FinalComparisonHandler(service));

        // 2. Ejecutar con el valor inicial
        double initialValue = 1;
        double result = multiplyA.Handle(initialValue);

        // 3. Validar
        var resultHash = Evaluate(6, num.ToString());
        await Task.CompletedTask;
        return resultHash && num == result;
    }

    public async Task<bool> SolutionRoom7Async(string code)
    {
        // "Obtenga el usuario de Foodbank de la tabla User".
        // 1. El valor escrito tiene que existir en la tabla Users (como nombre de usuario, correo o nombre completo).
        // 2. Además tiene que coincidir con el hash configurado para la Room 7.
        if (string.IsNullOrWhiteSpace(code))
            return false;

        var value = code.Trim();

        var exists = await _foodbankContext.Users
            .AsNoTracking()
            .AnyAsync(u => u.Name == value || u.Email == value || u.FullName == value);

        return exists && Evaluate(7, value);
    }

    public async Task<bool> SolutionRoom8Async()
    {
        int[] arr = new int[] { 3, 3, 6, 22, 9, 7, 1, 6, 4, 9, 3, 6, 4, 1, 1, 2, 4, 22, 22, 7, 7, 9 };

        // 1. Contar bits: ones = vistos 1 vez, twos = vistos 2 veces
        int ones = 0, twos = 0;
        foreach (int n in arr)
        {
            ones = (ones ^ n) & ~twos;
            twos = (twos ^ n) & ~ones;
        }

        // 2. Validar
        var resultHash = Evaluate(8, ones.ToString());
        await Task.CompletedTask;
        return resultHash;
    }

    public async Task<bool> SolutionRoom9Async(string code)
    {
        var resultHash = Evaluate(9, (code ?? string.Empty).Trim());
        await Task.CompletedTask;
        return resultHash;
    }

    public Task<bool> SolutionRoom10Async(string code)
    {
        if (string.IsNullOrWhiteSpace(code))
            return Task.FromResult(false);

        return Task.FromResult(
            Evaluate(11, code.Trim()));
    }

    public async Task<bool> SolutionRoom11Async(
    string code, string? orderedPieces)
    {
        if (string.IsNullOrWhiteSpace(code) ||
            string.IsNullOrWhiteSpace(orderedPieces))
        {
            return false;
        }

        string[] expectedPieces =
        {
        "https://",
        "jsonplaceholder",
        ".typicode",
        ".com",
        "/posts",
        "/100"
    };

        var pieces = orderedPieces.Split('|');

        if (!pieces.SequenceEqual(expectedPieces))
            return false;

        string url = string.Concat(pieces);

        try
        {
            using var client = new System.Net.Http.HttpClient(
                new System.Net.Http.HttpClientHandler
                {
                    AllowAutoRedirect = false
                });

            client.Timeout = TimeSpan.FromSeconds(15);

            using var response = await client.GetAsync(url);

            if (!response.IsSuccessStatusCode)
                return false;

            var json = await response.Content.ReadAsStringAsync();

            using var document =
                System.Text.Json.JsonDocument.Parse(json);

            if (!document.RootElement.TryGetProperty(
                "title", out var title))
            {
                return false;
            }

            var expectedTitle = title.GetString();

            if (string.IsNullOrWhiteSpace(expectedTitle))
                return false;

            var answer = code.Trim().ToLowerInvariant();
            var expected = expectedTitle.Trim().ToLowerInvariant();

            return HashAndCompare(answer, expected)
                && Evaluate(12, expected);
        }
        catch (Exception)
        {
            return false;
        }
    }

    public Task<bool> SolutionRoom12Async(string code)
    {
        if (string.IsNullOrWhiteSpace(code))
            return Task.FromResult(false);

        string[] packets =
        {
        "11000000",
        "10110010",
        "00110010",
        "00101110"
    };

        var result = string.Join(".",
            packets.Select(packet => Convert.ToInt32(packet, 2)));

        return Task.FromResult(
            HashAndCompare(code.Trim(), result));
    }

    public async Task<bool> SolutionRoom13Async(string code)
    {
        if (string.IsNullOrWhiteSpace(code))
            return false;

        try
        {
            using var client = new System.Net.Http.HttpClient();
            client.Timeout = TimeSpan.FromSeconds(15);

            var response = await client.GetStringAsync(
                "https://localhost:7149/SecretApi");

            var encrypted = System.Text.RegularExpressions.Regex.Match(
                response, @"Encrypted:\s*([A-Z]+)");

            var shift = System.Text.RegularExpressions.Regex.Match(
                response, @"Decrypt Key:\s*Shift\s*-(\d+)");

            if (!encrypted.Success || !shift.Success)
                return false;

            if (!int.TryParse(shift.Groups[1].Value, out int key))
                return false;

            var result = new string(
                encrypted.Groups[1].Value
                    .Select(c => (char)(
                        'A' + (c - 'A' - key % 26 + 26) % 26))
                    .ToArray()
            ).ToLowerInvariant();

            var answer = code.Trim().ToLowerInvariant();

            return HashAndCompare(answer, result)
                && Evaluate(14, result);
        }
        catch (Exception)
        {
            return false;
        }
    }


    public Task<bool> SolutionRoom14Async(string code)
    {
        if (string.IsNullOrWhiteSpace(code))
            return Task.FromResult(false);

        string[] binaries =
        {
        "01000101",
        "01011000",
        "01001001",
        "01010100"
    };

        var result = new string(
            binaries.Select(binary =>
                (char)Convert.ToInt32(binary, 2))
            .ToArray());

        return Task.FromResult(
    HashAndCompare(code.Trim().ToUpperInvariant(), result));
    }

    public async Task<bool> CanExitTheRoomsAsync(string? boardOrder)
    {
        if (string.IsNullOrWhiteSpace(boardOrder))
            return false;

        var positions = boardOrder.Split(',');

        if (positions.Length != 16)
            return false;

        for (int i = 0; i < positions.Length; i++)
        {
            if (!int.TryParse(positions[i], out int tileId))
                return false;

            if (tileId != i + 1)
                return false;
        }
        // Same 15-puzzle payload as Views/Rooms/Room15.cshtml (id + Caesar glyph + binary).
        var tiles = new (int Id, char Sig, string Enc)[]
        {
            (15, 'Z', "01011010"),
            (3,  'L', "01001100"),
            (8,  'R', "01010010"),
            (1,  'H', "01001000"),
            (12, 'S', "01010011"),
            (6,  'R', "01010010"),
            (10, 'Q', "01010001"),
            (4,  'W', "01010111"),
            (14, 'R', "01010010"),
            (7,  'H', "01001000"),
            (11, 'Q', "01010001"),
            (2,  '[', "01011011"),
            (13, 'R', "01010010"),
            (9,  'U', "01010101"),
            (5,  'G', "01000111")
        };

        const int secretApiShift = 3;

        var code = new string(
            tiles
                .OrderBy(tile => tile.Id)
                .Take(4)
                .Select(tile => (char)Convert.ToInt32(tile.Enc, 2))
                .Select(glyph => (char)(glyph - secretApiShift))
                .ToArray()
        ).ToLowerInvariant();

        var resultHash = Evaluate(15, code);
        await Task.CompletedTask;
        return resultHash;
    }
}
