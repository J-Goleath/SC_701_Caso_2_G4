USE [master]
GO
/****** Object:  Database [Foodbank]    Script Date: 12/6/2026 9:16:25 AM ******/
CREATE DATABASE [Foodbank]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'Foodbank', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\Foodbank.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'Foodbank_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\Foodbank_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [Foodbank] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [Foodbank].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [Foodbank] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [Foodbank] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [Foodbank] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [Foodbank] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [Foodbank] SET ARITHABORT OFF 
GO
ALTER DATABASE [Foodbank] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [Foodbank] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [Foodbank] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [Foodbank] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [Foodbank] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [Foodbank] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [Foodbank] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [Foodbank] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [Foodbank] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [Foodbank] SET  DISABLE_BROKER 
GO
ALTER DATABASE [Foodbank] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [Foodbank] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [Foodbank] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [Foodbank] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [Foodbank] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [Foodbank] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [Foodbank] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [Foodbank] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [Foodbank] SET  MULTI_USER 
GO
ALTER DATABASE [Foodbank] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [Foodbank] SET DB_CHAINING OFF 
GO
ALTER DATABASE [Foodbank] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [Foodbank] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [Foodbank] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [Foodbank] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [Foodbank] SET QUERY_STORE = ON
GO
ALTER DATABASE [Foodbank] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [Foodbank]
GO
/****** Object:  Table [dbo].[__EFMigrationsHistory]    Script Date: 12/6/2026 9:16:25 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[__EFMigrationsHistory](
	[MigrationId] [nvarchar](150) NOT NULL,
	[ProductVersion] [nvarchar](32) NOT NULL,
 CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY CLUSTERED 
(
	[MigrationId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AspNetRoleClaims]    Script Date: 12/6/2026 9:16:25 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetRoleClaims](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[RoleId] [nvarchar](450) NOT NULL,
	[ClaimType] [nvarchar](max) NULL,
	[ClaimValue] [nvarchar](max) NULL,
 CONSTRAINT [PK_AspNetRoleClaims] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AspNetRoles]    Script Date: 12/6/2026 9:16:25 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetRoles](
	[Id] [nvarchar](450) NOT NULL,
	[Name] [nvarchar](256) NULL,
	[NormalizedName] [nvarchar](256) NULL,
	[ConcurrencyStamp] [nvarchar](max) NULL,
 CONSTRAINT [PK_AspNetRoles] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AspNetUserClaims]    Script Date: 12/6/2026 9:16:25 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserClaims](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [nvarchar](450) NOT NULL,
	[ClaimType] [nvarchar](max) NULL,
	[ClaimValue] [nvarchar](max) NULL,
 CONSTRAINT [PK_AspNetUserClaims] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AspNetUserLogins]    Script Date: 12/6/2026 9:16:25 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserLogins](
	[LoginProvider] [nvarchar](128) NOT NULL,
	[ProviderKey] [nvarchar](128) NOT NULL,
	[ProviderDisplayName] [nvarchar](max) NULL,
	[UserId] [nvarchar](450) NOT NULL,
 CONSTRAINT [PK_AspNetUserLogins] PRIMARY KEY CLUSTERED 
(
	[LoginProvider] ASC,
	[ProviderKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AspNetUserRoles]    Script Date: 12/6/2026 9:16:25 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserRoles](
	[UserId] [nvarchar](450) NOT NULL,
	[RoleId] [nvarchar](450) NOT NULL,
 CONSTRAINT [PK_AspNetUserRoles] PRIMARY KEY CLUSTERED 
(
	[UserId] ASC,
	[RoleId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AspNetUsers]    Script Date: 12/6/2026 9:16:25 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUsers](
	[Id] [nvarchar](450) NOT NULL,
	[UserName] [nvarchar](256) NULL,
	[NormalizedUserName] [nvarchar](256) NULL,
	[Email] [nvarchar](256) NULL,
	[NormalizedEmail] [nvarchar](256) NULL,
	[EmailConfirmed] [bit] NOT NULL,
	[PasswordHash] [nvarchar](max) NULL,
	[SecurityStamp] [nvarchar](max) NULL,
	[ConcurrencyStamp] [nvarchar](max) NULL,
	[PhoneNumber] [nvarchar](max) NULL,
	[PhoneNumberConfirmed] [bit] NOT NULL,
	[TwoFactorEnabled] [bit] NOT NULL,
	[LockoutEnd] [datetimeoffset](7) NULL,
	[LockoutEnabled] [bit] NOT NULL,
	[AccessFailedCount] [int] NOT NULL,
 CONSTRAINT [PK_AspNetUsers] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AspNetUserTokens]    Script Date: 12/6/2026 9:16:25 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserTokens](
	[UserId] [nvarchar](450) NOT NULL,
	[LoginProvider] [nvarchar](128) NOT NULL,
	[Name] [nvarchar](128) NOT NULL,
	[Value] [nvarchar](max) NULL,
 CONSTRAINT [PK_AspNetUserTokens] PRIMARY KEY CLUSTERED 
(
	[UserId] ASC,
	[LoginProvider] ASC,
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[FoodItems]    Script Date: 12/6/2026 9:16:25 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FoodItems](
	[FoodItemID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
	[Category] [nvarchar](50) NULL,
	[Brand] [nvarchar](50) NULL,
	[Description] [nvarchar](255) NULL,
	[Price] [decimal](10, 2) NOT NULL,
	[Unit] [nvarchar](20) NULL,
	[QuantityInStock] [int] NULL,
	[ExpirationDate] [date] NULL,
	[IsPerishable] [bit] NULL,
	[CaloriesPerServing] [int] NULL,
	[Ingredients] [nvarchar](500) NULL,
	[Barcode] [nvarchar](50) NULL,
	[Supplier] [nvarchar](100) NULL,
	[DateAdded] [datetime] NULL,
	[IsActive] [bit] NULL,
	[RoleId] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[FoodItemID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Roles]    Script Date: 12/6/2026 9:16:25 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Roles](
	[RoleId] [int] IDENTITY(1,1) NOT NULL,
	[RoleName] [nvarchar](50) NOT NULL,
	[Description] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[RoleId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[UserRoles]    Script Date: 12/6/2026 9:16:25 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UserRoles](
	[UserId] [int] NOT NULL,
	[RoleId] [int] NOT NULL,
	[Description] [nchar](10) NULL,
PRIMARY KEY CLUSTERED 
(
	[UserId] ASC,
	[RoleId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 12/6/2026 9:16:25 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[UserId] [int] IDENTITY(1,1) NOT NULL,
	[Username] [nvarchar](50) NOT NULL,
	[Email] [nvarchar](255) NOT NULL,
	[FullName] [nvarchar](100) NULL,
	[IsActive] [bit] NOT NULL,
	[CreatedAt] [datetime] NOT NULL,
	[LastLogin] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[UserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[AspNetUsers] ([Id], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'06a2604f-9c2c-4c76-9fda-9e10942ea382', N'profesor@gmail.com', N'PROFESOR@GMAIL.COM', N'profesor@gmail.com', N'PROFESOR@GMAIL.COM', 1, N'AQAAAAIAAYagAAAAEISEQnsnDklqh+gAryrHsO2XI3WHuqD95jBeO4ePNq+2l77L4uViADq75cEuFJ+vKg==', N'7YRQNYKVYU6YVD4NFX5ORU5KVB3A3VGN', N'2eec0773-a5f5-47c9-bc7e-5bee1acb0695', NULL, 0, 0, NULL, 1, 0)
GO
SET IDENTITY_INSERT [dbo].[FoodItems] ON 
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (1, N'Prevent Pant', N'Pantry', N'Green Valley', N'Husband laugh along while increase hard minute brother', CAST(28.96 AS Decimal(10, 2)), N'pack', 26, NULL, 0, 480, N'practice, just, quality, military, marriage', N'5122500741414', NULL, CAST(N'1905-07-02T00:00:00.000' AS DateTime), 1, NULL)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (3, N'Decade Vegetabl', N'Vegetable', N'Vitalife', N'Character yet present everybody.', CAST(20.12 AS Decimal(10, 2)), N'piece', 14, CAST(N'2025-09-22' AS Date), 1, 84, N'network, source, year, successful, compare', N'8925616314292', N'Richardson, Morales and Archer', CAST(N'2025-05-26T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (4, N'Protect Mea', N'Meat', N'DairyBest', N'Sometimes soldier range then somebody throw fast.', CAST(12.10 AS Decimal(10, 2)), N'pack', 98, CAST(N'2026-08-02' AS Date), 1, 512, N'stage, yard, bed, seat, or', N'1481431780683', N'Jones-Gonzales', CAST(N'2025-07-22T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (5, N'Expect Vegetabl', N'Vegetable', N'QuickSnacks', N'Field stage cup charge sign.', CAST(7.89 AS Decimal(10, 2)), N'kg', 63, CAST(N'2026-05-24' AS Date), 1, 92, N'morning, feeling, somebody, conference, tree', N'4850891469044', N'Williams-Ramirez', CAST(N'2025-07-01T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (6, N'Recognize Snac', N'Snack', N'QuickSnacks', N'Close report newspaper ok nor reach degree.', CAST(2.98 AS Decimal(10, 2)), N'pack', 7, NULL, 0, 184, N'institution, contain, blood, stand, technology', N'8888850404009', N'Thomas, Neal and Davidson', CAST(N'2025-06-14T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (7, N'Follow Dairy', N'Dairy', N'Green Valley', N'Per suggest over low capital event provide.', CAST(14.45 AS Decimal(10, 2)), N'pack', 35, CAST(N'2026-01-08' AS Date), 1, 171, N'coach, rest, draw, computer, interesting', N'8616560529476', N'Wheeler Group', CAST(N'2025-04-22T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (8, N'Natural Frui', N'Fruit', N'Green Valley', N'Adult Congress control respond standard large.', CAST(4.21 AS Decimal(10, 2)), N'piece', 87, CAST(N'2026-04-14' AS Date), 1, 59, N'some, air, since, share, box', N'3210370584552', N'Moore, Gentry and Nguyen', CAST(N'2025-06-09T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (9, N'Evening Snack', N'Snack', N'Vitalife', N'Serve our wait back run board practice.', CAST(11.94 AS Decimal(10, 2)), N'pack', 20, NULL, 0, 254, N'bag, attack, share, magazine, top', N'2268501954994', N'Casey, Johnson and Gross', CAST(N'2025-02-28T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (10, N'Sure Snack', N'Snack', N'QuickSnacks', N'Serious factor music identify occur more.', CAST(7.10 AS Decimal(10, 2)), N'pack', 44, NULL, 0, 348, N'visit, size, speak, against, black', N'1259846368586', N'Hernandez, Cook and Brewer', CAST(N'2025-01-21T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (11, N'Cup Frui', N'Fruit', N'DairyBest', N'Somebody away challenge around defense list.', CAST(3.70 AS Decimal(10, 2)), N'kg', 27, CAST(N'2026-03-04' AS Date), 1, 140, N'ball, heart, subject, mission, yard', N'6284121607092', N'Miller-Rodriguez', CAST(N'2025-06-18T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (12, N'Policy Cereal', N'Cereal', N'Vitalife', N'Fund company pick appear character.', CAST(6.49 AS Decimal(10, 2)), N'pack', 9, NULL, 0, 391, N'blood, huge, color, former, against', N'3980080194531', N'Edwards, Armstrong and Ortega', CAST(N'2025-01-08T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (13, N'Safe Fruit', N'Fruit', N'Nature''s Own', N'Modern experience toward their reflect.', CAST(2.33 AS Decimal(10, 2)), N'piece', 15, CAST(N'2026-06-09' AS Date), 1, 115, N'run, property, check, forget, single', N'6465263217754', N'Warren LLC', CAST(N'2025-02-17T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (14, N'Cultural Frui', N'Fruit', N'Green Valley', N'Easy art expect nation network old.', CAST(4.94 AS Decimal(10, 2)), N'kg', 47, CAST(N'2026-06-14' AS Date), 1, 87, N'clear, personal, take, serve, fine', N'1040089528896', N'Reeves, Wilson and Boyd', CAST(N'2025-03-09T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (15, N'Blue Frui', N'Fruit', N'Nature''s Own', N'Tough trial itself green live.', CAST(2.17 AS Decimal(10, 2)), N'piece', 19, CAST(N'2026-07-15' AS Date), 1, 133, N'institution, they, performance, get, most', N'1417701126360', N'Navarro-Curry', CAST(N'2025-03-23T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (16, N'Discover Meat', N'Meat', N'FreshFarm', N'Window second moment even.', CAST(24.32 AS Decimal(10, 2)), N'kg', 56, CAST(N'2026-06-25' AS Date), 1, 410, N'task, eat, college, imagine, great', N'4497651878023', N'Henderson-Long', CAST(N'2025-04-30T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (17, N'Training Meat', N'Meat', N'MeatLovers', N'Cover lawyer tough decade particular.', CAST(27.12 AS Decimal(10, 2)), N'pack', 68, CAST(N'2026-02-08' AS Date), 1, 531, N'prepare, cover, cut, out, his', N'2794042930396', N'Bailey and Sons', CAST(N'2025-07-04T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (18, N'Fish Meat', N'Meat', N'MeatLovers', N'Send recognize foreign agree.', CAST(15.80 AS Decimal(10, 2)), N'kg', 64, CAST(N'2025-11-04' AS Date), 1, 371, N'tree, happen, serve, adult, carry', N'1530519065264', N'Bradley LLC', CAST(N'2025-02-09T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (19, N'Develop Cereal', N'Cereal', N'Generic', N'Minute fire catch energy itself.', CAST(5.25 AS Decimal(10, 2)), N'box', 38, NULL, 0, 293, N'figure, dog, commercial, whatever, group', N'1612213373007', N'Farmer-Banks', CAST(N'2025-03-11T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (20, N'Tough Vegetable', N'Vegetable', N'QuickSnacks', N'Guess Mr adult believe perform.', CAST(6.90 AS Decimal(10, 2)), N'kg', 31, CAST(N'2026-05-05' AS Date), 1, 61, N'very, military, think, blue, wide', N'3594891056927', N'Rodriguez PLC', CAST(N'2025-04-25T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (21, N'Traditional Bakery', N'Bakery', N'Green Valley', N'Less mouth forget herself.', CAST(10.10 AS Decimal(10, 2)), N'piece', 25, CAST(N'2026-06-08' AS Date), 1, 310, N'school, thing, training, research, fine', N'7772717412128', N'Francis, Cook and Bridges', CAST(N'2025-06-30T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (22, N'Suddenly Meat', N'Meat', N'MeatLovers', N'Avoid claim someone recognize.', CAST(11.34 AS Decimal(10, 2)), N'pack', 10, CAST(N'2026-06-30' AS Date), 1, 422, N'he, most, you, single, when', N'2382075168712', N'Stewart LLC', CAST(N'2025-01-11T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (23, N'Explain Snack', N'Snack', N'QuickSnacks', N'Top clearly include heart everyone.', CAST(3.97 AS Decimal(10, 2)), N'piece', 77, NULL, 0, 219, N'eight, call, expect, skill, natural', N'2712987929462', N'Dixon, Lawrence and Diaz', CAST(N'2025-05-19T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (24, N'Within Cereal', N'Cereal', N'Generic', N'Blood until case nearly.', CAST(9.18 AS Decimal(10, 2)), N'pack', 84, NULL, 0, 378, N'grow, fish, draw, such, relate', N'6402217581256', N'Richard Group', CAST(N'2025-07-07T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (25, N'Journey Frozen', N'Frozen', N'QuickSnacks', N'Between trip really wait.', CAST(6.62 AS Decimal(10, 2)), N'box', 58, CAST(N'2026-06-27' AS Date), 1, 160, N'need, home, through, court, health', N'6544967856816', N'Brown, Barrett and Hayes', CAST(N'2025-01-13T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (26, N'Cultural Snack', N'Snack', N'Vitalife', N'Kind sense deal analysis.', CAST(4.41 AS Decimal(10, 2)), N'pack', 62, NULL, 0, 275, N'value, physical, miss, father, high', N'2705016896631', N'Schneider, Collins and Tyler', CAST(N'2025-02-16T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (27, N'Training Fruit', N'Fruit', N'Nature''s Own', N'Another likely specific outside.', CAST(3.42 AS Decimal(10, 2)), N'kg', 92, CAST(N'2026-01-17' AS Date), 1, 130, N'purpose, policy, shoulder, goal, news', N'5815477343797', N'Meyer-Taylor', CAST(N'2025-04-01T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (28, N'Production Cereal', N'Cereal', N'Vitalife', N'Reality whatever kitchen usually.', CAST(6.99 AS Decimal(10, 2)), N'box', 33, NULL, 0, 411, N'animal, game, address, modern, firm', N'1371531185586', N'Griffin Group', CAST(N'2025-07-19T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (29, N'Power Vegetable', N'Vegetable', N'FreshFarm', N'Between usually challenge artist.', CAST(4.33 AS Decimal(10, 2)), N'kg', 54, CAST(N'2026-04-23' AS Date), 1, 93, N'gun, represent, take, theory, method', N'3882709930381', N'Harvey Inc', CAST(N'2025-06-01T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (30, N'Reflect Vegetable', N'Vegetable', N'Nature''s Own', N'Visit industry stage crime.', CAST(7.71 AS Decimal(10, 2)), N'kg', 37, CAST(N'2025-09-29' AS Date), 1, 76, N'mean, nation, art, note, front', N'7566330626494', N'Sanders PLC', CAST(N'2025-03-06T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (31, N'Edge Frozen', N'Frozen', N'Green Valley', N'Happen fine top ability.', CAST(9.85 AS Decimal(10, 2)), N'box', 72, CAST(N'2025-10-13' AS Date), 1, 217, N'travel, send, economy, image, begin', N'5738801952491', N'Brown PLC', CAST(N'2025-02-25T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (32, N'Support Frozen', N'Frozen', N'FreshFarm', N'Church image mention author.', CAST(12.17 AS Decimal(10, 2)), N'pack', 41, CAST(N'2026-06-11' AS Date), 1, 304, N'already, us, career, during, very', N'8382491106822', N'Rodriguez, Jensen and Moore', CAST(N'2025-07-14T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (33, N'Significant Dairy', N'Dairy', N'DairyBest', N'Four win maybe paper.', CAST(8.75 AS Decimal(10, 2)), N'liters', 39, CAST(N'2025-12-20' AS Date), 1, 143, N'respond, debate, beautiful, project, evening', N'9478019390014', N'Scott LLC', CAST(N'2025-06-22T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (34, N'Reflect Fruit', N'Fruit', N'Green Valley', N'Defense hot bank catch.', CAST(2.85 AS Decimal(10, 2)), N'kg', 66, CAST(N'2026-07-12' AS Date), 1, 110, N'station, explain, campaign, nice, brother', N'1980775386101', N'Stewart, Hughes and Berry', CAST(N'2025-03-01T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (35, N'System Snack', N'Snack', N'QuickSnacks', N'Music expect base black.', CAST(5.22 AS Decimal(10, 2)), N'piece', 23, NULL, 0, 232, N'various, thousand, entire, why, fish', N'7106969923690', N'Fisher and Sons', CAST(N'2025-07-16T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (36, N'Father Dairy', N'Dairy', N'DairyBest', N'Little unit six west.', CAST(6.53 AS Decimal(10, 2)), N'pack', 50, CAST(N'2025-11-25' AS Date), 1, 157, N'realize, game, season, model, toward', N'5746093869677', N'Thomas Group', CAST(N'2025-05-02T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (37, N'Former Bakery', N'Bakery', N'Green Valley', N'Set clearly sense enjoy.', CAST(4.74 AS Decimal(10, 2)), N'piece', 79, CAST(N'2025-12-10' AS Date), 1, 297, N'government, free, interest, take, protect', N'6922480350132', N'Gonzales-Bates', CAST(N'2025-02-11T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (38, N'Beyond Frozen', N'Frozen', N'Generic', N'Suggest cold fly until.', CAST(5.91 AS Decimal(10, 2)), N'pack', 22, CAST(N'2025-10-28' AS Date), 1, 198, N'recently, tree, prevent, left, condition', N'6975885717889', N'Ramirez, Garrett and Ball', CAST(N'2025-05-08T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (39, N'Respond Pantry', N'Pantry', N'Green Valley', N'Represent environment decision forward.', CAST(3.20 AS Decimal(10, 2)), N'can', 81, NULL, 0, 361, N'clear, enter, seek, actually, same', N'2046595082183', N'Wilkins, Holland and Garcia', CAST(N'2025-03-28T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (40, N'Science Bakery', N'Bakery', N'QuickSnacks', N'Even Republican second fast.', CAST(5.88 AS Decimal(10, 2)), N'pack', 43, CAST(N'2026-03-30' AS Date), 1, 289, N'benefit, require, him, financial, exist', N'6943035261073', N'Turner Ltd.', CAST(N'2025-07-03T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (41, N'Reach Bakery', N'Bakery', N'Vitalife', N'Suddenly admit card seek.', CAST(7.30 AS Decimal(10, 2)), N'piece', 65, CAST(N'2025-10-19' AS Date), 1, 305, N'military, bag, full, majority, enter', N'4348582953774', N'Harrison, Walters and Medina', CAST(N'2025-04-16T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (42, N'Throughout Dairy', N'Dairy', N'DairyBest', N'Drop suddenly focus concern.', CAST(13.18 AS Decimal(10, 2)), N'pack', 40, CAST(N'2025-12-28' AS Date), 1, 173, N'deep, become, finish, figure, scene', N'6785296890034', N'Curry PLC', CAST(N'2025-04-05T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (43, N'Smile Beverage', N'Beverage', N'Vitalife', N'Upon ready rather million.', CAST(2.65 AS Decimal(10, 2)), N'liters', 53, NULL, 0, 188, N'likely, chair, series, building, carry', N'2802807651986', N'Reid-Mason', CAST(N'2025-01-28T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (44, N'Ball Bakery', N'Bakery', N'Generic', N'Site decision follow future.', CAST(6.30 AS Decimal(10, 2)), N'pack', 46, CAST(N'2026-01-22' AS Date), 1, 265, N'guy, sense, build, fish, recently', N'5017820462017', N'Moore-Hudson', CAST(N'2025-03-13T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (45, N'Beyond Pantry', N'Pantry', N'Green Valley', N'Herself listen couple catch.', CAST(4.56 AS Decimal(10, 2)), N'can', 69, NULL, 0, 215, N'value, agree, central, identify, concern', N'8424120347574', N'Taylor-Watkins', CAST(N'2025-07-09T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (46, N'Threat Bakery', N'Bakery', N'QuickSnacks', N'Able police matter price.', CAST(8.92 AS Decimal(10, 2)), N'pack', 35, CAST(N'2025-10-03' AS Date), 1, 319, N'final, full, blood, speech, hospital', N'4091804983627', N'Hunter-Simon', CAST(N'2025-05-06T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (47, N'Suffer Frozen', N'Frozen', N'Green Valley', N'Top difficult action friend.', CAST(10.78 AS Decimal(10, 2)), N'box', 18, CAST(N'2026-01-04' AS Date), 1, 270, N'entire, evidence, interesting, defense, well', N'1818126552183', N'Martinez, Tate and Vaughn', CAST(N'2025-06-11T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (48, N'Physical Cereal', N'Cereal', N'Generic', N'Beautiful morning trip majority.', CAST(4.99 AS Decimal(10, 2)), N'box', 91, NULL, 0, 356, N'white, threat, across, cover, compare', N'9700125033177', N'Smith PLC', CAST(N'2025-01-26T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (49, N'Choose Meat', N'Meat', N'MeatLovers', N'Worker direction live create.', CAST(19.87 AS Decimal(10, 2)), N'pack', 27, CAST(N'2026-03-09' AS Date), 1, 499, N'third, wide, detail, take, industry', N'9847339042625', N'Hoffman PLC', CAST(N'2025-07-05T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (50, N'Occur Vegetable', N'Vegetable', N'FreshFarm', N'Recent why recognize debate.', CAST(6.10 AS Decimal(10, 2)), N'kg', 48, CAST(N'2025-11-06' AS Date), 1, 105, N'during, determine, window, almost, although', N'6932750551091', N'Porter-Sparks', CAST(N'2025-06-16T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (51, N'Final Vegetable', N'Vegetable', N'QuickSnacks', N'Story speak rich spend.', CAST(3.95 AS Decimal(10, 2)), N'piece', 59, CAST(N'2026-06-22' AS Date), 1, 74, N'young, affect, his, success, modern', N'1359024935662', N'Park-Wagner', CAST(N'2025-02-19T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (52, N'Score Frozen', N'Frozen', N'FreshFarm', N'Eat trouble artist alone.', CAST(9.61 AS Decimal(10, 2)), N'pack', 62, CAST(N'2026-01-14' AS Date), 1, 224, N'current, write, future, capital, politics', N'3777989385951', N'Armstrong, Norton and Blake', CAST(N'2025-04-04T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (53, N'Account Dairy', N'Dairy', N'DairyBest', N'Energy walk wonder Democrat.', CAST(7.43 AS Decimal(10, 2)), N'liters', 60, CAST(N'2026-03-22' AS Date), 1, 168, N'product, reduce, whole, back, meet', N'4551671065796', N'Walker-Gibbs', CAST(N'2025-06-28T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (54, N'Voice Pantry', N'Pantry', N'Generic', N'Direction sign activity pay.', CAST(3.37 AS Decimal(10, 2)), N'can', 55, NULL, 0, 399, N'within, edge, trial, important, wind', N'3914365013406', N'Miller Inc.', CAST(N'2025-01-31T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (55, N'Campaign Beverage', N'Beverage', N'Vitalife', N'Laugh behavior quickly account.', CAST(5.12 AS Decimal(10, 2)), N'bottle', 22, NULL, 0, 233, N'pressure, offer, experience, over, crime', N'6635675892749', N'Lane-Salas', CAST(N'2025-05-25T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (56, N'Firm Dairy', N'Dairy', N'DairyBest', N'Best miss himself avoid.', CAST(6.89 AS Decimal(10, 2)), N'pack', 31, CAST(N'2026-06-17' AS Date), 1, 144, N'herself, growth, energy, young, determine', N'5889309321670', N'Klein-Silva', CAST(N'2025-03-20T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (57, N'Where Vegetable', N'Vegetable', N'Green Valley', N'Responsibility prepare everyone lose.', CAST(3.81 AS Decimal(10, 2)), N'piece', 70, CAST(N'2025-09-08' AS Date), 1, 66, N'degree, reality, board, while, current', N'4823037254360', N'Terry, George and Ortega', CAST(N'2025-07-08T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (58, N'Together Bakery', N'Bakery', N'QuickSnacks', N'Voice feeling story center.', CAST(7.99 AS Decimal(10, 2)), N'pack', 76, CAST(N'2025-12-16' AS Date), 1, 291, N'new, finally, will, reveal, really', N'2401182844725', N'McDaniel Ltd.', CAST(N'2025-06-05T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (59, N'Every Fruit', N'Fruit', N'Nature''s Own', N'Quick trip check ready.', CAST(2.54 AS Decimal(10, 2)), N'piece', 89, CAST(N'2026-07-06' AS Date), 1, 108, N'church, stage, major, without, again', N'9690503427794', N'Burke, Foster and Payne', CAST(N'2025-05-15T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (60, N'Fast Fruit', N'Fruit', N'Nature''s Own', N'Glass season analysis air.', CAST(3.90 AS Decimal(10, 2)), N'kg', 16, CAST(N'2025-11-15' AS Date), 1, 117, N'particular, century, ahead, meeting, five', N'3604469043227', N'Watts Group', CAST(N'2025-03-25T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (61, N'Spring Pantry', N'Pantry', N'Green Valley', N'Let budget raise great.', CAST(4.25 AS Decimal(10, 2)), N'can', 13, NULL, 0, 321, N'everyone, against, rich, them, teacher', N'7691199023236', N'Jennings, Lindsey and Leonard', CAST(N'2025-01-17T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (62, N'Simple Pantry', N'Pantry', N'FreshFarm', N'Camera blood yourself hour.', CAST(4.99 AS Decimal(10, 2)), N'jar', 67, NULL, 0, 212, N'miss, morning, series, floor, name', N'9630821399172', N'Keller, Swanson and Steele', CAST(N'2025-04-13T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (63, N'Heavy Frozen', N'Frozen', N'QuickSnacks', N'Yet happen quickly vote.', CAST(9.75 AS Decimal(10, 2)), N'pack', 34, CAST(N'2026-03-11' AS Date), 1, 285, N'trip, collection, mean, court, western', N'2038481935720', N'Farmer Inc.', CAST(N'2025-07-03T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (64, N'Positive Cereal', N'Cereal', N'NutriGo', N'Catch simple mention guess.', CAST(3.59 AS Decimal(10, 2)), N'box', 40, NULL, 0, 375, N'plant, approach, floor, chair, include', N'2643210791262', N'Gonzales LLC', CAST(N'2025-02-14T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (65, N'Serious Dairy', N'Dairy', N'DairyBest', N'Travel across light meet.', CAST(5.10 AS Decimal(10, 2)), N'pack', 50, CAST(N'2026-05-22' AS Date), 1, 190, N'open, wear, subject, season, series', N'7344067121866', N'Freeman-Rodriguez', CAST(N'2025-06-07T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (66, N'Roll Fruit', N'Fruit', N'Nature''s Own', N'Suddenly meet keep low.', CAST(2.18 AS Decimal(10, 2)), N'piece', 74, CAST(N'2025-12-09' AS Date), 1, 95, N'wall, value, theory, question, hold', N'3740153691630', N'Briggs, Curry and Banks', CAST(N'2025-05-22T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (67, N'Protect Vegetable', N'Vegetable', N'Green Valley', N'Serious rich prepare think.', CAST(3.79 AS Decimal(10, 2)), N'kg', 22, CAST(N'2026-02-15' AS Date), 1, 80, N'war, direction, appear, late, operation', N'9472518948554', N'Greer, James and King', CAST(N'2025-03-02T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (68, N'Avoid Bakery', N'Bakery', N'QuickSnacks', N'Unit stock cold moment.', CAST(6.80 AS Decimal(10, 2)), N'pack', 62, CAST(N'2026-01-30' AS Date), 1, 328, N'management, election, send, dream, model', N'5383921049371', N'Mathis, Rowland and Hanson', CAST(N'2025-05-29T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (69, N'Winter Meat', N'Meat', N'MeatLovers', N'Talk allow protect stop.', CAST(12.95 AS Decimal(10, 2)), N'pack', 28, CAST(N'2025-10-17' AS Date), 1, 480, N'stand, interview, sound, special, oil', N'3881720103086', N'Roberson, Christensen and Wise', CAST(N'2025-06-18T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (70, N'Run Beverage', N'Beverage', N'Vitalife', N'Field stage water cause.', CAST(1.90 AS Decimal(10, 2)), N'bottle', 77, NULL, 0, 140, N'break, argue, wide, inside, animal', N'6814559867470', N'Koch, Bass and Harmon', CAST(N'2025-02-01T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (71, N'Decide Cereal', N'Cereal', N'NutriGo', N'Beautiful walk listen speak.', CAST(4.20 AS Decimal(10, 2)), N'box', 66, NULL, 0, 390, N'east, town, boy, agree, fish', N'3125533217393', N'Munoz-Mcneil', CAST(N'2025-03-17T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (72, N'Alone Meat', N'Meat', N'FreshFarm', N'Month build already value.', CAST(15.60 AS Decimal(10, 2)), N'kg', 17, CAST(N'2026-04-04' AS Date), 1, 510, N'coach, figure, safe, subject, level', N'8310451038041', N'Delgado, Oliver and Harvey', CAST(N'2025-06-20T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (73, N'Speed Pantry', N'Pantry', N'Green Valley', N'Enough trouble guess deep.', CAST(3.95 AS Decimal(10, 2)), N'can', 36, NULL, 0, 310, N'goal, performance, someone, food, training', N'4769580713766', N'Allison-Miranda', CAST(N'2025-04-08T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (74, N'Check Frozen', N'Frozen', N'QuickSnacks', N'Blue everything reduce far.', CAST(8.49 AS Decimal(10, 2)), N'box', 45, CAST(N'2025-11-25' AS Date), 1, 260, N'free, improve, moment, main, fund', N'6498728020152', N'Armstrong PLC', CAST(N'2025-05-18T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (75, N'Young Bakery', N'Bakery', N'Doughy', N'Decide environment season allow.', CAST(7.65 AS Decimal(10, 2)), N'pack', 54, CAST(N'2026-05-03' AS Date), 1, 340, N'seat, car, final, memory, fish', N'1689073583603', N'Fields and Sons', CAST(N'2025-04-26T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (76, N'Very Cereal', N'Cereal', N'NutriGo', N'Position store forget treat.', CAST(5.40 AS Decimal(10, 2)), N'box', 63, NULL, 0, 360, N'oil, deal, professor, sea, act', N'1168034502594', N'Cox-Bright', CAST(N'2025-01-30T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (77, N'Own Frozen', N'Frozen', N'FreshFarm', N'Performance easy scene break.', CAST(11.10 AS Decimal(10, 2)), N'pack', 20, CAST(N'2026-03-15' AS Date), 1, 295, N'box, risk, personal, dog, effect', N'8732617281827', N'Logan, Poole and Becker', CAST(N'2025-05-10T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (78, N'Part Vegetable', N'Vegetable', N'Green Valley', N'Sound little share imagine.', CAST(4.05 AS Decimal(10, 2)), N'piece', 57, CAST(N'2025-08-11' AS Date), 1, 90, N'choice, child, popular, deal, apply', N'5391263746015', N'Doyle, Baldwin and Cain', CAST(N'2025-07-10T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (79, N'Process Pantry', N'Pantry', N'Generic', N'Nice go system radio.', CAST(2.99 AS Decimal(10, 2)), N'jar', 81, NULL, 0, 305, N'power, thank, recently, throw, speak', N'9100465328923', N'Erickson, Terry and Walsh', CAST(N'2025-02-22T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (80, N'Discuss Dairy', N'Dairy', N'DairyBest', N'Protect receive avoid rise.', CAST(6.10 AS Decimal(10, 2)), N'pack', 32, CAST(N'2026-01-10' AS Date), 1, 160, N'bar, forward, message, rise, field', N'1870915844551', N'Casey, Byrd and Paul', CAST(N'2025-06-01T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (81, N'Carry Beverage', N'Beverage', N'Vitalife', N'Rich sense increase nice.', CAST(2.45 AS Decimal(10, 2)), N'bottle', 65, NULL, 0, 130, N'rule, grow, seem, product, concern', N'1472930802945', N'Colon, Salinas and Watts', CAST(N'2025-03-01T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (82, N'Support Pantry', N'Pantry', N'Generic', N'Budget-friendly pantry item.', CAST(3.25 AS Decimal(10, 2)), N'jar', 39, NULL, 0, 240, N'corn, salt, vinegar, garlic', N'6923412394810', N'Green Distributors', CAST(N'2025-04-10T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (83, N'Happy Fruit', N'Fruit', N'Nature''s Own', N'Organic apples from local farms.', CAST(2.49 AS Decimal(10, 2)), N'kg', 68, CAST(N'2025-09-12' AS Date), 1, 85, N'apple', N'8203947523011', N'NatureStream', CAST(N'2025-06-01T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (84, N'Active Dairy', N'Dairy', N'DairyBest', N'Low-fat Greek yogurt.', CAST(1.95 AS Decimal(10, 2)), N'pack', 44, CAST(N'2025-10-22' AS Date), 1, 120, N'milk, cultures', N'1930542341212', N'MilkyWay Foods', CAST(N'2025-06-15T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (85, N'Energy Beverage', N'Beverage', N'Vitalife', N'Electrolyte water drink.', CAST(1.65 AS Decimal(10, 2)), N'bottle', 83, NULL, 0, 60, N'water, minerals', N'2139483210976', N'Vital Imports', CAST(N'2025-07-01T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (86, N'Fresh Meat', N'Meat', N'MeatLovers', N'Lean chicken breast.', CAST(9.99 AS Decimal(10, 2)), N'kg', 26, CAST(N'2025-08-18' AS Date), 1, 250, N'chicken', N'9081726483921', N'Prime Cuts Ltd.', CAST(N'2025-06-20T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (87, N'Light Frozen Meal', N'Frozen', N'QuickSnacks', N'Vegetarian lasagna frozen meal.', CAST(5.49 AS Decimal(10, 2)), N'pack', 30, CAST(N'2026-01-02' AS Date), 1, 350, N'wheat, cheese, tomato, herbs', N'7182734019347', N'Cool Foods Inc.', CAST(N'2025-07-02T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (88, N'Rise Cereal', N'Cereal', N'NutriGo', N'High-fiber granola cereal.', CAST(4.75 AS Decimal(10, 2)), N'box', 53, NULL, 0, 390, N'oats, raisins, nuts', N'3941756201234', N'Morning Mills', CAST(N'2025-05-08T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (89, N'Harvest Vegetable', N'Vegetable', N'Green Valley', N'Mixed greens – organic.', CAST(3.80 AS Decimal(10, 2)), N'bag', 61, CAST(N'2025-09-05' AS Date), 1, 65, N'spinach, kale, lettuce', N'1347201938746', N'Garden Supply Co.', CAST(N'2025-06-28T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (90, N'Golden Bakery', N'Bakery', N'Doughy', N'Multigrain sandwich bread.', CAST(3.10 AS Decimal(10, 2)), N'loaf', 37, CAST(N'2025-08-30' AS Date), 1, 220, N'flour, grain, sugar', N'1059138472139', N'Bakers United', CAST(N'2025-05-15T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (91, N'Smart Pantry Beans', N'Pantry', N'Generic', N'Canned black beans.', CAST(1.85 AS Decimal(10, 2)), N'can', 94, NULL, 0, 140, N'black beans, water, salt', N'7483928471093', N'Canned Goods Inc.', CAST(N'2025-03-30T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (92, N'Spicy Frozen Burrito', N'Frozen', N'QuickSnacks', N'Spicy bean and cheese burrito.', CAST(2.99 AS Decimal(10, 2)), N'each', 45, CAST(N'2025-12-10' AS Date), 1, 410, N'beans, cheese, tortilla, spice', N'2091837401283', N'Heat&Eat', CAST(N'2025-06-02T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (93, N'Lean Ground Beef', N'Meat', N'MeatLovers', N'85% lean ground beef.', CAST(12.45 AS Decimal(10, 2)), N'kg', 21, CAST(N'2025-08-21' AS Date), 1, 470, N'beef', N'9038471028304', N'Butcher Provisions', CAST(N'2025-06-17T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (94, N'Classic Orange Juice', N'Beverage', N'Vitalife', N'100% pure orange juice.', CAST(3.75 AS Decimal(10, 2)), N'bottle', 59, CAST(N'2025-10-01' AS Date), 1, 150, N'orange juice', N'2183741209384', N'Juice Co.', CAST(N'2025-06-01T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (95, N'Natural Yogurt', N'Dairy', N'DairyBest', N'Probiotic-rich plain yogurt.', CAST(2.15 AS Decimal(10, 2)), N'cup', 43, CAST(N'2025-09-08' AS Date), 1, 130, N'milk, cultures', N'7401829301028', N'MilkyWay Foods', CAST(N'2025-07-11T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (96, N'Kid Cereal Bites', N'Cereal', N'NutriGo', N'Fruity kids cereal bites.', CAST(3.60 AS Decimal(10, 2)), N'box', 70, NULL, 0, 420, N'corn, sugar, fruit flavors', N'3012847391082', N'Morning Mills', CAST(N'2025-05-19T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (97, N'Roasted Mixed Nuts', N'Pantry', N'SnackRight', N'Salted roasted nut blend.', CAST(4.90 AS Decimal(10, 2)), N'bag', 58, NULL, 0, 320, N'almonds, peanuts, cashews, salt', N'8391827349123', N'SnackRight', CAST(N'2025-05-10T00:00:00.000' AS DateTime), 1, 2)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (98, N'Banana Bunch', N'Fruit', N'Nature''s Own', N'Fresh bananas.', CAST(1.29 AS Decimal(10, 2)), N'kg', 89, CAST(N'2025-08-12' AS Date), 1, 105, N'banana', N'4829102837410', N'NatureStream', CAST(N'2025-07-03T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (99, N'Organic Lettuce', N'Vegetable', N'Green Valley', N'Romaine lettuce head.', CAST(2.49 AS Decimal(10, 2)), N'each', 42, CAST(N'2025-08-07' AS Date), 1, 40, N'lettuce', N'2938471092834', N'Garden Supply Co.', CAST(N'2025-06-26T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (100, N'Wheat Sandwich Rolls', N'Bakery', N'Doughy', N'Soft wheat sandwich rolls.', CAST(3.85 AS Decimal(10, 2)), N'pack', 33, CAST(N'2025-08-22' AS Date), 1, 230, N'flour, yeast, salt, sugar', N'4829384710923', N'Bakers United', CAST(N'2025-07-01T00:00:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (101, N'Bottled Water Pack', N'Beverage', N'HydraPure', N'12-pack purified bottled water.', CAST(6.99 AS Decimal(10, 2)), N'pack', 100, NULL, 0, 0, N'water', N'0918273640192', N'HydraPure Inc.', CAST(N'2025-07-05T00:00:00.000' AS DateTime), 1, 3)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (105, N'Organic Carrot', N'veggies', N'Green Valley', N'organic carrots ', CAST(2.00 AS Decimal(10, 2)), N'200', 200, CAST(N'2026-03-05' AS Date), 1, 20, N'n\a', N'5122500741415', N'Williams-Ramirez', CAST(N'2026-03-05T08:34:00.000' AS DateTime), 1, 1)
GO
INSERT [dbo].[FoodItems] ([FoodItemID], [Name], [Category], [Brand], [Description], [Price], [Unit], [QuantityInStock], [ExpirationDate], [IsPerishable], [CaloriesPerServing], [Ingredients], [Barcode], [Supplier], [DateAdded], [IsActive], [RoleId]) VALUES (1102, N'Organic Veggies Food', N'veggies', N'Green Valley', N'Organic veggies', CAST(125.00 AS Decimal(10, 2)), N'5', 100, CAST(N'2026-11-20' AS Date), 1, 130, N'veggies', N'5122500741416', N'Williams-Ramirez', CAST(N'2026-03-07T01:36:00.000' AS DateTime), 1, 1)
GO
SET IDENTITY_INSERT [dbo].[FoodItems] OFF
GO
SET IDENTITY_INSERT [dbo].[Roles] ON 
GO
INSERT [dbo].[Roles] ([RoleId], [RoleName], [Description]) VALUES (1, N'Admin', N'Full access to all data and settings')
GO
INSERT [dbo].[Roles] ([RoleId], [RoleName], [Description]) VALUES (2, N'Manager', N'Can view and manage assigned data')
GO
INSERT [dbo].[Roles] ([RoleId], [RoleName], [Description]) VALUES (3, N'Viewer', N'Read-only access to data')
GO
SET IDENTITY_INSERT [dbo].[Roles] OFF
GO
INSERT [dbo].[UserRoles] ([UserId], [RoleId], [Description]) VALUES (1, 3, NULL)
GO
SET IDENTITY_INSERT [dbo].[Users] ON 
GO
INSERT [dbo].[Users] ([UserId], [Username], [Email], [FullName], [IsActive], [CreatedAt], [LastLogin]) VALUES (1, N'lalala', N'lalala@gmail.com', N'lalala', 1, CAST(N'2025-08-14T06:46:35.463' AS DateTime), CAST(N'2025-08-14T06:46:40.930' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Users] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__FoodItem__177800D372C0EBDE]    Script Date: 12/6/2026 9:16:25 AM ******/
ALTER TABLE [dbo].[FoodItems] ADD UNIQUE NONCLUSTERED 
(
	[Barcode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Roles__8A2B616062A88C26]    Script Date: 12/6/2026 9:16:25 AM ******/
ALTER TABLE [dbo].[Roles] ADD UNIQUE NONCLUSTERED 
(
	[RoleName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Users__536C85E47B5361CF]    Script Date: 12/6/2026 9:16:25 AM ******/
ALTER TABLE [dbo].[Users] ADD UNIQUE NONCLUSTERED 
(
	[Username] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Users__A9D10534B8EE17DE]    Script Date: 12/6/2026 9:16:25 AM ******/
ALTER TABLE [dbo].[Users] ADD UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[FoodItems] ADD  DEFAULT ((0)) FOR [QuantityInStock]
GO
ALTER TABLE [dbo].[FoodItems] ADD  DEFAULT ((0)) FOR [IsPerishable]
GO
ALTER TABLE [dbo].[FoodItems] ADD  DEFAULT (getdate()) FOR [DateAdded]
GO
ALTER TABLE [dbo].[FoodItems] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[AspNetRoleClaims]  WITH CHECK ADD  CONSTRAINT [FK_AspNetRoleClaims_AspNetRoles_RoleId] FOREIGN KEY([RoleId])
REFERENCES [dbo].[AspNetRoles] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AspNetRoleClaims] CHECK CONSTRAINT [FK_AspNetRoleClaims_AspNetRoles_RoleId]
GO
ALTER TABLE [dbo].[AspNetUserClaims]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserClaims_AspNetUsers_UserId] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AspNetUserClaims] CHECK CONSTRAINT [FK_AspNetUserClaims_AspNetUsers_UserId]
GO
ALTER TABLE [dbo].[AspNetUserLogins]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserLogins_AspNetUsers_UserId] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AspNetUserLogins] CHECK CONSTRAINT [FK_AspNetUserLogins_AspNetUsers_UserId]
GO
ALTER TABLE [dbo].[AspNetUserRoles]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserRoles_AspNetRoles_RoleId] FOREIGN KEY([RoleId])
REFERENCES [dbo].[AspNetRoles] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AspNetUserRoles] CHECK CONSTRAINT [FK_AspNetUserRoles_AspNetRoles_RoleId]
GO
ALTER TABLE [dbo].[AspNetUserRoles]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserRoles_AspNetUsers_UserId] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AspNetUserRoles] CHECK CONSTRAINT [FK_AspNetUserRoles_AspNetUsers_UserId]
GO
ALTER TABLE [dbo].[AspNetUserTokens]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserTokens_AspNetUsers_UserId] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AspNetUserTokens] CHECK CONSTRAINT [FK_AspNetUserTokens_AspNetUsers_UserId]
GO
ALTER TABLE [dbo].[FoodItems]  WITH CHECK ADD FOREIGN KEY([RoleId])
REFERENCES [dbo].[Roles] ([RoleId])
GO
ALTER TABLE [dbo].[UserRoles]  WITH CHECK ADD FOREIGN KEY([RoleId])
REFERENCES [dbo].[Roles] ([RoleId])
GO
ALTER TABLE [dbo].[UserRoles]  WITH CHECK ADD FOREIGN KEY([UserId])
REFERENCES [dbo].[Users] ([UserId])
GO
USE [master]
GO
ALTER DATABASE [Foodbank] SET  READ_WRITE 
GO
