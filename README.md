<div align="center">

# 🔐 CP2 · Escape Room .NET

### Caso Práctico 2 · Programación Avanzada Web (SC-701) · Grupo 4

*16 habitaciones, 16 retos de programación. Para salir hay que resolverlas todas.*

![.NET](https://img.shields.io/badge/.NET-9.0-512BD4?style=for-the-badge&logo=dotnet&logoColor=white)
![C#](https://img.shields.io/badge/C%23-239120?style=for-the-badge&logo=csharp&logoColor=white)
![ASP.NET Core MVC](https://img.shields.io/badge/ASP.NET_Core-MVC-5C2D91?style=for-the-badge&logo=dotnet&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Entity Framework](https://img.shields.io/badge/EF_Core-9.0-6DB33F?style=for-the-badge)

**Universidad Fidélitas** · Ingeniería en Sistemas Computacionales

</div>

---

## 📖 Sobre el proyecto

**CP2** es una aplicación web tipo *escape room*. El usuario inicia sesión y avanza por una serie de habitaciones (**Room 0 → Room 15**). Cada una esconde un reto: lógica, algoritmos, patrones de diseño, LINQ, consumo de APIs, cifrado, binario y hasta pistas ocultas en el HTML.

Una habitación solo se desbloquea cuando la anterior está resuelta. Las respuestas **no se guardan en texto plano**: se validan comparando su hash **HMAC-SHA256** con los valores configurados para cada habitación.

Nuestro trabajo como equipo es:

- ✅ Completar la lógica de cada reto en `RoomsBusiness.cs`.
- 🐞 Corregir los errores del código base.
- 🛡️ Respetar las validaciones de avance, sin forzar respuestas ni saltarse habitaciones.

---

## 🧱 Arquitectura de la solución

```
CP2.sln
├── CP2                 → App web ASP.NET Core MVC (vistas, controladores, Identity)
├── CP2.API             → Web API local con Swagger (SecretApi)
├── CP2.Core            → Lógica de negocio de las habitaciones (RoomsBusiness)
├── CP2.Data            → Modelos y contexto de EF Core (FoodbankContext)
├── CP2.Repositories    → Repositorio base de acceso a datos
├── CP2.Architecture    → Servicios transversales: hash, REST, JSON, extensiones
└── CP2.COR             → Implementación del patrón Chain of Responsibility
```

| Capa | Responsabilidad |
|---|---|
| 🎨 **CP2** | Interfaz, login/registro, navegación entre habitaciones y control de progreso por sesión |
| 🧠 **CP2.Core** | `RoomsBusiness`: resuelve y valida cada reto |
| 🗄️ **CP2.Data** | Entidades `User`, `Role`, `UserRole` y `FoodItem` de la base **Foodbank** |
| 🔧 **CP2.Architecture** | `SecureHashService`, `RestProvider`, `JsonProvider` |
| 🔗 **CP2.COR** | Cadena de *handlers* de multiplicación y comparación final |
| 🌐 **CP2.API** | Endpoint `SecretApi` que se usa en uno de los retos |

---

## ⚙️ Requisitos

- [.NET 9 SDK](https://dotnet.microsoft.com/download/dotnet/9.0) (y .NET 8 para `CP2.API`)
- SQL Server o SQL Server Express
- Visual Studio 2022 / 2026 o VS Code
- Base de datos **Foodbank**

---

## 🚀 Cómo ejecutarlo

1. **Clonar el repositorio**

   ```bash
   git clone https://github.com/J-Goleath/SC_701_Caso_2_G4.git
   cd SC_701_Caso_2_G4
   ```

2. **Configurar la conexión** en `CP2/appsettings.json`:

   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=localhost\\SQLEXPRESS;Database=Foodbank;Trusted_Connection=True;TrustServerCertificate=True"
   }
   ```

3. **Aplicar las migraciones de Identity**

   ```bash
   dotnet ef database update --project "CP2 - Students/CP2"
   ```

4. **Ejecutar la API y la app web** (en dos terminales, o con inicio múltiple en Visual Studio):

   ```bash
   dotnet run --project "CP2 - Students/CP2.API"
   dotnet run --project "CP2 - Students/CP2"
   ```

5. Abrir el navegador, registrarse e iniciar sesión. ¡A escapar! 🏃‍♀️

> ⚠️ No subir contraseñas, claves ni cadenas de conexión personales al repositorio.

---

## 🗺️ Mapa de habitaciones

| Room | Reto | Tema |
|:---:|---|---|
| 0 | Combinación de entrada | Lógica |
| 1 | Operación matemática | Algoritmos |
| 2 | Principios SOLID | Diseño de software |
| 3 | Clave y variables de entorno | Configuración |
| 4 | Cuatro palabras y sus coordenadas | Lógica |
| 5 | Consulta SQL → LINQ | LINQ / EF Core |
| 6 | Cadena de responsabilidad | Patrones de diseño |
| 7 | Usuario en Foodbank | Base de datos |
| 8 | El número que no se repite tres veces | Algoritmos |
| 9 | Patrón de diseño oculto | Patrones de diseño |
| 10 | Información escondida en HTML/CSS | Inspección web |
| 11 | Construir la URL y consumir la API | APIs REST |
| 12 | Paquetes de números binarios | Binario |
| 13 | API local + cifrado César | APIs / Cifrado |
| 14 | Pista binaria oculta | JavaScript |
| 15 | Rompecabezas final | Integración |

---

## 👥 Distribución del trabajo

| Persona | Responsable | Habitaciones | Coordina | Rama |
|:---:|---|:---:|---|---|
| 1 | Jefry Goleath | 0 · 1 · 2 · 3 | Configuración base | `feature/rooms-0-3` |
| 2 | Engel García | 4 · 5 · 7 | Base de datos | `feature/rooms-4-5-7` |
| 3 | Dayana Castillo | 6 · 8 · 9 | — | `feature/rooms-6-8-9` |
| 4 | Pamela Gómez | 10 · 11 · 13 | Ejecución de la API | `feature/rooms-10-11-13` |
| 5 | Álvaro Rivas | 12 · 14 · 15 | Pruebas integradas | `feature/rooms-12-14-15` |

---

## 🌿 Flujo de trabajo en Git

- `main` → versión estable
- Una rama por persona:

  ```
  feature/rooms-0-3
  feature/rooms-4-5-7
  feature/rooms-6-8-9
  feature/rooms-10-11-13
  feature/rooms-12-14-15
  ```

- Commits pequeños y con mensajes claros.
- `RoomsBusiness.cs` es compartido: cada quien modifica **solo sus métodos**, sin reformatear el archivo.
- Integración mediante *pull requests* y prueba completa de Room 0 a Room 15 al final.

---

## 👩‍💻 Equipo · Grupo 4

| Integrante | Rol en el caso |
|---|---|
| Castillo Villalobos Dayana | Rooms 6 · 8 · 9 |
| García Murillo Engel | Rooms 4 · 5 · 7 · Base de datos |
| Goleath Arrieta Jefry | Rooms 0 · 1 · 2 · 3 · Configuración base |
| Gómez Sequeira María Pamela | Rooms 10 · 11 · 13 · API |
| Rivas Galagarza Álvaro Alexander | Rooms 12 · 14 · 15 · Pruebas integradas |

---

<div align="center">

*Hecho con ☕ y mucho C# por el Grupo 4 · Universidad Fidélitas · 2026*

</div>
