USE [master]
GO
/****** Object:  Database [db_Bordbord]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
CREATE DATABASE [db_Bordbord]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'db_Bordbord', FILENAME = N'C:\Program Files\Microsoft SQL Server' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'db_Bordbord_log', FILENAME = N'C:\Program Files\Microsoft SQL Server' , SIZE = 73728KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [db_Bordbord] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [db_Bordbord].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [db_Bordbord] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [db_Bordbord] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [db_Bordbord] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [db_Bordbord] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [db_Bordbord] SET ARITHABORT OFF 
GO
ALTER DATABASE [db_Bordbord] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [db_Bordbord] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [db_Bordbord] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [db_Bordbord] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [db_Bordbord] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [db_Bordbord] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [db_Bordbord] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [db_Bordbord] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [db_Bordbord] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [db_Bordbord] SET  DISABLE_BROKER 
GO
ALTER DATABASE [db_Bordbord] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [db_Bordbord] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [db_Bordbord] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [db_Bordbord] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [db_Bordbord] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [db_Bordbord] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [db_Bordbord] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [db_Bordbord] SET RECOVERY FULL 
GO
ALTER DATABASE [db_Bordbord] SET  MULTI_USER 
GO
ALTER DATABASE [db_Bordbord] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [db_Bordbord] SET DB_CHAINING OFF 
GO
ALTER DATABASE [db_Bordbord] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [db_Bordbord] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [db_Bordbord] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [db_Bordbord] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [db_Bordbord] SET QUERY_STORE = ON
GO
ALTER DATABASE [db_Bordbord] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [db_Bordbord]
GO
/****** Object:  UserDefinedDataType [dbo].[Name]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
CREATE TYPE [dbo].[Name] FROM [nvarchar](50) NOT NULL
GO
/****** Object:  Table [dbo].[ActivityDate]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ActivityDate](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Days] [nvarchar](10) NOT NULL,
	[Hour] [nvarchar](5) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[StoreActivityDateId] [int] NOT NULL,
 CONSTRAINT [PK_ActivityDate] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Applicant]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Applicant](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FullName] [nvarchar](100) NOT NULL,
	[PhoneNumber] [nchar](11) NOT NULL,
	[NationalCode] [nchar](10) NOT NULL,
	[FatherName] [nvarchar](50) NOT NULL,
	[BirthDate] [date] NOT NULL,
	[Gender] [nvarchar](3) NOT NULL,
	[RequestCooperationId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_Applicant] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Branch]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Branch](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[BranchNumber] [nchar](3) NOT NULL,
	[YearEstablishment] [date] NOT NULL,
	[City] [nvarchar](50) NOT NULL,
	[Province] [nvarchar](50) NOT NULL,
	[Address] [nvarchar](max) NOT NULL,
	[Telephone] [nchar](11) NULL,
	[FromHour] [datetime] NOT NULL,
	[ToHour] [datetime] NOT NULL,
	[CompanyId] [int] NOT NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_Branch] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BranchComment]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BranchComment](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Title] [nvarchar](50) NOT NULL,
	[Description] [nvarchar](max) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[BranchId] [int] NOT NULL,
 CONSTRAINT [PK_BranchComment] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CityWaste]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CityWaste](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[ProvinceWasteId] [int] NOT NULL,
 CONSTRAINT [PK_CityWaste] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Company]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Company](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[Address] [nvarchar](max) NOT NULL,
	[YearEstablishment] [date] NOT NULL,
	[City] [nvarchar](50) NOT NULL,
	[Province] [nvarchar](50) NOT NULL,
	[OwnerName] [nvarchar](50) NOT NULL,
	[Note] [nvarchar](max) NULL,
	[Telephone] [nchar](11) NOT NULL,
	[Email] [varchar](max) NOT NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[CompanyImage] [image] NOT NULL,
	[CompanyImageUrl] [nvarchar](2000) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_Company] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Confirmation]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Confirmation](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[WasteType] [nvarchar](50) NOT NULL,
	[WasteName] [nvarchar](50) NOT NULL,
	[Note] [nvarchar](max) NOT NULL,
	[TotalPrice] [money] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[UserWasteId] [int] NOT NULL,
	[Weight] [nvarchar](4) NOT NULL,
	[UserId] [int] NOT NULL,
 CONSTRAINT [PK_Confirmation] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Insurance]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Insurance](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NULL,
	[Type] [nvarchar](50) NULL,
	[ExpirationDate] [date] NULL,
	[InsertDate] [datetime] NULL,
	[UpdateDate] [datetime] NULL,
	[Status] [nvarchar](15) NULL,
	[UserId] [int] NOT NULL,
 CONSTRAINT [PK_Insurance] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[MiddleWasteTable]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MiddleWasteTable](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[UserWasteId] [int] NOT NULL,
	[WastesId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_MiddleWasteTable] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Point]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Point](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[UserVarPoint] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[UserId] [int] NOT NULL,
 CONSTRAINT [PK_Point] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Product]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Product](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[Weight] [nvarchar](7) NOT NULL,
	[ExpiryDate] [date] NULL,
	[ProductionDate] [date] NULL,
	[Unit] [nvarchar](50) NOT NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[ShopInfoId] [int] NOT NULL,
 CONSTRAINT [PK_Product] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ProductComment]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProductComment](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Title] [nvarchar](15) NOT NULL,
	[Description] [nvarchar](max) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateData] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[ProductId] [int] NOT NULL,
 CONSTRAINT [PK_ProductComment] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ProductImage]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProductImage](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Image] [image] NOT NULL,
	[ImageUrl] [nvarchar](2000) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[updateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[ProductId] [int] NOT NULL,
 CONSTRAINT [PK_ProductImage] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ProductPrice]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProductPrice](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Price] [money] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[ProductId] [int] NOT NULL,
 CONSTRAINT [PK_ProductPrice] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ProvinceWaste]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProvinceWaste](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_ProvinceWaste] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[RequestCooperation]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RequestCooperation](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[CompanyName] [nvarchar](50) NOT NULL,
	[AreaActivity] [nvarchar](50) NOT NULL,
	[Address] [nvarchar](max) NOT NULL,
	[City] [nvarchar](50) NOT NULL,
	[Province] [nvarchar](50) NOT NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[YearEstablishment] [date] NOT NULL,
	[Telephone] [nchar](11) NOT NULL,
	[CompanyId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_RequestCooperation] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Role]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Role](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_Role] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Sale]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Sale](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ProductId] [int] NOT NULL,
	[UserId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[DatePosting] [datetime] NOT NULL,
	[TotalPrice] [money] NOT NULL,
 CONSTRAINT [PK_Sale] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Service]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Service](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[Note] [nvarchar](50) NULL,
	[UserId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[StoreId] [int] NOT NULL,
 CONSTRAINT [PK_Service] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ServicePrice]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ServicePrice](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[VarPrice] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[Updatedate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[ServiceId] [int] NOT NULL,
 CONSTRAINT [PK_ServicePrice] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ShopInfo]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ShopInfo](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[Note] [nvarchar](max) NOT NULL,
	[Logo] [image] NOT NULL,
	[LogoUrl] [nvarchar](2000) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [date] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[CompanyId] [int] NOT NULL,
 CONSTRAINT [PK_ShopInfo] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Signers]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Signers](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FullName] [nvarchar](100) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[RequestCooperationId] [int] NOT NULL,
 CONSTRAINT [PK_Signers] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Store]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Store](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[BranchNumber] [nchar](3) NOT NULL,
	[Address] [nvarchar](max) NOT NULL,
	[City] [nvarchar](50) NOT NULL,
	[Province] [nvarchar](50) NOT NULL,
	[Type] [nvarchar](50) NOT NULL,
	[Telephone] [nchar](11) NULL,
	[UserId] [int] NOT NULL,
	[YearEstablishment] [date] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_Store] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[StoreActivityDate]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[StoreActivityDate](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[StoreId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_StoreActivityDate] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[StoreComment]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[StoreComment](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Title] [nvarchar](50) NOT NULL,
	[Description] [nvarchar](max) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[StoreId] [int] NOT NULL,
 CONSTRAINT [PK_StoreComment] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[StoreImage]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[StoreImage](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Image] [image] NOT NULL,
	[ImageUrl] [nvarchar](2000) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[StoreId] [int] NOT NULL,
 CONSTRAINT [PK_StoreImage] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[User]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[User](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [nvarchar](50) NOT NULL,
	[LastName] [nvarchar](50) NOT NULL,
	[PhoneNumber] [nchar](11) NOT NULL,
	[Password] [nvarchar](50) NOT NULL,
	[UserName] [varchar](50) NOT NULL,
	[FatherName] [nvarchar](50) NULL,
	[NationalCode] [nchar](10) NULL,
	[BirthDate] [datetime] NULL,
	[Telephone] [nchar](11) NULL,
	[PostalCode] [nchar](10) NULL,
	[Address] [nvarchar](max) NULL,
	[Gender] [nvarchar](3) NULL,
	[IsMarried] [bit] NULL,
	[ChildrenNumber] [nvarchar](10) NULL,
	[Email] [varchar](max) NULL,
	[WorkHistory] [nvarchar](3) NULL,
	[CriminalRecord] [image] NULL,
	[CriminalRecordUrl] [nvarchar](2000) NULL,
	[PhotoSelf] [image] NULL,
	[PhotoSelfUrl] [nvarchar](2000) NULL,
	[UserCityId] [int] NULL,
	[InserDate] [datetime] NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[Type] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_User] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[UserBranch]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UserBranch](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [int] NOT NULL,
	[BranchId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_UserBranch] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[UserCity]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UserCity](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
	[UserProvinceId] [int] NOT NULL,
 CONSTRAINT [PK_City] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[UserProvince]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UserProvince](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[ProvinceCode] [nchar](3) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_UserProvince] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[UserRole]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UserRole](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [int] NOT NULL,
	[RoleId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_UserRole] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[UserWaste]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UserWaste](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Weight] [nvarchar](4) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nchar](10) NOT NULL,
	[UserId] [int] NOT NULL,
 CONSTRAINT [PK_UserWaste] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Waste]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Waste](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[Type] [nvarchar](50) NOT NULL,
	[WastesId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_Waste] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[WastePoint]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[WastePoint](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[VarPoint] [int] NOT NULL,
	[WasteId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_WastePoint] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Wastes]    Script Date: 21/06/1403 07:20:28 ب.ظ ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Wastes](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [int] NOT NULL,
	[CityWasteId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_Wastes] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[ActivityDate] ADD  CONSTRAINT [DF_ActivityDate_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[ActivityDate] ADD  CONSTRAINT [DF_ActivityDate_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Applicant] ADD  CONSTRAINT [DF_Applicant_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Applicant] ADD  CONSTRAINT [DF_Applicant_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Branch] ADD  CONSTRAINT [DF_Branch_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Branch] ADD  CONSTRAINT [DF_Branch_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[BranchComment] ADD  CONSTRAINT [DF_BranchComment_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[BranchComment] ADD  CONSTRAINT [DF_BranchComment_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[CityWaste] ADD  CONSTRAINT [DF_CityWaste_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[CityWaste] ADD  CONSTRAINT [DF_CityWaste_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Company] ADD  CONSTRAINT [DF_Company_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Company] ADD  CONSTRAINT [DF_Company_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Confirmation] ADD  CONSTRAINT [DF_Confirmation_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Confirmation] ADD  CONSTRAINT [DF_Confirmation_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Insurance] ADD  CONSTRAINT [DF_Insurance_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Insurance] ADD  CONSTRAINT [DF_Insurance_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[MiddleWasteTable] ADD  CONSTRAINT [DF_MiddleWasteTable_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[MiddleWasteTable] ADD  CONSTRAINT [DF_MiddleWasteTable_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Point] ADD  CONSTRAINT [DF_Point_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Point] ADD  CONSTRAINT [DF_Point_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Product] ADD  CONSTRAINT [DF_Product_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Product] ADD  CONSTRAINT [DF_Product_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[ProductComment] ADD  CONSTRAINT [DF_ProductComment_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[ProductComment] ADD  CONSTRAINT [DF_ProductComment_UpdateData]  DEFAULT (getdate()) FOR [UpdateData]
GO
ALTER TABLE [dbo].[ProductImage] ADD  CONSTRAINT [DF_ProductImage_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[ProductImage] ADD  CONSTRAINT [DF_ProductImage_updateDate]  DEFAULT (getdate()) FOR [updateDate]
GO
ALTER TABLE [dbo].[ProductPrice] ADD  CONSTRAINT [DF_ProductPrice_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[ProductPrice] ADD  CONSTRAINT [DF_ProductPrice_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[ProvinceWaste] ADD  CONSTRAINT [DF_ProvinceWaste_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[ProvinceWaste] ADD  CONSTRAINT [DF_ProvinceWaste_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[RequestCooperation] ADD  CONSTRAINT [DF_RequestCooperation_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[RequestCooperation] ADD  CONSTRAINT [DF_RequestCooperation_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Role] ADD  CONSTRAINT [DF_Role_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Role] ADD  CONSTRAINT [DF_Role_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Sale] ADD  CONSTRAINT [DF_Sale_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Sale] ADD  CONSTRAINT [DF_Sale_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Service] ADD  CONSTRAINT [DF_Service_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Service] ADD  CONSTRAINT [DF_Service_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[ServicePrice] ADD  CONSTRAINT [DF_ServicePrice_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[ServicePrice] ADD  CONSTRAINT [DF_ServicePrice_Updatedate]  DEFAULT (getdate()) FOR [Updatedate]
GO
ALTER TABLE [dbo].[ShopInfo] ADD  CONSTRAINT [DF_ShopInfo_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[ShopInfo] ADD  CONSTRAINT [DF_ShopInfo_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Signers] ADD  CONSTRAINT [DF_Signers_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Signers] ADD  CONSTRAINT [DF_Signers_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Store] ADD  CONSTRAINT [DF_Store_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Store] ADD  CONSTRAINT [DF_Store_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[StoreActivityDate] ADD  CONSTRAINT [DF_StoreActivityDate_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[StoreActivityDate] ADD  CONSTRAINT [DF_StoreActivityDate_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[StoreComment] ADD  CONSTRAINT [DF_StoreComment_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[StoreComment] ADD  CONSTRAINT [DF_StoreComment_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[StoreImage] ADD  CONSTRAINT [DF_StoreImage_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[StoreImage] ADD  CONSTRAINT [DF_StoreImage_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[User] ADD  CONSTRAINT [DF_User_InserDate]  DEFAULT (getdate()) FOR [InserDate]
GO
ALTER TABLE [dbo].[User] ADD  CONSTRAINT [DF_User_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[UserBranch] ADD  CONSTRAINT [DF_UserBranch_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[UserBranch] ADD  CONSTRAINT [DF_UserBranch_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[UserCity] ADD  CONSTRAINT [DF_UserCity_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[UserCity] ADD  CONSTRAINT [DF_UserCity_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[UserProvince] ADD  CONSTRAINT [DF_UserProvince_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[UserProvince] ADD  CONSTRAINT [DF_UserProvince_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[UserRole] ADD  CONSTRAINT [DF_UserRole_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[UserRole] ADD  CONSTRAINT [DF_UserRole_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[UserWaste] ADD  CONSTRAINT [DF_UserWaste_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[UserWaste] ADD  CONSTRAINT [DF_UserWaste_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Waste] ADD  CONSTRAINT [DF_Waste_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Waste] ADD  CONSTRAINT [DF_Waste_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[WastePoint] ADD  CONSTRAINT [DF_WastePoint_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[WastePoint] ADD  CONSTRAINT [DF_WastePoint_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Wastes] ADD  CONSTRAINT [DF_Wastes_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Wastes] ADD  CONSTRAINT [DF_Wastes_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[ActivityDate]  WITH CHECK ADD  CONSTRAINT [FK_ActivityDate_StoreActivityDate] FOREIGN KEY([StoreActivityDateId])
REFERENCES [dbo].[StoreActivityDate] ([Id])
GO
ALTER TABLE [dbo].[ActivityDate] CHECK CONSTRAINT [FK_ActivityDate_StoreActivityDate]
GO
ALTER TABLE [dbo].[Applicant]  WITH CHECK ADD  CONSTRAINT [FK_Applicant_RequestCooperation] FOREIGN KEY([RequestCooperationId])
REFERENCES [dbo].[RequestCooperation] ([Id])
GO
ALTER TABLE [dbo].[Applicant] CHECK CONSTRAINT [FK_Applicant_RequestCooperation]
GO
ALTER TABLE [dbo].[Branch]  WITH CHECK ADD  CONSTRAINT [FK_Branch_Company] FOREIGN KEY([CompanyId])
REFERENCES [dbo].[Company] ([Id])
GO
ALTER TABLE [dbo].[Branch] CHECK CONSTRAINT [FK_Branch_Company]
GO
ALTER TABLE [dbo].[BranchComment]  WITH CHECK ADD  CONSTRAINT [FK_BranchComment_Branch] FOREIGN KEY([BranchId])
REFERENCES [dbo].[Branch] ([Id])
GO
ALTER TABLE [dbo].[BranchComment] CHECK CONSTRAINT [FK_BranchComment_Branch]
GO
ALTER TABLE [dbo].[CityWaste]  WITH CHECK ADD  CONSTRAINT [FK_CityWaste_ProvinceWaste] FOREIGN KEY([ProvinceWasteId])
REFERENCES [dbo].[ProvinceWaste] ([Id])
GO
ALTER TABLE [dbo].[CityWaste] CHECK CONSTRAINT [FK_CityWaste_ProvinceWaste]
GO
ALTER TABLE [dbo].[Confirmation]  WITH CHECK ADD  CONSTRAINT [FK_Confirmation_User] FOREIGN KEY([UserId])
REFERENCES [dbo].[User] ([Id])
GO
ALTER TABLE [dbo].[Confirmation] CHECK CONSTRAINT [FK_Confirmation_User]
GO
ALTER TABLE [dbo].[Confirmation]  WITH CHECK ADD  CONSTRAINT [FK_Confirmation_UserWaste] FOREIGN KEY([UserWasteId])
REFERENCES [dbo].[UserWaste] ([Id])
GO
ALTER TABLE [dbo].[Confirmation] CHECK CONSTRAINT [FK_Confirmation_UserWaste]
GO
ALTER TABLE [dbo].[Insurance]  WITH CHECK ADD  CONSTRAINT [FK_Insurance_User] FOREIGN KEY([UserId])
REFERENCES [dbo].[User] ([Id])
GO
ALTER TABLE [dbo].[Insurance] CHECK CONSTRAINT [FK_Insurance_User]
GO
ALTER TABLE [dbo].[MiddleWasteTable]  WITH CHECK ADD  CONSTRAINT [FK_MiddleWasteTable_UserWaste] FOREIGN KEY([UserWasteId])
REFERENCES [dbo].[UserWaste] ([Id])
GO
ALTER TABLE [dbo].[MiddleWasteTable] CHECK CONSTRAINT [FK_MiddleWasteTable_UserWaste]
GO
ALTER TABLE [dbo].[MiddleWasteTable]  WITH CHECK ADD  CONSTRAINT [FK_MiddleWasteTable_Wastes] FOREIGN KEY([WastesId])
REFERENCES [dbo].[Wastes] ([Id])
GO
ALTER TABLE [dbo].[MiddleWasteTable] CHECK CONSTRAINT [FK_MiddleWasteTable_Wastes]
GO
ALTER TABLE [dbo].[Point]  WITH CHECK ADD  CONSTRAINT [FK_Point_User] FOREIGN KEY([UserId])
REFERENCES [dbo].[User] ([Id])
GO
ALTER TABLE [dbo].[Point] CHECK CONSTRAINT [FK_Point_User]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [FK_Product_ShopInfo] FOREIGN KEY([ShopInfoId])
REFERENCES [dbo].[ShopInfo] ([Id])
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [FK_Product_ShopInfo]
GO
ALTER TABLE [dbo].[ProductComment]  WITH CHECK ADD  CONSTRAINT [FK_ProductComment_Product] FOREIGN KEY([ProductId])
REFERENCES [dbo].[Product] ([Id])
GO
ALTER TABLE [dbo].[ProductComment] CHECK CONSTRAINT [FK_ProductComment_Product]
GO
ALTER TABLE [dbo].[ProductImage]  WITH CHECK ADD  CONSTRAINT [FK_ProductImage_Product] FOREIGN KEY([ProductId])
REFERENCES [dbo].[Product] ([Id])
GO
ALTER TABLE [dbo].[ProductImage] CHECK CONSTRAINT [FK_ProductImage_Product]
GO
ALTER TABLE [dbo].[ProductPrice]  WITH CHECK ADD  CONSTRAINT [FK_ProductPrice_Product] FOREIGN KEY([ProductId])
REFERENCES [dbo].[Product] ([Id])
GO
ALTER TABLE [dbo].[ProductPrice] CHECK CONSTRAINT [FK_ProductPrice_Product]
GO
ALTER TABLE [dbo].[RequestCooperation]  WITH CHECK ADD  CONSTRAINT [FK_RequestCooperation_Company] FOREIGN KEY([CompanyId])
REFERENCES [dbo].[Company] ([Id])
GO
ALTER TABLE [dbo].[RequestCooperation] CHECK CONSTRAINT [FK_RequestCooperation_Company]
GO
ALTER TABLE [dbo].[Sale]  WITH CHECK ADD  CONSTRAINT [FK_Sale_Product] FOREIGN KEY([ProductId])
REFERENCES [dbo].[Product] ([Id])
GO
ALTER TABLE [dbo].[Sale] CHECK CONSTRAINT [FK_Sale_Product]
GO
ALTER TABLE [dbo].[Sale]  WITH CHECK ADD  CONSTRAINT [FK_Sale_User] FOREIGN KEY([UserId])
REFERENCES [dbo].[User] ([Id])
GO
ALTER TABLE [dbo].[Sale] CHECK CONSTRAINT [FK_Sale_User]
GO
ALTER TABLE [dbo].[Service]  WITH CHECK ADD  CONSTRAINT [FK_Service_Store] FOREIGN KEY([StoreId])
REFERENCES [dbo].[Store] ([Id])
GO
ALTER TABLE [dbo].[Service] CHECK CONSTRAINT [FK_Service_Store]
GO
ALTER TABLE [dbo].[Service]  WITH CHECK ADD  CONSTRAINT [FK_Service_User] FOREIGN KEY([UserId])
REFERENCES [dbo].[User] ([Id])
GO
ALTER TABLE [dbo].[Service] CHECK CONSTRAINT [FK_Service_User]
GO
ALTER TABLE [dbo].[ServicePrice]  WITH CHECK ADD  CONSTRAINT [FK_ServicePrice_Service] FOREIGN KEY([ServiceId])
REFERENCES [dbo].[Service] ([Id])
GO
ALTER TABLE [dbo].[ServicePrice] CHECK CONSTRAINT [FK_ServicePrice_Service]
GO
ALTER TABLE [dbo].[ShopInfo]  WITH CHECK ADD  CONSTRAINT [FK_ShopInfo_Company] FOREIGN KEY([CompanyId])
REFERENCES [dbo].[Company] ([Id])
GO
ALTER TABLE [dbo].[ShopInfo] CHECK CONSTRAINT [FK_ShopInfo_Company]
GO
ALTER TABLE [dbo].[Signers]  WITH CHECK ADD  CONSTRAINT [FK_Signers_RequestCooperation] FOREIGN KEY([RequestCooperationId])
REFERENCES [dbo].[RequestCooperation] ([Id])
GO
ALTER TABLE [dbo].[Signers] CHECK CONSTRAINT [FK_Signers_RequestCooperation]
GO
ALTER TABLE [dbo].[Store]  WITH CHECK ADD  CONSTRAINT [FK_Store_User] FOREIGN KEY([UserId])
REFERENCES [dbo].[User] ([Id])
GO
ALTER TABLE [dbo].[Store] CHECK CONSTRAINT [FK_Store_User]
GO
ALTER TABLE [dbo].[StoreActivityDate]  WITH CHECK ADD  CONSTRAINT [FK_StoreActivityDate_Store] FOREIGN KEY([StoreId])
REFERENCES [dbo].[Store] ([Id])
GO
ALTER TABLE [dbo].[StoreActivityDate] CHECK CONSTRAINT [FK_StoreActivityDate_Store]
GO
ALTER TABLE [dbo].[StoreComment]  WITH CHECK ADD  CONSTRAINT [FK_StoreComment_Store] FOREIGN KEY([StoreId])
REFERENCES [dbo].[Store] ([Id])
GO
ALTER TABLE [dbo].[StoreComment] CHECK CONSTRAINT [FK_StoreComment_Store]
GO
ALTER TABLE [dbo].[StoreImage]  WITH CHECK ADD  CONSTRAINT [FK_StoreImage_Store] FOREIGN KEY([StoreId])
REFERENCES [dbo].[Store] ([Id])
GO
ALTER TABLE [dbo].[StoreImage] CHECK CONSTRAINT [FK_StoreImage_Store]
GO
ALTER TABLE [dbo].[User]  WITH CHECK ADD  CONSTRAINT [FK_User_UserCity] FOREIGN KEY([UserCityId])
REFERENCES [dbo].[UserCity] ([Id])
GO
ALTER TABLE [dbo].[User] CHECK CONSTRAINT [FK_User_UserCity]
GO
ALTER TABLE [dbo].[UserBranch]  WITH CHECK ADD  CONSTRAINT [FK_UserBranch_Branch] FOREIGN KEY([BranchId])
REFERENCES [dbo].[Branch] ([Id])
GO
ALTER TABLE [dbo].[UserBranch] CHECK CONSTRAINT [FK_UserBranch_Branch]
GO
ALTER TABLE [dbo].[UserBranch]  WITH CHECK ADD  CONSTRAINT [FK_UserBranch_User] FOREIGN KEY([UserId])
REFERENCES [dbo].[User] ([Id])
GO
ALTER TABLE [dbo].[UserBranch] CHECK CONSTRAINT [FK_UserBranch_User]
GO
ALTER TABLE [dbo].[UserCity]  WITH CHECK ADD  CONSTRAINT [FK_UserCity_UserProvince] FOREIGN KEY([UserProvinceId])
REFERENCES [dbo].[UserProvince] ([Id])
GO
ALTER TABLE [dbo].[UserCity] CHECK CONSTRAINT [FK_UserCity_UserProvince]
GO
ALTER TABLE [dbo].[UserRole]  WITH CHECK ADD  CONSTRAINT [FK_UserRole_Role] FOREIGN KEY([RoleId])
REFERENCES [dbo].[Role] ([Id])
GO
ALTER TABLE [dbo].[UserRole] CHECK CONSTRAINT [FK_UserRole_Role]
GO
ALTER TABLE [dbo].[UserRole]  WITH CHECK ADD  CONSTRAINT [FK_UserRole_User] FOREIGN KEY([UserId])
REFERENCES [dbo].[User] ([Id])
GO
ALTER TABLE [dbo].[UserRole] CHECK CONSTRAINT [FK_UserRole_User]
GO
ALTER TABLE [dbo].[UserWaste]  WITH CHECK ADD  CONSTRAINT [FK_UserWaste_User] FOREIGN KEY([UserId])
REFERENCES [dbo].[User] ([Id])
GO
ALTER TABLE [dbo].[UserWaste] CHECK CONSTRAINT [FK_UserWaste_User]
GO
ALTER TABLE [dbo].[Waste]  WITH CHECK ADD  CONSTRAINT [FK_Waste_Wastes] FOREIGN KEY([WastesId])
REFERENCES [dbo].[Wastes] ([Id])
GO
ALTER TABLE [dbo].[Waste] CHECK CONSTRAINT [FK_Waste_Wastes]
GO
ALTER TABLE [dbo].[WastePoint]  WITH CHECK ADD  CONSTRAINT [FK_WastePoint_Waste] FOREIGN KEY([WasteId])
REFERENCES [dbo].[Waste] ([Id])
GO
ALTER TABLE [dbo].[WastePoint] CHECK CONSTRAINT [FK_WastePoint_Waste]
GO
ALTER TABLE [dbo].[Wastes]  WITH CHECK ADD  CONSTRAINT [FK_Wastes_CityWaste] FOREIGN KEY([CityWasteId])
REFERENCES [dbo].[CityWaste] ([Id])
GO
ALTER TABLE [dbo].[Wastes] CHECK CONSTRAINT [FK_Wastes_CityWaste]
GO
ALTER TABLE [dbo].[Wastes]  WITH CHECK ADD  CONSTRAINT [FK_Wastes_User] FOREIGN KEY([UserId])
REFERENCES [dbo].[User] ([Id])
GO
ALTER TABLE [dbo].[Wastes] CHECK CONSTRAINT [FK_Wastes_User]
GO
ALTER TABLE [dbo].[ActivityDate]  WITH CHECK ADD  CONSTRAINT [CK_ActivityDate] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[ActivityDate] CHECK CONSTRAINT [CK_ActivityDate]
GO
ALTER TABLE [dbo].[Applicant]  WITH CHECK ADD  CONSTRAINT [CK_Applicant] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[Applicant] CHECK CONSTRAINT [CK_Applicant]
GO
ALTER TABLE [dbo].[Branch]  WITH CHECK ADD  CONSTRAINT [CK_Branch] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[Branch] CHECK CONSTRAINT [CK_Branch]
GO
ALTER TABLE [dbo].[BranchComment]  WITH CHECK ADD  CONSTRAINT [CK_BranchComment] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[BranchComment] CHECK CONSTRAINT [CK_BranchComment]
GO
ALTER TABLE [dbo].[CityWaste]  WITH CHECK ADD  CONSTRAINT [CK_CityWaste] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[CityWaste] CHECK CONSTRAINT [CK_CityWaste]
GO
ALTER TABLE [dbo].[Company]  WITH CHECK ADD  CONSTRAINT [CK_Company] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[Company] CHECK CONSTRAINT [CK_Company]
GO
ALTER TABLE [dbo].[Confirmation]  WITH CHECK ADD  CONSTRAINT [CK_Confirmation] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[Confirmation] CHECK CONSTRAINT [CK_Confirmation]
GO
ALTER TABLE [dbo].[Insurance]  WITH CHECK ADD  CONSTRAINT [CK_Insurance] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[Insurance] CHECK CONSTRAINT [CK_Insurance]
GO
ALTER TABLE [dbo].[MiddleWasteTable]  WITH CHECK ADD  CONSTRAINT [CK_MiddleWasteTable] CHECK  (([Status]='فعال' OR [Status]='غير فعال'))
GO
ALTER TABLE [dbo].[MiddleWasteTable] CHECK CONSTRAINT [CK_MiddleWasteTable]
GO
ALTER TABLE [dbo].[Point]  WITH CHECK ADD  CONSTRAINT [CK_Point] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[Point] CHECK CONSTRAINT [CK_Point]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [CK_Product] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [CK_Product]
GO
ALTER TABLE [dbo].[ProductComment]  WITH CHECK ADD  CONSTRAINT [CK_ProductComment] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[ProductComment] CHECK CONSTRAINT [CK_ProductComment]
GO
ALTER TABLE [dbo].[ProductImage]  WITH CHECK ADD  CONSTRAINT [CK_ProductImage] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[ProductImage] CHECK CONSTRAINT [CK_ProductImage]
GO
ALTER TABLE [dbo].[ProductPrice]  WITH CHECK ADD  CONSTRAINT [CK_ProductPrice] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[ProductPrice] CHECK CONSTRAINT [CK_ProductPrice]
GO
ALTER TABLE [dbo].[ProvinceWaste]  WITH CHECK ADD  CONSTRAINT [CK_ProvinceWaste] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[ProvinceWaste] CHECK CONSTRAINT [CK_ProvinceWaste]
GO
ALTER TABLE [dbo].[RequestCooperation]  WITH CHECK ADD  CONSTRAINT [CK_RequestCooperation] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[RequestCooperation] CHECK CONSTRAINT [CK_RequestCooperation]
GO
ALTER TABLE [dbo].[Role]  WITH CHECK ADD  CONSTRAINT [CK_Role] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[Role] CHECK CONSTRAINT [CK_Role]
GO
ALTER TABLE [dbo].[Sale]  WITH CHECK ADD  CONSTRAINT [CK_Sale] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[Sale] CHECK CONSTRAINT [CK_Sale]
GO
ALTER TABLE [dbo].[Service]  WITH CHECK ADD  CONSTRAINT [CK_Service] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[Service] CHECK CONSTRAINT [CK_Service]
GO
ALTER TABLE [dbo].[ServicePrice]  WITH CHECK ADD  CONSTRAINT [CK_ServicePrice] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[ServicePrice] CHECK CONSTRAINT [CK_ServicePrice]
GO
ALTER TABLE [dbo].[ShopInfo]  WITH CHECK ADD  CONSTRAINT [CK_ShopInfo] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[ShopInfo] CHECK CONSTRAINT [CK_ShopInfo]
GO
ALTER TABLE [dbo].[Signers]  WITH CHECK ADD  CONSTRAINT [CK_Signers] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[Signers] CHECK CONSTRAINT [CK_Signers]
GO
ALTER TABLE [dbo].[Store]  WITH CHECK ADD  CONSTRAINT [CK_Store] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[Store] CHECK CONSTRAINT [CK_Store]
GO
ALTER TABLE [dbo].[StoreActivityDate]  WITH CHECK ADD  CONSTRAINT [CK_StoreActivityDate] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[StoreActivityDate] CHECK CONSTRAINT [CK_StoreActivityDate]
GO
ALTER TABLE [dbo].[StoreComment]  WITH CHECK ADD  CONSTRAINT [CK_StoreComment] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[StoreComment] CHECK CONSTRAINT [CK_StoreComment]
GO
ALTER TABLE [dbo].[StoreImage]  WITH CHECK ADD  CONSTRAINT [CK_StoreImage] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[StoreImage] CHECK CONSTRAINT [CK_StoreImage]
GO
ALTER TABLE [dbo].[User]  WITH CHECK ADD  CONSTRAINT [CK_User] CHECK  (([Status]='فعال' OR [Status]='غيرفعال' AND [Gender]='زن' OR [Gender]='مرد'))
GO
ALTER TABLE [dbo].[User] CHECK CONSTRAINT [CK_User]
GO
ALTER TABLE [dbo].[UserBranch]  WITH CHECK ADD  CONSTRAINT [CK_UserBranch] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[UserBranch] CHECK CONSTRAINT [CK_UserBranch]
GO
ALTER TABLE [dbo].[UserCity]  WITH CHECK ADD  CONSTRAINT [CK_UserCity] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[UserCity] CHECK CONSTRAINT [CK_UserCity]
GO
ALTER TABLE [dbo].[UserProvince]  WITH CHECK ADD  CONSTRAINT [CK_UserProvince] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[UserProvince] CHECK CONSTRAINT [CK_UserProvince]
GO
ALTER TABLE [dbo].[UserRole]  WITH CHECK ADD  CONSTRAINT [CK_UserRole] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[UserRole] CHECK CONSTRAINT [CK_UserRole]
GO
ALTER TABLE [dbo].[UserWaste]  WITH CHECK ADD  CONSTRAINT [CK_UserWaste] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[UserWaste] CHECK CONSTRAINT [CK_UserWaste]
GO
ALTER TABLE [dbo].[Waste]  WITH CHECK ADD  CONSTRAINT [CK_Waste] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[Waste] CHECK CONSTRAINT [CK_Waste]
GO
ALTER TABLE [dbo].[WastePoint]  WITH CHECK ADD  CONSTRAINT [CK_WastePoint] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[WastePoint] CHECK CONSTRAINT [CK_WastePoint]
GO
ALTER TABLE [dbo].[Wastes]  WITH CHECK ADD  CONSTRAINT [CK_Wastes] CHECK  (([Status]='فعال' OR [Status]='غيرفعال'))
GO
ALTER TABLE [dbo].[Wastes] CHECK CONSTRAINT [CK_Wastes]
GO
USE [master]
GO
ALTER DATABASE [db_Bordbord] SET  READ_WRITE 
GO
