USE [master]
GO
/****** Object:  Database [db_Samand]    Script Date: 7/29/2024 1:03:22 PM ******/
CREATE DATABASE [db_Samand]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'db_Samand', FILENAME = N'D:\db_Samand.mdf' , SIZE = 73728KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'db_Samand_log', FILENAME = N'D:\db_Samand_log.ldf' , SIZE = 204800KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [db_Samand] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [db_Samand].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [db_Samand] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [db_Samand] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [db_Samand] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [db_Samand] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [db_Samand] SET ARITHABORT OFF 
GO
ALTER DATABASE [db_Samand] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [db_Samand] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [db_Samand] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [db_Samand] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [db_Samand] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [db_Samand] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [db_Samand] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [db_Samand] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [db_Samand] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [db_Samand] SET  DISABLE_BROKER 
GO
ALTER DATABASE [db_Samand] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [db_Samand] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [db_Samand] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [db_Samand] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [db_Samand] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [db_Samand] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [db_Samand] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [db_Samand] SET RECOVERY FULL 
GO
ALTER DATABASE [db_Samand] SET  MULTI_USER 
GO
ALTER DATABASE [db_Samand] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [db_Samand] SET DB_CHAINING OFF 
GO
ALTER DATABASE [db_Samand] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [db_Samand] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [db_Samand] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [db_Samand] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
EXEC sys.sp_db_vardecimal_storage_format N'db_Samand', N'ON'
GO
ALTER DATABASE [db_Samand] SET QUERY_STORE = ON
GO
ALTER DATABASE [db_Samand] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200)
GO
USE [db_Samand]
GO
/****** Object:  UserDefinedDataType [dbo].[Name]    Script Date: 7/29/2024 1:03:22 PM ******/
CREATE TYPE [dbo].[Name] FROM [nvarchar](50) NOT NULL
GO
/****** Object:  UserDefinedDataType [dbo].[Status]    Script Date: 7/29/2024 1:03:22 PM ******/
CREATE TYPE [dbo].[Status] FROM [nvarchar](15) NOT NULL
GO
/****** Object:  Table [dbo].[Accountant]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Accountant](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [dbo].[Name] NOT NULL,
	[LastName] [dbo].[Name] NOT NULL,
	[FatherName] [dbo].[Name] NOT NULL,
	[BirthDate] [datetime] NOT NULL,
	[PhoneNumber] [nchar](11) NOT NULL,
	[WorkExperience] [bit] NOT NULL,
	[Gender] [nvarchar](3) NOT NULL,
	[IsMarried] [bit] NOT NULL,
	[NationalCode] [nchar](10) NOT NULL,
	[Telephone] [nchar](11) NULL,
	[IntroductionType] [nvarchar](100) NOT NULL,
	[SoldieringStatus] [bit] NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[BloodType] [varchar](3) NULL,
	[IsInsurance] [bit] NOT NULL,
	[IsHealthy] [bit] NOT NULL,
	[IsDegrees] [bit] NOT NULL,
	[ChildrenNumber] [nvarchar](2) NOT NULL,
	[IdentificationPhoto] [varbinary](max) NOT NULL,
	[CriminalRecord] [varbinary](max) NOT NULL,
	[PhotoSelf] [varbinary](max) NOT NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[IdentificationPhotoUrl] [nvarchar](2000) NULL,
	[CriminalRecordUrl] [nvarchar](2000) NULL,
	[PhotoSelfUrl] [nvarchar](2000) NULL,
 CONSTRAINT [PK_Accountant] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BirthCityStaff]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BirthCityStaff](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[BirthCountryStaffId] [int] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
 CONSTRAINT [PK_BirthCityDoctor] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BirthCountryStaff]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BirthCountryStaff](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_BirthCountryDoctor] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[BirthPlaceStaff]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BirthPlaceStaff](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[BirthCityStaffId] [int] NOT NULL,
 CONSTRAINT [PK_BirthPlaceDoctor] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Buyer]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Buyer](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [dbo].[Name] NOT NULL,
	[LastName] [dbo].[Name] NOT NULL,
	[BirthDate] [datetime] NOT NULL,
	[PhoneNumber] [nchar](11) NOT NULL,
	[Gender] [nvarchar](3) NOT NULL,
	[NationalCode] [nchar](10) NOT NULL,
	[Telephone] [nchar](11) NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[PhotoSelf] [varbinary](max) NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[Address] [nvarchar](max) NOT NULL,
	[Url] [nvarchar](2000) NULL,
 CONSTRAINT [PK_Buyer] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Car]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Car](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[Brand] [dbo].[Name] NOT NULL,
	[Number] [nvarchar](8) NOT NULL,
	[Color] [nvarchar](50) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[Note] [nvarchar](max) NULL,
	[Capacity] [nvarchar](2) NOT NULL,
	[DriverId] [int] NOT NULL,
 CONSTRAINT [PK_Car] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[City]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[City](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[ProvinceId] [int] NOT NULL,
 CONSTRAINT [PK_City_1] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Club]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Club](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
	[ClubAddress] [nvarchar](max) NOT NULL,
	[Meterage] [nvarchar](7) NOT NULL,
	[ClubType] [dbo].[Name] NOT NULL,
	[EstablishmentDate] [datetime] NOT NULL,
	[HorseCapacity] [nvarchar](4) NOT NULL,
	[PhoneNumber] [nchar](11) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[Note] [nvarchar](max) NULL,
	[WebSite] [nvarchar](2000) NULL,
	[Email] [varchar](100) NULL,
	[VillageId] [int] NOT NULL,
	[MatchPossibility] [bit] NOT NULL,
	[Longitude] [int] NOT NULL,
	[latitude] [int] NOT NULL,
	[OwnerShipType] [dbo].[Name] NOT NULL,
	[Logo] [varbinary](max) NULL,
	[IsLicense] [bit] NOT NULL,
	[اجاره رهن فروش] [nchar](10) NULL,
 CONSTRAINT [PK_Club] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ClubFacilities]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ClubFacilities](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ClubId] [int] NOT NULL,
	[FacilitiesId] [int] NOT NULL,
 CONSTRAINT [PK_ClubFacilities] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ClubOwner]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ClubOwner](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ClubId] [int] NOT NULL,
	[OwnerId] [int] NOT NULL,
 CONSTRAINT [PK_ClubOwner] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ClubPhoto]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ClubPhoto](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Url] [nvarchar](2000) NULL,
	[Title] [dbo].[Name] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[Image] [varbinary](max) NOT NULL,
	[ClubId] [int] NOT NULL,
 CONSTRAINT [PK_ClubPhoto] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ClubSpaces]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ClubSpaces](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[SpacesId] [int] NOT NULL,
	[ClubId] [int] NOT NULL,
 CONSTRAINT [PK_ClubSpaces_1] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ClubStaff]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ClubStaff](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ClubId] [int] NOT NULL,
	[StaffId] [int] NOT NULL,
 CONSTRAINT [PK_ClubStaff] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CommentPhoto]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CommentPhoto](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Image] [varbinary](max) NULL,
	[Url] [nvarchar](2000) NULL,
	[CommentsId] [int] NOT NULL,
	[InsertDate] [datetime] NULL,
	[UpdateDate] [datetime] NULL,
	[Status] [dbo].[Status] NULL,
 CONSTRAINT [PK_CommentPhoto] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CommentRecipient]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CommentRecipient](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ClubId] [int] NULL,
	[StaffId] [int] NULL,
	[ShopInfoId] [int] NULL,
	[ProductId] [int] NULL,
	[HorseInfoId] [int] NULL,
 CONSTRAINT [PK_CommentRecipient] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Comments]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Comments](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FullName] [dbo].[Name] NULL,
	[Score] [int] NOT NULL,
	[ProposalType] [bit] NOT NULL,
	[Text] [nvarchar](max) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[CommentRecipientId] [int] NOT NULL,
	[ToCommentId] [int] NOT NULL,
 CONSTRAINT [PK_Comments] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CompanyCity]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CompanyCity](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[CompanyCountryId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_CompanyCity] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CompanyCountry]    Script Date: 7/29/2024 1:03:22 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CompanyCountry](
	[Id] [int] NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_CompanyCountry] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Degrees]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Degrees](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Url] [nvarchar](2000) NULL,
	[Title] [dbo].[Name] NULL,
	[Image] [varbinary](max) NULL,
	[InsertDate] [datetime] NULL,
	[UpdateDate] [datetime] NULL,
	[Status] [dbo].[Status] NULL,
	[StaffId] [int] NOT NULL,
 CONSTRAINT [PK_Degrees] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Doctor]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Doctor](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [dbo].[Name] NOT NULL,
	[LastName] [dbo].[Name] NOT NULL,
	[FatherName] [dbo].[Name] NOT NULL,
	[BirthDate] [datetime] NOT NULL,
	[PhoneNumber] [nchar](11) NOT NULL,
	[WorkExperience] [bit] NOT NULL,
	[Gender] [nvarchar](3) NOT NULL,
	[IdentificationPhoto] [varbinary](max) NOT NULL,
	[IsMarried] [bit] NOT NULL,
	[NationalCode] [nchar](10) NOT NULL,
	[Telephone] [nchar](11) NULL,
	[CriminalRecord] [varbinary](max) NOT NULL,
	[IntroductionType] [nvarchar](100) NOT NULL,
	[SoldieringStatus] [bit] NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[BloodType] [varchar](3) NULL,
	[IsInsurance] [bit] NOT NULL,
	[PhotoSelf] [varbinary](max) NOT NULL,
	[IsHealthy] [bit] NOT NULL,
	[IsDegrees] [bit] NOT NULL,
	[ChildrenNumber] [nvarchar](2) NOT NULL,
	[License] [bit] NOT NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[IdentificationPhotoUrl] [nvarchar](2000) NULL,
	[CriminalRecordUrl] [nvarchar](2000) NULL,
	[PhotoSelfUrl] [nvarchar](2000) NULL,
 CONSTRAINT [PK_Doctor] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Driver]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Driver](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [dbo].[Name] NOT NULL,
	[LastName] [dbo].[Name] NOT NULL,
	[FatherName] [dbo].[Name] NOT NULL,
	[BirthDate] [datetime] NOT NULL,
	[PhoneNumber] [nchar](11) NOT NULL,
	[WorkExperience] [bit] NOT NULL,
	[Gender] [nvarchar](3) NOT NULL,
	[IdentificationPhoto] [varbinary](max) NOT NULL,
	[IsMarried] [bit] NOT NULL,
	[NationalCode] [nchar](10) NOT NULL,
	[Telephone] [nchar](11) NULL,
	[CriminalRecord] [varbinary](max) NOT NULL,
	[IntroductionType] [nvarchar](100) NOT NULL,
	[SoldieringStatus] [bit] NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[BloodType] [varchar](3) NULL,
	[IsInsurance] [bit] NOT NULL,
	[PhotoSelf] [varbinary](max) NOT NULL,
	[IsHealthy] [bit] NOT NULL,
	[IsDegrees] [bit] NOT NULL,
	[ChildrenNumber] [nvarchar](2) NOT NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[IdentificationPhotoUrl] [nvarchar](2000) NULL,
	[CriminalRecordUrl] [nvarchar](2000) NULL,
	[PhotoSelfUrl] [nvarchar](2000) NULL,
 CONSTRAINT [PK_Driver] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Exercise]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Exercise](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[Type] [dbo].[Name] NOT NULL,
	[FromDate] [date] NOT NULL,
	[ToDate] [date] NOT NULL,
	[SetNumber] [nvarchar](3) NOT NULL,
	[Note] [nvarchar](max) NULL,
	[Intensity] [dbo].[Name] NOT NULL,
	[ExercisesTime] [nvarchar](100) NOT NULL,
	[ExercisesId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_Exercise] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Exercises]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Exercises](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Price] [money] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_Exercises] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Experts]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Experts](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [dbo].[Name] NOT NULL,
	[LastName] [dbo].[Name] NOT NULL,
	[FatherName] [dbo].[Name] NOT NULL,
	[BirthDate] [datetime] NOT NULL,
	[PhoneNumber] [nchar](11) NOT NULL,
	[WorkExperience] [bit] NOT NULL,
	[Gender] [nvarchar](3) NOT NULL,
	[IsMarried] [bit] NOT NULL,
	[NationalCode] [nchar](10) NOT NULL,
	[Telephone] [nchar](11) NULL,
	[IntroductionType] [nvarchar](100) NOT NULL,
	[SoldieringStatus] [bit] NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[BloodType] [varchar](3) NULL,
	[IsInsurance] [bit] NOT NULL,
	[IsHealthy] [bit] NOT NULL,
	[IsDegrees] [bit] NOT NULL,
	[ChildrenNumber] [nvarchar](2) NOT NULL,
	[IdentificationPhoto] [varbinary](max) NOT NULL,
	[CriminalRecord] [varbinary](max) NOT NULL,
	[PhotoSelf] [varbinary](max) NOT NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[IdentificationPhotoUrl] [nvarchar](2000) NULL,
	[CriminalRecordUrl] [nvarchar](2000) NULL,
	[PhotoSelfUrl] [nvarchar](2000) NULL,
 CONSTRAINT [PK_Experts] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Facilities]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Facilities](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_Facilities] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Food]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Food](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[Brand] [dbo].[Name] NOT NULL,
	[Unity] [nvarchar](50) NOT NULL,
	[TotalAmount] [nvarchar](50) NOT NULL,
	[TotalPrice] [money] NOT NULL,
	[FromDate] [date] NOT NULL,
	[ToDate] [date] NOT NULL,
	[UseCourse] [nvarchar](max) NOT NULL,
	[Dosage] [dbo].[Name] NOT NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[NutritionId] [int] NOT NULL,
 CONSTRAINT [PK_Food] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[GenuineSeller]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[GenuineSeller](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[IdentitySerial] [nchar](6) NOT NULL,
	[CardNumber] [nchar](16) NOT NULL,
	[ShabaNumber] [nchar](24) NULL,
	[HasSold] [bit] NOT NULL,
	[Job] [dbo].[Name] NOT NULL,
	[CardOwner] [dbo].[Name] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_GenuineSeller] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[GuardOrStorekeeper]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[GuardOrStorekeeper](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [dbo].[Name] NOT NULL,
	[LastName] [dbo].[Name] NOT NULL,
	[FatherName] [dbo].[Name] NOT NULL,
	[BirthDate] [datetime] NOT NULL,
	[PhoneNumber] [nchar](11) NOT NULL,
	[WorkExperience] [bit] NOT NULL,
	[Gender] [nvarchar](3) NOT NULL,
	[IsMarried] [bit] NOT NULL,
	[NationalCode] [nchar](10) NOT NULL,
	[Telephone] [nchar](11) NULL,
	[IntroductionType] [nvarchar](100) NOT NULL,
	[SoldieringStatus] [bit] NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[BloodType] [varchar](3) NULL,
	[IsInsurance] [bit] NOT NULL,
	[IsHealthy] [bit] NOT NULL,
	[IsDegrees] [bit] NOT NULL,
	[ChildrenNumber] [nvarchar](2) NOT NULL,
	[BodyPower] [nvarchar](5) NOT NULL,
	[IsAthlete] [bit] NOT NULL,
	[IdentificationPhoto] [varbinary](max) NOT NULL,
	[CriminalRecord] [varbinary](max) NOT NULL,
	[PhotoSelf] [varbinary](max) NOT NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[IdentificationPhotoUrl] [nvarchar](2000) NULL,
	[CriminalRecordUrl] [nvarchar](2000) NULL,
	[PhotoSelfUrl] [nvarchar](2000) NULL,
 CONSTRAINT [PK_GuardOrStorekeeper] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HairStylist]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HairStylist](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [dbo].[Name] NOT NULL,
	[LastName] [dbo].[Name] NOT NULL,
	[FatherName] [dbo].[Name] NOT NULL,
	[BirthDate] [datetime] NOT NULL,
	[PhoneNumber] [nchar](11) NOT NULL,
	[WorkExperience] [bit] NOT NULL,
	[Gender] [nvarchar](3) NOT NULL,
	[IdentificationPhoto] [varbinary](max) NOT NULL,
	[IsMarried] [bit] NOT NULL,
	[NationalCode] [nchar](10) NOT NULL,
	[Telephone] [nchar](11) NULL,
	[CriminalRecord] [varbinary](max) NOT NULL,
	[IntroductionType] [nvarchar](100) NOT NULL,
	[SoldieringStatus] [bit] NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[BloodType] [varchar](3) NULL,
	[IsInsurance] [bit] NOT NULL,
	[PhotoSelf] [varbinary](max) NOT NULL,
	[IsHealthy] [bit] NOT NULL,
	[IsDegrees] [bit] NOT NULL,
	[HairDressingDegree] [image] NULL,
	[ChildrenNumber] [nvarchar](2) NOT NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[IdentificationPhotoUrl] [nvarchar](2000) NULL,
	[CriminalRecordUrl] [nvarchar](2000) NULL,
	[PhotoSelfUrl] [nvarchar](2000) NULL,
 CONSTRAINT [PK_HairStylist] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HealthCondition]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HealthCondition](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NULL,
	[UpdateDate] [datetime] NULL,
	[Status] [dbo].[Status] NULL,
	[HorseInfoId] [int] NOT NULL,
 CONSTRAINT [PK_HealthCondition] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HealthConditionStaff]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HealthConditionStaff](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NULL,
	[UpdateDate] [datetime] NULL,
	[Status] [dbo].[Status] NULL,
	[StaffId] [int] NOT NULL,
 CONSTRAINT [PK_HealthConditionStaff] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HorseCity]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HorseCity](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[HorseProvinceId] [int] NULL,
 CONSTRAINT [PK_LievCity] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HorseCountry]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HorseCountry](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
 CONSTRAINT [PK_LiveCountry] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HorseExercises]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HorseExercises](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ExercisesId] [int] NOT NULL,
	[HorseInfoId] [int] NOT NULL,
 CONSTRAINT [PK_HorseExercises] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HorseInfo]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HorseInfo](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[RaceType] [dbo].[Name] NOT NULL,
	[FatherName] [dbo].[Name] NULL,
	[MotherName] [dbo].[Name] NULL,
	[MotherRace] [dbo].[Name] NULL,
	[FatherRace] [dbo].[Name] NULL,
	[Color] [nvarchar](20) NOT NULL,
	[Gender] [nvarchar](6) NOT NULL,
	[BirthDate] [datetime] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[Note] [nvarchar](max) NULL,
	[IsForSale] [bit] NOT NULL,
	[IsRentable] [bit] NOT NULL,
	[IsExchangeable] [bit] NOT NULL,
	[Height] [nvarchar](3) NOT NULL,
	[Weightفرمول دارد] [nvarchar](4) NOT NULL,
	[IsSterile] [bit] NOT NULL,
	[BloodType] [varchar](4) NOT NULL,
	[ChildrenCount] [nvarchar](2) NULL,
	[HorsePlaceId] [int] NULL,
	[HorseType] [dbo].[Name] NOT NULL,
	[IsWinner] [bit] NOT NULL,
	[امتیاز بدن] [nchar](10) NULL,
	[AncestryNumber] [nchar](14) NULL,
	[IsImport] [bit] NOT NULL,
	[DeathDate] [date] NULL,
	[OwnerId] [int] NOT NULL,
 CONSTRAINT [PK_HorseInfo] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HorseNutrition]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HorseNutrition](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[HorseInfoId] [int] NOT NULL,
	[NutritionId] [int] NOT NULL,
 CONSTRAINT [PK_HorseNutrition] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HorseOwner]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HorseOwner](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ClubId] [int] NULL,
	[FirstName] [dbo].[Name] NOT NULL,
	[LastName] [dbo].[Name] NOT NULL,
	[FatherName] [dbo].[Name] NOT NULL,
	[BirthDate] [datetime] NOT NULL,
	[PhoneNumber] [nchar](11) NOT NULL,
	[Gender] [nvarchar](3) NOT NULL,
	[NationalCode] [nchar](10) NOT NULL,
	[Telephone] [nchar](11) NULL,
	[IntroductionType] [nvarchar](100) NOT NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[PhotoSelf] [image] NOT NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[LivePlaceStaffId] [int] NOT NULL,
	[Url] [nvarchar](2000) NULL,
 CONSTRAINT [PK_HorseSellerJoin] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HorsePart]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HorsePart](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[HorseCityId] [int] NULL,
 CONSTRAINT [PK_HorsePart] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HorsePlace]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HorsePlace](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Club] [nvarchar](100) NULL,
	[Status] [dbo].[Status] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[HorseVillageId] [int] NULL,
 CONSTRAINT [PK_LivePlace] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HorsePrice]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HorsePrice](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[HorseInfoId] [int] NOT NULL,
	[HorseOwnerId] [int] NOT NULL,
	[Date] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Price] [money] NOT NULL,
 CONSTRAINT [PK_HourseDeals] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HorseProvince]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HorseProvince](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[HorseCountryId] [int] NULL,
 CONSTRAINT [PK_HorseProvince] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HorseTrainer]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HorseTrainer](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ExercisesId] [int] NOT NULL,
	[TrainerId] [int] NOT NULL,
 CONSTRAINT [PK_HorseTrainer] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HorseVillage]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HorseVillage](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[HorsePartId] [int] NULL,
 CONSTRAINT [PK_HorseVillage] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Insurance]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Insurance](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NULL,
	[Type] [dbo].[Name] NULL,
	[ExpirationDate] [datetime] NULL,
	[StaffId] [int] NOT NULL,
	[Insertdate] [datetime] NULL,
	[UpdateDate] [datetime] NULL,
	[Status] [dbo].[Status] NULL,
 CONSTRAINT [PK_Insurance] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LegalSeller]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LegalSeller](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[CompanyName] [dbo].[Name] NOT NULL,
	[EconomicCode] [nchar](12) NOT NULL,
	[CompanyNationalCode] [nchar](10) NOT NULL,
	[CompanyType] [dbo].[Name] NOT NULL,
	[ShabaNumber] [nchar](24) NOT NULL,
	[Address] [nvarchar](max) NOT NULL,
	[CompanyCityId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_Seller] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Licence]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Licence](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Type] [nchar](1) NOT NULL,
	[Image] [varbinary](max) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[DriverId] [int] NOT NULL,
	[Url] [nvarchar](2000) NULL,
 CONSTRAINT [PK_Certificate] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LiveCityStaff]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LiveCityStaff](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[LiveCountryStaffId] [int] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_LiveCityStaff] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LiveCountryStaff]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LiveCountryStaff](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_LiveCountryStaff] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LivePlaceStaff]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LivePlaceStaff](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Address] [nvarchar](max) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[LiveCityStaffId] [int] NOT NULL,
 CONSTRAINT [PK_LivePlaceStaff] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Manager]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Manager](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [dbo].[Name] NOT NULL,
	[LastName] [dbo].[Name] NOT NULL,
	[FatherName] [dbo].[Name] NOT NULL,
	[BirthDate] [datetime] NOT NULL,
	[PhoneNumber] [nchar](11) NOT NULL,
	[WorkExperience] [bit] NOT NULL,
	[Gender] [nvarchar](3) NOT NULL,
	[IdentificationPhoto] [varbinary](max) NOT NULL,
	[IsMarried] [bit] NOT NULL,
	[NationalCode] [nchar](10) NOT NULL,
	[Telephone] [nchar](11) NULL,
	[CriminalRecord] [varbinary](max) NOT NULL,
	[IntroductionType] [nvarchar](100) NOT NULL,
	[SoldieringStatus] [bit] NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[BloodType] [varchar](3) NULL,
	[IsInsurance] [bit] NOT NULL,
	[PhotoSelf] [varbinary](max) NOT NULL,
	[IsHealthy] [bit] NOT NULL,
	[IsDegrees] [bit] NOT NULL,
	[ChildrenNumber] [nvarchar](2) NOT NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[IdentificationPhotoUrl] [nvarchar](2000) NULL,
	[CriminalRecordUrl] [nvarchar](2000) NULL,
	[PhotoSelfUrl] [nvarchar](2000) NULL,
 CONSTRAINT [PK_Manager] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Nutrition]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Nutrition](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[PrescriptionPrice] [money] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_Nutrition] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Owner]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Owner](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [dbo].[Name] NOT NULL,
	[LastName] [dbo].[Name] NOT NULL,
	[FatherName] [dbo].[Name] NOT NULL,
	[BirthDate] [datetime] NOT NULL,
	[PhoneNumber] [nchar](11) NOT NULL,
	[Gender] [nvarchar](3) NOT NULL,
	[IdentificationPhoto] [varbinary](max) NOT NULL,
	[NationalCode] [nchar](10) NOT NULL,
	[Telephone] [nchar](11) NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[BloodType] [varchar](3) NULL,
	[PhotoSelf] [varbinary](max) NOT NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[Email] [nvarchar](100) NULL,
	[OwnerOrAgent] [nvarchar](30) NOT NULL,
	[QrCode] [varbinary](max) NULL,
	[IdentificationPhotoUrl] [nvarchar](2000) NULL,
	[PhotoSelfUrl] [nvarchar](2000) NULL,
	[QrCodeUrl] [nvarchar](2000) NULL,
 CONSTRAINT [PK_Owner] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Part]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Part](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NULL,
	[InsertDate] [datetime] NULL,
	[UpdateDate] [datetime] NULL,
	[Status] [dbo].[Status] NULL,
	[CityId] [int] NOT NULL,
 CONSTRAINT [PK_Part] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Person]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Person](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[PersonCityId] [int] NOT NULL,
	[BuyerId] [int] NOT NULL,
	[SellersId] [int] NULL,
 CONSTRAINT [PK_Person] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PersonCity]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PersonCity](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[PersonCountryId] [int] NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_PersonCity] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PersonCountry]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PersonCountry](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_PersonCountry] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Photo]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Photo](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Url] [nvarchar](2000) NULL,
	[Title] [dbo].[Name] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[HorseInfoId] [int] NOT NULL,
	[Image] [varbinary](max) NOT NULL,
 CONSTRAINT [PK_Photo] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Prescription]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Prescription](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[NutritionId] [int] NOT NULL,
	[ExpertsId] [int] NOT NULL,
 CONSTRAINT [PK_Nutritionist] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Product]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Product](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ProductType] [nvarchar](100) NOT NULL,
	[کامل نیست] [nchar](10) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_Product] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Province]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Province](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
 CONSTRAINT [PK_Province] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Race]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Race](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[HorseInfoId] [int] NOT NULL,
 CONSTRAINT [PK_Race] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[RaceHistories]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RaceHistories](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[HorseInfoId] [int] NOT NULL,
	[Date] [datetime] NOT NULL,
	[RiderPersonIdیقفیقفیغف] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[مسابقات آیدی] [int] NOT NULL,
	[Image] [varbinary](max) NOT NULL,
	[Url] [nvarchar](2000) NULL,
 CONSTRAINT [PK_RaceHistories] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[RoleAccess]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RoleAccess](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[RoleId] [int] NOT NULL,
	[AllowedUrl] [nvarchar](2048) NOT NULL,
	[DeniedUrl] [nvarchar](2048) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_RoleAccess] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Roles]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Roles](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
 CONSTRAINT [PK_Roles] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Sellers]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Sellers](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[LegalSellerId] [int] NULL,
	[GenuineSellerId] [int] NULL,
 CONSTRAINT [PK_Sellers] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ShopCity]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ShopCity](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[ShopCountryId] [int] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_ShopCity] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ShopCountry]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ShopCountry](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_ShopCountry] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ShopInfo]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ShopInfo](
	[Id] [int] NOT NULL,
	[SellersId] [int] NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[OfflineShop] [bit] NOT NULL,
	[ShopCityId] [int] NULL,
	[ShopAddress] [nvarchar](max) NULL,
	[ShopPhoto] [varbinary](max) NOT NULL,
	[کامل نیست] [nchar](10) NULL,
	[Url] [nvarchar](2000) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_ShopInfo] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ShopProduct]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ShopProduct](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ShopInfoId] [int] NOT NULL,
	[ProductId] [int] NOT NULL,
 CONSTRAINT [PK_ShopProduct] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Signers]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Signers](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[LegalSellerId] [int] NOT NULL,
	[FullName] [dbo].[Name] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_Signers] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Spaces]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Spaces](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[Metrage] [nvarchar](7) NOT NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_ClubSpaces] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Staff]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Staff](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[DriverId] [int] NULL,
	[GuardOrStorekeeperId] [int] NULL,
	[WorkerId] [int] NULL,
	[HorseTrainerId] [int] NULL,
	[ExpertsId] [int] NULL,
	[AccountantId] [int] NULL,
	[HairStylistId] [int] NULL,
	[DoctorId] [int] NULL,
	[ManagerId] [int] NULL,
	[LivePlaceStaffId] [int] NOT NULL,
	[BirthPlaceStaffId] [int] NOT NULL,
 CONSTRAINT [PK_Staff] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ToComment]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ToComment](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[BuyerId] [int] NULL,
	[OwnerId] [int] NULL,
	[SellersId] [int] NULL,
	[StaffId] [int] NULL,
	[HorseOwnerId] [int] NULL,
 CONSTRAINT [PK_ToComment] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Trainer]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Trainer](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [dbo].[Name] NOT NULL,
	[LastName] [dbo].[Name] NOT NULL,
	[FatherName] [dbo].[Name] NOT NULL,
	[BirthDate] [datetime] NOT NULL,
	[PhoneNumber] [nchar](11) NOT NULL,
	[WorkExperience] [bit] NOT NULL,
	[Gender] [nvarchar](3) NOT NULL,
	[IsMarried] [bit] NOT NULL,
	[NationalCode] [nchar](10) NOT NULL,
	[Telephone] [nchar](11) NULL,
	[IntroductionType] [nvarchar](100) NOT NULL,
	[SoldieringStatus] [bit] NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[BloodType] [varchar](3) NULL,
	[IsInsurance] [bit] NOT NULL,
	[IsHealthy] [bit] NOT NULL,
	[IsDegrees] [bit] NOT NULL,
	[ChildrenNumber] [nvarchar](2) NOT NULL,
	[PhotoSelf] [varbinary](max) NOT NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[IdentificationPhoto] [varbinary](max) NOT NULL,
	[CriminalRecord] [varbinary](max) NOT NULL,
	[Certificate] [varbinary](max) NULL,
	[PhotoSelfUrl] [nvarchar](2000) NULL,
	[IdentificationPhotoUrl] [nvarchar](2000) NULL,
	[CriminalRecordUrl] [nvarchar](2000) NULL,
	[CertificateUrl] [nvarchar](2000) NULL,
 CONSTRAINT [PK_horse trainer] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Type]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Type](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ClubId] [int] NOT NULL,
	[TypesOfClubHorsesId] [int] NOT NULL,
 CONSTRAINT [PK_Type] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[TypesOfClubHorses]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[TypesOfClubHorses](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
 CONSTRAINT [PK_TypesOfClubHorses] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[UserRoles]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UserRoles](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[RoleId] [int] NOT NULL,
	[UsersId] [int] NOT NULL,
 CONSTRAINT [PK_UserRoles] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[Id] [int] NOT NULL,
	[Username] [nvarchar](100) NOT NULL,
	[Password] [nvarchar](50) NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[HorseOwnerId] [int] NULL,
	[OwnerId] [int] NULL,
	[StaffId] [int] NULL,
	[Email] [varchar](100) NULL,
	[PersonId] [int] NULL,
	[Phonenumber] [nchar](11) NULL,
 CONSTRAINT [PK_Users] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Village]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Village](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [dbo].[Name] NULL,
	[PartId] [int] NOT NULL,
	[InsertDate] [datetime] NULL,
	[UpdateDate] [datetime] NULL,
	[Status] [dbo].[Status] NULL,
 CONSTRAINT [PK_Village] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Worker]    Script Date: 7/29/2024 1:03:23 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Worker](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [dbo].[Name] NOT NULL,
	[LastName] [dbo].[Name] NOT NULL,
	[FatherName] [dbo].[Name] NOT NULL,
	[BirthDate] [datetime] NOT NULL,
	[PhoneNumber] [nchar](11) NOT NULL,
	[WorkExperience] [bit] NOT NULL,
	[Gender] [nvarchar](3) NOT NULL,
	[IdentificationPhoto] [varbinary](max) NOT NULL,
	[IsMarried] [bit] NOT NULL,
	[NationalCode] [nchar](10) NOT NULL,
	[Telephone] [nchar](11) NULL,
	[CriminalRecord] [varbinary](max) NOT NULL,
	[IntroductionType] [nvarchar](100) NOT NULL,
	[SoldieringStatus] [bit] NULL,
	[PostalCode] [nchar](10) NOT NULL,
	[BloodType] [varchar](3) NULL,
	[IsInsurance] [bit] NOT NULL,
	[PhotoSelf] [varbinary](max) NOT NULL,
	[IsHealthy] [bit] NOT NULL,
	[IsDegrees] [bit] NOT NULL,
	[ChildrenNumber] [nvarchar](2) NOT NULL,
	[Note] [nvarchar](max) NULL,
	[InsertDate] [datetime] NOT NULL,
	[UpdateDate] [datetime] NOT NULL,
	[Status] [dbo].[Status] NOT NULL,
	[IdentificationPhotoUrl] [nvarchar](2000) NULL,
	[CriminalRecordUrl] [nvarchar](2000) NULL,
	[PhotoSelfUrl] [nvarchar](2000) NULL,
 CONSTRAINT [PK_Worker] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
ALTER TABLE [dbo].[Accountant] ADD  CONSTRAINT [DF_Accountant_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Accountant] ADD  CONSTRAINT [DF_Accountant_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Accountant] ADD  CONSTRAINT [DF_Accountant_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[BirthCityStaff] ADD  CONSTRAINT [DF_BirthCityStaff_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[BirthCityStaff] ADD  CONSTRAINT [DF_BirthCityStaff_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[BirthCountryStaff] ADD  CONSTRAINT [DF_BirthCountryStaff_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[BirthCountryStaff] ADD  CONSTRAINT [DF_BirthCountryStaff_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Buyer] ADD  CONSTRAINT [DF_Buyer_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Buyer] ADD  CONSTRAINT [DF_Buyer_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Buyer] ADD  CONSTRAINT [DF_Buyer_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Car] ADD  CONSTRAINT [DF_Car_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Car] ADD  CONSTRAINT [DF_Car_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Car] ADD  CONSTRAINT [DF_Car_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[City] ADD  CONSTRAINT [DF_City_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[City] ADD  CONSTRAINT [DF_City_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[City] ADD  CONSTRAINT [DF_City_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Club] ADD  CONSTRAINT [DF_Club_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Club] ADD  CONSTRAINT [DF_Club_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Club] ADD  CONSTRAINT [DF_Club_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[ClubPhoto] ADD  CONSTRAINT [DF_ClubPhoto_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[ClubPhoto] ADD  CONSTRAINT [DF_ClubPhoto_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[ClubPhoto] ADD  CONSTRAINT [DF_ClubPhoto_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[CommentPhoto] ADD  CONSTRAINT [DF_CommentPhoto_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[CommentPhoto] ADD  CONSTRAINT [DF_CommentPhoto_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[CommentPhoto] ADD  CONSTRAINT [DF_CommentPhoto_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Comments] ADD  CONSTRAINT [DF_Comments_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Comments] ADD  CONSTRAINT [DF_Comments_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Comments] ADD  CONSTRAINT [DF_Comments_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[CompanyCity] ADD  CONSTRAINT [DF_CompanyCity_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[CompanyCity] ADD  CONSTRAINT [DF_CompanyCity_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[CompanyCity] ADD  CONSTRAINT [DF_CompanyCity_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[CompanyCountry] ADD  CONSTRAINT [DF_CompanyCountry_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[CompanyCountry] ADD  CONSTRAINT [DF_CompanyCountry_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[CompanyCountry] ADD  CONSTRAINT [DF_CompanyCountry_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Degrees] ADD  CONSTRAINT [DF_Degrees_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Degrees] ADD  CONSTRAINT [DF_Degrees_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Degrees] ADD  CONSTRAINT [DF_Degrees_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Doctor] ADD  CONSTRAINT [DF_Doctor_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Doctor] ADD  CONSTRAINT [DF_Doctor_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Doctor] ADD  CONSTRAINT [DF_Doctor_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Driver] ADD  CONSTRAINT [DF_Driver_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Driver] ADD  CONSTRAINT [DF_Driver_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Driver] ADD  CONSTRAINT [DF_Driver_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Exercise] ADD  CONSTRAINT [DF_Exercise_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Exercise] ADD  CONSTRAINT [DF_Exercise_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Exercise] ADD  CONSTRAINT [DF_Exercise_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Exercises] ADD  CONSTRAINT [DF_Exercises_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Exercises] ADD  CONSTRAINT [DF_Exercises_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Exercises] ADD  CONSTRAINT [DF_Exercises_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Experts] ADD  CONSTRAINT [DF_Experts_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Experts] ADD  CONSTRAINT [DF_Experts_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Experts] ADD  CONSTRAINT [DF_Experts_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Facilities] ADD  CONSTRAINT [DF_Facilities_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Facilities] ADD  CONSTRAINT [DF_Facilities_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Facilities] ADD  CONSTRAINT [DF_Facilities_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Food] ADD  CONSTRAINT [DF_Food_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Food] ADD  CONSTRAINT [DF_Food_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Food] ADD  CONSTRAINT [DF_Food_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[GenuineSeller] ADD  CONSTRAINT [DF_GenuineSeller_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[GenuineSeller] ADD  CONSTRAINT [DF_GenuineSeller_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[GenuineSeller] ADD  CONSTRAINT [DF_GenuineSeller_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[GuardOrStorekeeper] ADD  CONSTRAINT [DF_GuardOrStorekeeper_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[GuardOrStorekeeper] ADD  CONSTRAINT [DF_GuardOrStorekeeper_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[GuardOrStorekeeper] ADD  CONSTRAINT [DF_GuardOrStorekeeper_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[HairStylist] ADD  CONSTRAINT [DF_HairStylist_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[HairStylist] ADD  CONSTRAINT [DF_HairStylist_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[HairStylist] ADD  CONSTRAINT [DF_HairStylist_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[HealthCondition] ADD  CONSTRAINT [DF_HealthCondition_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[HealthCondition] ADD  CONSTRAINT [DF_HealthCondition_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[HealthCondition] ADD  CONSTRAINT [DF_HealthCondition_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[HealthConditionStaff] ADD  CONSTRAINT [DF_HealthConditionStaff_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[HealthConditionStaff] ADD  CONSTRAINT [DF_HealthConditionStaff_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[HealthConditionStaff] ADD  CONSTRAINT [DF_HealthConditionStaff_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[HorseCity] ADD  CONSTRAINT [DF_HorseCity_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[HorseCity] ADD  CONSTRAINT [DF_LievCity_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[HorseCity] ADD  CONSTRAINT [DF_HorseCity_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[HorseCountry] ADD  CONSTRAINT [DF_LiveCountry_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[HorseCountry] ADD  CONSTRAINT [DF_HorseCountry_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[HorseCountry] ADD  CONSTRAINT [DF_HorseCountry_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[HorseInfo] ADD  CONSTRAINT [DF_HorseInfo_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[HorseInfo] ADD  CONSTRAINT [DF_HorseInfo_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[HorseInfo] ADD  CONSTRAINT [DF_HorseInfo_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[HorseOwner] ADD  CONSTRAINT [DF_HorseOwner_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[HorseOwner] ADD  CONSTRAINT [DF_HorseOwner_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[HorseOwner] ADD  CONSTRAINT [DF_HorseOwner_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[HorsePart] ADD  CONSTRAINT [DF_HorsePart_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[HorsePart] ADD  CONSTRAINT [DF_HorsePart_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[HorsePart] ADD  CONSTRAINT [DF_HorsePart_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[HorsePlace] ADD  CONSTRAINT [DF_HorsePlace_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[HorsePlace] ADD  CONSTRAINT [DF_LivePlace_UpdateDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[HorsePlace] ADD  CONSTRAINT [DF_HorsePlace_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[HorsePrice] ADD  CONSTRAINT [DF_HorsePrice_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[HorsePrice] ADD  CONSTRAINT [DF_HorsePrice_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[HorsePrice] ADD  CONSTRAINT [DF_HorsePrice_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[HorseProvince] ADD  CONSTRAINT [DF_HorseProvince_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[HorseProvince] ADD  CONSTRAINT [DF_HorseProvince_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[HorseProvince] ADD  CONSTRAINT [DF_HorseProvince_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[HorseVillage] ADD  CONSTRAINT [DF_HorseVillage_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[HorseVillage] ADD  CONSTRAINT [DF_HorseVillage_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[HorseVillage] ADD  CONSTRAINT [DF_HorseVillage_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Insurance] ADD  CONSTRAINT [DF_Insurance_Insertdate]  DEFAULT (getdate()) FOR [Insertdate]
GO
ALTER TABLE [dbo].[Insurance] ADD  CONSTRAINT [DF_Insurance_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Insurance] ADD  CONSTRAINT [DF_Insurance_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[LegalSeller] ADD  CONSTRAINT [DF_LegalSeller_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[LegalSeller] ADD  CONSTRAINT [DF_LegalSeller_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[LegalSeller] ADD  CONSTRAINT [DF_LegalSeller_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Licence] ADD  CONSTRAINT [DF_Licence_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Licence] ADD  CONSTRAINT [DF_Licence_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Licence] ADD  CONSTRAINT [DF_Licence_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[LiveCityStaff] ADD  CONSTRAINT [DF_LiveCityStaff_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[LiveCityStaff] ADD  CONSTRAINT [DF_LiveCityStaff_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[LiveCountryStaff] ADD  CONSTRAINT [DF_LiveCountryStaff_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[LiveCountryStaff] ADD  CONSTRAINT [DF_LiveCountryStaff_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[LivePlaceStaff] ADD  CONSTRAINT [DF_LivePlaceStaff_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[LivePlaceStaff] ADD  CONSTRAINT [DF_LivePlaceStaff_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[LivePlaceStaff] ADD  CONSTRAINT [DF_LivePlaceStaff_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Manager] ADD  CONSTRAINT [DF_Manager_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Manager] ADD  CONSTRAINT [DF_Manager_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Manager] ADD  CONSTRAINT [DF_Manager_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Nutrition] ADD  CONSTRAINT [DF_Nutrition_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Nutrition] ADD  CONSTRAINT [DF_Nutrition_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Nutrition] ADD  CONSTRAINT [DF_Nutrition_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Owner] ADD  CONSTRAINT [DF_Owner_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Owner] ADD  CONSTRAINT [DF_Owner_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Owner] ADD  CONSTRAINT [DF_Owner_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Part] ADD  CONSTRAINT [DF_Part_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Part] ADD  CONSTRAINT [DF_Part_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Part] ADD  CONSTRAINT [DF_Part_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[PersonCity] ADD  CONSTRAINT [DF_PersonCity_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[PersonCity] ADD  CONSTRAINT [DF_PersonCity_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[PersonCity] ADD  CONSTRAINT [DF_PersonCity_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[PersonCountry] ADD  CONSTRAINT [DF_PersonCountry_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[PersonCountry] ADD  CONSTRAINT [DF_PersonCountry_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[PersonCountry] ADD  CONSTRAINT [DF_PersonCountry_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Photo] ADD  CONSTRAINT [DF_Photo_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Photo] ADD  CONSTRAINT [DF_Photo_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Photo] ADD  CONSTRAINT [DF_Photo_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Product] ADD  CONSTRAINT [DF_Product_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Product] ADD  CONSTRAINT [DF_Product_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Product] ADD  CONSTRAINT [DF_Product_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Province] ADD  CONSTRAINT [DF_Province_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Province] ADD  CONSTRAINT [DF_Province_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Province] ADD  CONSTRAINT [DF_Province_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Race] ADD  CONSTRAINT [DF_Race_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Race] ADD  CONSTRAINT [DF_Race_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Race] ADD  CONSTRAINT [DF_Race_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[RaceHistories] ADD  CONSTRAINT [DF_RaceHistories_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[RaceHistories] ADD  CONSTRAINT [DF_RaceHistories_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[RaceHistories] ADD  CONSTRAINT [DF_RaceHistories_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[RoleAccess] ADD  CONSTRAINT [DF_RoleAccess_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[RoleAccess] ADD  CONSTRAINT [DF_RoleAccess_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[RoleAccess] ADD  CONSTRAINT [DF_RoleAccess_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Roles] ADD  CONSTRAINT [DF_Roles_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Roles] ADD  CONSTRAINT [DF_Roles_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Roles] ADD  CONSTRAINT [DF_Roles_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[ShopCity] ADD  CONSTRAINT [DF_ShopCity_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[ShopCity] ADD  CONSTRAINT [DF_ShopCity_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[ShopCity] ADD  CONSTRAINT [DF_ShopCity_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[ShopCountry] ADD  CONSTRAINT [DF_ShopCountry_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[ShopCountry] ADD  CONSTRAINT [DF_ShopCountry_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[ShopCountry] ADD  CONSTRAINT [DF_ShopCountry_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[ShopInfo] ADD  CONSTRAINT [DF_ShopInfo_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[ShopInfo] ADD  CONSTRAINT [DF_ShopInfo_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[ShopInfo] ADD  CONSTRAINT [DF_ShopInfo_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Signers] ADD  CONSTRAINT [DF_Signers_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Signers] ADD  CONSTRAINT [DF_Signers_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Spaces] ADD  CONSTRAINT [DF_Spaces_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Spaces] ADD  CONSTRAINT [DF_Spaces_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Spaces] ADD  CONSTRAINT [DF_Spaces_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Trainer] ADD  CONSTRAINT [DF_Trainer_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Trainer] ADD  CONSTRAINT [DF_Trainer_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Trainer] ADD  CONSTRAINT [DF_Trainer_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[TypesOfClubHorses] ADD  CONSTRAINT [DF_TypesOfClubHorses_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[TypesOfClubHorses] ADD  CONSTRAINT [DF_TypesOfClubHorses_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[TypesOfClubHorses] ADD  CONSTRAINT [DF_TypesOfClubHorses_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Users] ADD  CONSTRAINT [DF_Users_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Users] ADD  CONSTRAINT [DF_Users_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Users] ADD  CONSTRAINT [DF_Users_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Village] ADD  CONSTRAINT [DF_Village_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Village] ADD  CONSTRAINT [DF_Village_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Village] ADD  CONSTRAINT [DF_Village_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[Worker] ADD  CONSTRAINT [DF_Worker_InsertDate]  DEFAULT (getdate()) FOR [InsertDate]
GO
ALTER TABLE [dbo].[Worker] ADD  CONSTRAINT [DF_Worker_UpdateDate]  DEFAULT (getdate()) FOR [UpdateDate]
GO
ALTER TABLE [dbo].[Worker] ADD  CONSTRAINT [DF_Worker_Status]  DEFAULT (N'فعال') FOR [Status]
GO
ALTER TABLE [dbo].[BirthCityStaff]  WITH CHECK ADD  CONSTRAINT [FK_BirthCityDoctor_BirthCountryDoctor] FOREIGN KEY([BirthCountryStaffId])
REFERENCES [dbo].[BirthCountryStaff] ([Id])
GO
ALTER TABLE [dbo].[BirthCityStaff] CHECK CONSTRAINT [FK_BirthCityDoctor_BirthCountryDoctor]
GO
ALTER TABLE [dbo].[BirthPlaceStaff]  WITH CHECK ADD  CONSTRAINT [FK_BirthPlaceDoctor_BirthCityDoctor] FOREIGN KEY([BirthCityStaffId])
REFERENCES [dbo].[BirthCityStaff] ([Id])
GO
ALTER TABLE [dbo].[BirthPlaceStaff] CHECK CONSTRAINT [FK_BirthPlaceDoctor_BirthCityDoctor]
GO
ALTER TABLE [dbo].[Car]  WITH CHECK ADD  CONSTRAINT [FK_Car_Driver] FOREIGN KEY([DriverId])
REFERENCES [dbo].[Driver] ([Id])
GO
ALTER TABLE [dbo].[Car] CHECK CONSTRAINT [FK_Car_Driver]
GO
ALTER TABLE [dbo].[City]  WITH CHECK ADD  CONSTRAINT [FK_City_Province] FOREIGN KEY([ProvinceId])
REFERENCES [dbo].[Province] ([Id])
GO
ALTER TABLE [dbo].[City] CHECK CONSTRAINT [FK_City_Province]
GO
ALTER TABLE [dbo].[Club]  WITH CHECK ADD  CONSTRAINT [FK_Club_Village] FOREIGN KEY([VillageId])
REFERENCES [dbo].[Village] ([Id])
GO
ALTER TABLE [dbo].[Club] CHECK CONSTRAINT [FK_Club_Village]
GO
ALTER TABLE [dbo].[ClubFacilities]  WITH CHECK ADD  CONSTRAINT [FK_ClubFacilities_Club] FOREIGN KEY([ClubId])
REFERENCES [dbo].[Club] ([Id])
GO
ALTER TABLE [dbo].[ClubFacilities] CHECK CONSTRAINT [FK_ClubFacilities_Club]
GO
ALTER TABLE [dbo].[ClubFacilities]  WITH CHECK ADD  CONSTRAINT [FK_ClubFacilities_Facilities] FOREIGN KEY([FacilitiesId])
REFERENCES [dbo].[Facilities] ([Id])
GO
ALTER TABLE [dbo].[ClubFacilities] CHECK CONSTRAINT [FK_ClubFacilities_Facilities]
GO
ALTER TABLE [dbo].[ClubOwner]  WITH CHECK ADD  CONSTRAINT [FK_ClubOwner_Club] FOREIGN KEY([ClubId])
REFERENCES [dbo].[Club] ([Id])
GO
ALTER TABLE [dbo].[ClubOwner] CHECK CONSTRAINT [FK_ClubOwner_Club]
GO
ALTER TABLE [dbo].[ClubOwner]  WITH CHECK ADD  CONSTRAINT [FK_ClubOwner_Owner] FOREIGN KEY([OwnerId])
REFERENCES [dbo].[Owner] ([Id])
GO
ALTER TABLE [dbo].[ClubOwner] CHECK CONSTRAINT [FK_ClubOwner_Owner]
GO
ALTER TABLE [dbo].[ClubPhoto]  WITH CHECK ADD  CONSTRAINT [FK_ClubPhoto_Club] FOREIGN KEY([ClubId])
REFERENCES [dbo].[Club] ([Id])
GO
ALTER TABLE [dbo].[ClubPhoto] CHECK CONSTRAINT [FK_ClubPhoto_Club]
GO
ALTER TABLE [dbo].[ClubSpaces]  WITH CHECK ADD  CONSTRAINT [FK_ClubSpaces_Club] FOREIGN KEY([ClubId])
REFERENCES [dbo].[Club] ([Id])
GO
ALTER TABLE [dbo].[ClubSpaces] CHECK CONSTRAINT [FK_ClubSpaces_Club]
GO
ALTER TABLE [dbo].[ClubSpaces]  WITH CHECK ADD  CONSTRAINT [FK_ClubSpaces_Spaces] FOREIGN KEY([SpacesId])
REFERENCES [dbo].[Spaces] ([Id])
GO
ALTER TABLE [dbo].[ClubSpaces] CHECK CONSTRAINT [FK_ClubSpaces_Spaces]
GO
ALTER TABLE [dbo].[ClubStaff]  WITH CHECK ADD  CONSTRAINT [FK_ClubStaff_Club] FOREIGN KEY([ClubId])
REFERENCES [dbo].[Club] ([Id])
GO
ALTER TABLE [dbo].[ClubStaff] CHECK CONSTRAINT [FK_ClubStaff_Club]
GO
ALTER TABLE [dbo].[ClubStaff]  WITH CHECK ADD  CONSTRAINT [FK_ClubStaff_Staff] FOREIGN KEY([StaffId])
REFERENCES [dbo].[Staff] ([Id])
GO
ALTER TABLE [dbo].[ClubStaff] CHECK CONSTRAINT [FK_ClubStaff_Staff]
GO
ALTER TABLE [dbo].[CommentPhoto]  WITH CHECK ADD  CONSTRAINT [FK_CommentPhoto_Comments] FOREIGN KEY([CommentsId])
REFERENCES [dbo].[Comments] ([Id])
GO
ALTER TABLE [dbo].[CommentPhoto] CHECK CONSTRAINT [FK_CommentPhoto_Comments]
GO
ALTER TABLE [dbo].[CommentRecipient]  WITH CHECK ADD  CONSTRAINT [FK_CommentRecipient_Club] FOREIGN KEY([ClubId])
REFERENCES [dbo].[Club] ([Id])
GO
ALTER TABLE [dbo].[CommentRecipient] CHECK CONSTRAINT [FK_CommentRecipient_Club]
GO
ALTER TABLE [dbo].[CommentRecipient]  WITH CHECK ADD  CONSTRAINT [FK_CommentRecipient_HorseInfo] FOREIGN KEY([HorseInfoId])
REFERENCES [dbo].[HorseInfo] ([Id])
GO
ALTER TABLE [dbo].[CommentRecipient] CHECK CONSTRAINT [FK_CommentRecipient_HorseInfo]
GO
ALTER TABLE [dbo].[CommentRecipient]  WITH CHECK ADD  CONSTRAINT [FK_CommentRecipient_Product] FOREIGN KEY([ProductId])
REFERENCES [dbo].[Product] ([Id])
GO
ALTER TABLE [dbo].[CommentRecipient] CHECK CONSTRAINT [FK_CommentRecipient_Product]
GO
ALTER TABLE [dbo].[CommentRecipient]  WITH CHECK ADD  CONSTRAINT [FK_CommentRecipient_ShopInfo] FOREIGN KEY([ShopInfoId])
REFERENCES [dbo].[ShopInfo] ([Id])
GO
ALTER TABLE [dbo].[CommentRecipient] CHECK CONSTRAINT [FK_CommentRecipient_ShopInfo]
GO
ALTER TABLE [dbo].[CommentRecipient]  WITH CHECK ADD  CONSTRAINT [FK_CommentRecipient_Staff] FOREIGN KEY([StaffId])
REFERENCES [dbo].[Staff] ([Id])
GO
ALTER TABLE [dbo].[CommentRecipient] CHECK CONSTRAINT [FK_CommentRecipient_Staff]
GO
ALTER TABLE [dbo].[Comments]  WITH CHECK ADD  CONSTRAINT [FK_Comments_CommentRecipient] FOREIGN KEY([CommentRecipientId])
REFERENCES [dbo].[CommentRecipient] ([Id])
GO
ALTER TABLE [dbo].[Comments] CHECK CONSTRAINT [FK_Comments_CommentRecipient]
GO
ALTER TABLE [dbo].[Comments]  WITH CHECK ADD  CONSTRAINT [FK_Comments_ToComment] FOREIGN KEY([ToCommentId])
REFERENCES [dbo].[ToComment] ([Id])
GO
ALTER TABLE [dbo].[Comments] CHECK CONSTRAINT [FK_Comments_ToComment]
GO
ALTER TABLE [dbo].[CompanyCity]  WITH CHECK ADD  CONSTRAINT [FK_CompanyCity_CompanyCountry] FOREIGN KEY([CompanyCountryId])
REFERENCES [dbo].[CompanyCountry] ([Id])
GO
ALTER TABLE [dbo].[CompanyCity] CHECK CONSTRAINT [FK_CompanyCity_CompanyCountry]
GO
ALTER TABLE [dbo].[Degrees]  WITH CHECK ADD  CONSTRAINT [FK_Degrees_Staff] FOREIGN KEY([StaffId])
REFERENCES [dbo].[Staff] ([Id])
GO
ALTER TABLE [dbo].[Degrees] CHECK CONSTRAINT [FK_Degrees_Staff]
GO
ALTER TABLE [dbo].[Exercise]  WITH CHECK ADD  CONSTRAINT [FK_Exercise_Exercises] FOREIGN KEY([ExercisesId])
REFERENCES [dbo].[Exercises] ([Id])
GO
ALTER TABLE [dbo].[Exercise] CHECK CONSTRAINT [FK_Exercise_Exercises]
GO
ALTER TABLE [dbo].[Food]  WITH CHECK ADD  CONSTRAINT [FK_Food_Nutrition] FOREIGN KEY([NutritionId])
REFERENCES [dbo].[Nutrition] ([Id])
GO
ALTER TABLE [dbo].[Food] CHECK CONSTRAINT [FK_Food_Nutrition]
GO
ALTER TABLE [dbo].[HealthConditionStaff]  WITH CHECK ADD  CONSTRAINT [FK_HealthConditionStaff_Staff] FOREIGN KEY([StaffId])
REFERENCES [dbo].[Staff] ([Id])
GO
ALTER TABLE [dbo].[HealthConditionStaff] CHECK CONSTRAINT [FK_HealthConditionStaff_Staff]
GO
ALTER TABLE [dbo].[HorseCity]  WITH CHECK ADD  CONSTRAINT [FK_HorseCity_HorseProvince] FOREIGN KEY([HorseProvinceId])
REFERENCES [dbo].[HorseProvince] ([Id])
GO
ALTER TABLE [dbo].[HorseCity] CHECK CONSTRAINT [FK_HorseCity_HorseProvince]
GO
ALTER TABLE [dbo].[HorseExercises]  WITH CHECK ADD  CONSTRAINT [FK_HorseExercises_Exercises] FOREIGN KEY([ExercisesId])
REFERENCES [dbo].[Exercises] ([Id])
GO
ALTER TABLE [dbo].[HorseExercises] CHECK CONSTRAINT [FK_HorseExercises_Exercises]
GO
ALTER TABLE [dbo].[HorseExercises]  WITH CHECK ADD  CONSTRAINT [FK_HorseExercises_HorseInfo] FOREIGN KEY([HorseInfoId])
REFERENCES [dbo].[HorseInfo] ([Id])
GO
ALTER TABLE [dbo].[HorseExercises] CHECK CONSTRAINT [FK_HorseExercises_HorseInfo]
GO
ALTER TABLE [dbo].[HorseInfo]  WITH CHECK ADD  CONSTRAINT [FK_HorseInfo_HorseOwner] FOREIGN KEY([OwnerId])
REFERENCES [dbo].[HorseOwner] ([Id])
GO
ALTER TABLE [dbo].[HorseInfo] CHECK CONSTRAINT [FK_HorseInfo_HorseOwner]
GO
ALTER TABLE [dbo].[HorseInfo]  WITH CHECK ADD  CONSTRAINT [FK_HorseInfo_HorsePlace] FOREIGN KEY([HorsePlaceId])
REFERENCES [dbo].[HorsePlace] ([Id])
GO
ALTER TABLE [dbo].[HorseInfo] CHECK CONSTRAINT [FK_HorseInfo_HorsePlace]
GO
ALTER TABLE [dbo].[HorseNutrition]  WITH CHECK ADD  CONSTRAINT [FK_HorseNutrition_HorseInfo] FOREIGN KEY([HorseInfoId])
REFERENCES [dbo].[HorseInfo] ([Id])
GO
ALTER TABLE [dbo].[HorseNutrition] CHECK CONSTRAINT [FK_HorseNutrition_HorseInfo]
GO
ALTER TABLE [dbo].[HorseNutrition]  WITH CHECK ADD  CONSTRAINT [FK_HorseNutrition_Nutrition] FOREIGN KEY([NutritionId])
REFERENCES [dbo].[Nutrition] ([Id])
GO
ALTER TABLE [dbo].[HorseNutrition] CHECK CONSTRAINT [FK_HorseNutrition_Nutrition]
GO
ALTER TABLE [dbo].[HorseOwner]  WITH CHECK ADD  CONSTRAINT [FK_HorseSellerJoin_Club] FOREIGN KEY([ClubId])
REFERENCES [dbo].[Club] ([Id])
GO
ALTER TABLE [dbo].[HorseOwner] CHECK CONSTRAINT [FK_HorseSellerJoin_Club]
GO
ALTER TABLE [dbo].[HorseOwner]  WITH CHECK ADD  CONSTRAINT [FK_HorseSellerJoin_LivePlaceStaff] FOREIGN KEY([LivePlaceStaffId])
REFERENCES [dbo].[LivePlaceStaff] ([Id])
GO
ALTER TABLE [dbo].[HorseOwner] CHECK CONSTRAINT [FK_HorseSellerJoin_LivePlaceStaff]
GO
ALTER TABLE [dbo].[HorsePart]  WITH CHECK ADD  CONSTRAINT [FK_HorsePart_HorseCity] FOREIGN KEY([HorseCityId])
REFERENCES [dbo].[HorseCity] ([Id])
GO
ALTER TABLE [dbo].[HorsePart] CHECK CONSTRAINT [FK_HorsePart_HorseCity]
GO
ALTER TABLE [dbo].[HorsePlace]  WITH CHECK ADD  CONSTRAINT [FK_HorsePlace_HorseVillage] FOREIGN KEY([HorseVillageId])
REFERENCES [dbo].[HorseVillage] ([Id])
GO
ALTER TABLE [dbo].[HorsePlace] CHECK CONSTRAINT [FK_HorsePlace_HorseVillage]
GO
ALTER TABLE [dbo].[HorsePrice]  WITH CHECK ADD  CONSTRAINT [FK_HourseDeals_HorseInfo] FOREIGN KEY([HorseInfoId])
REFERENCES [dbo].[HorseInfo] ([Id])
GO
ALTER TABLE [dbo].[HorsePrice] CHECK CONSTRAINT [FK_HourseDeals_HorseInfo]
GO
ALTER TABLE [dbo].[HorseProvince]  WITH CHECK ADD  CONSTRAINT [FK_HorseProvince_HorseCountry] FOREIGN KEY([HorseCountryId])
REFERENCES [dbo].[HorseCountry] ([Id])
GO
ALTER TABLE [dbo].[HorseProvince] CHECK CONSTRAINT [FK_HorseProvince_HorseCountry]
GO
ALTER TABLE [dbo].[HorseTrainer]  WITH CHECK ADD  CONSTRAINT [FK_HorseTrainer_Exercises] FOREIGN KEY([ExercisesId])
REFERENCES [dbo].[Exercises] ([Id])
GO
ALTER TABLE [dbo].[HorseTrainer] CHECK CONSTRAINT [FK_HorseTrainer_Exercises]
GO
ALTER TABLE [dbo].[HorseTrainer]  WITH CHECK ADD  CONSTRAINT [FK_HorseTrainer_Trainer] FOREIGN KEY([TrainerId])
REFERENCES [dbo].[Trainer] ([Id])
GO
ALTER TABLE [dbo].[HorseTrainer] CHECK CONSTRAINT [FK_HorseTrainer_Trainer]
GO
ALTER TABLE [dbo].[HorseVillage]  WITH CHECK ADD  CONSTRAINT [FK_HorseVillage_HorsePart] FOREIGN KEY([HorsePartId])
REFERENCES [dbo].[HorsePart] ([Id])
GO
ALTER TABLE [dbo].[HorseVillage] CHECK CONSTRAINT [FK_HorseVillage_HorsePart]
GO
ALTER TABLE [dbo].[Insurance]  WITH CHECK ADD  CONSTRAINT [FK_Insurance_Staff] FOREIGN KEY([StaffId])
REFERENCES [dbo].[Staff] ([Id])
GO
ALTER TABLE [dbo].[Insurance] CHECK CONSTRAINT [FK_Insurance_Staff]
GO
ALTER TABLE [dbo].[LegalSeller]  WITH CHECK ADD  CONSTRAINT [FK_LegalSeller_CompanyCity] FOREIGN KEY([CompanyCityId])
REFERENCES [dbo].[CompanyCity] ([Id])
GO
ALTER TABLE [dbo].[LegalSeller] CHECK CONSTRAINT [FK_LegalSeller_CompanyCity]
GO
ALTER TABLE [dbo].[Licence]  WITH CHECK ADD  CONSTRAINT [FK_Certificate_Driver] FOREIGN KEY([DriverId])
REFERENCES [dbo].[Driver] ([Id])
GO
ALTER TABLE [dbo].[Licence] CHECK CONSTRAINT [FK_Certificate_Driver]
GO
ALTER TABLE [dbo].[LiveCityStaff]  WITH CHECK ADD  CONSTRAINT [FK_LiveCityStaff_LiveCountryStaff] FOREIGN KEY([LiveCountryStaffId])
REFERENCES [dbo].[LiveCountryStaff] ([Id])
GO
ALTER TABLE [dbo].[LiveCityStaff] CHECK CONSTRAINT [FK_LiveCityStaff_LiveCountryStaff]
GO
ALTER TABLE [dbo].[LivePlaceStaff]  WITH CHECK ADD  CONSTRAINT [FK_LivePlaceStaff_LiveCityStaff] FOREIGN KEY([LiveCityStaffId])
REFERENCES [dbo].[LiveCityStaff] ([Id])
GO
ALTER TABLE [dbo].[LivePlaceStaff] CHECK CONSTRAINT [FK_LivePlaceStaff_LiveCityStaff]
GO
ALTER TABLE [dbo].[Part]  WITH CHECK ADD  CONSTRAINT [FK_Part_City] FOREIGN KEY([CityId])
REFERENCES [dbo].[City] ([Id])
GO
ALTER TABLE [dbo].[Part] CHECK CONSTRAINT [FK_Part_City]
GO
ALTER TABLE [dbo].[Person]  WITH CHECK ADD  CONSTRAINT [FK_Person_Buyer] FOREIGN KEY([BuyerId])
REFERENCES [dbo].[Buyer] ([Id])
GO
ALTER TABLE [dbo].[Person] CHECK CONSTRAINT [FK_Person_Buyer]
GO
ALTER TABLE [dbo].[Person]  WITH CHECK ADD  CONSTRAINT [FK_Person_PersonCity] FOREIGN KEY([PersonCityId])
REFERENCES [dbo].[PersonCity] ([Id])
GO
ALTER TABLE [dbo].[Person] CHECK CONSTRAINT [FK_Person_PersonCity]
GO
ALTER TABLE [dbo].[Person]  WITH CHECK ADD  CONSTRAINT [FK_Person_Sellers] FOREIGN KEY([BuyerId])
REFERENCES [dbo].[Sellers] ([Id])
GO
ALTER TABLE [dbo].[Person] CHECK CONSTRAINT [FK_Person_Sellers]
GO
ALTER TABLE [dbo].[PersonCity]  WITH CHECK ADD  CONSTRAINT [FK_PersonCity_PersonCountry] FOREIGN KEY([PersonCountryId])
REFERENCES [dbo].[PersonCountry] ([Id])
GO
ALTER TABLE [dbo].[PersonCity] CHECK CONSTRAINT [FK_PersonCity_PersonCountry]
GO
ALTER TABLE [dbo].[Photo]  WITH CHECK ADD  CONSTRAINT [FK_Photo_HorseInfo] FOREIGN KEY([HorseInfoId])
REFERENCES [dbo].[HorseInfo] ([Id])
GO
ALTER TABLE [dbo].[Photo] CHECK CONSTRAINT [FK_Photo_HorseInfo]
GO
ALTER TABLE [dbo].[Prescription]  WITH CHECK ADD  CONSTRAINT [FK_Nutritionist_Experts] FOREIGN KEY([ExpertsId])
REFERENCES [dbo].[Experts] ([Id])
GO
ALTER TABLE [dbo].[Prescription] CHECK CONSTRAINT [FK_Nutritionist_Experts]
GO
ALTER TABLE [dbo].[Prescription]  WITH CHECK ADD  CONSTRAINT [FK_Nutritionist_Nutrition] FOREIGN KEY([NutritionId])
REFERENCES [dbo].[Nutrition] ([Id])
GO
ALTER TABLE [dbo].[Prescription] CHECK CONSTRAINT [FK_Nutritionist_Nutrition]
GO
ALTER TABLE [dbo].[Race]  WITH CHECK ADD  CONSTRAINT [FK_Race_HorseInfo] FOREIGN KEY([HorseInfoId])
REFERENCES [dbo].[HorseInfo] ([Id])
GO
ALTER TABLE [dbo].[Race] CHECK CONSTRAINT [FK_Race_HorseInfo]
GO
ALTER TABLE [dbo].[RoleAccess]  WITH CHECK ADD  CONSTRAINT [FK_RoleAccess_Roles] FOREIGN KEY([RoleId])
REFERENCES [dbo].[Roles] ([Id])
GO
ALTER TABLE [dbo].[RoleAccess] CHECK CONSTRAINT [FK_RoleAccess_Roles]
GO
ALTER TABLE [dbo].[Sellers]  WITH CHECK ADD  CONSTRAINT [FK_Sellers_GenuineSeller] FOREIGN KEY([GenuineSellerId])
REFERENCES [dbo].[GenuineSeller] ([Id])
GO
ALTER TABLE [dbo].[Sellers] CHECK CONSTRAINT [FK_Sellers_GenuineSeller]
GO
ALTER TABLE [dbo].[Sellers]  WITH CHECK ADD  CONSTRAINT [FK_Sellers_LegalSeller] FOREIGN KEY([LegalSellerId])
REFERENCES [dbo].[LegalSeller] ([Id])
GO
ALTER TABLE [dbo].[Sellers] CHECK CONSTRAINT [FK_Sellers_LegalSeller]
GO
ALTER TABLE [dbo].[ShopCity]  WITH CHECK ADD  CONSTRAINT [FK_ShopCity_ShopCountry] FOREIGN KEY([ShopCountryId])
REFERENCES [dbo].[ShopCountry] ([Id])
GO
ALTER TABLE [dbo].[ShopCity] CHECK CONSTRAINT [FK_ShopCity_ShopCountry]
GO
ALTER TABLE [dbo].[ShopInfo]  WITH CHECK ADD  CONSTRAINT [FK_ShopInfo_Sellers] FOREIGN KEY([SellersId])
REFERENCES [dbo].[Sellers] ([Id])
GO
ALTER TABLE [dbo].[ShopInfo] CHECK CONSTRAINT [FK_ShopInfo_Sellers]
GO
ALTER TABLE [dbo].[ShopInfo]  WITH CHECK ADD  CONSTRAINT [FK_ShopInfo_ShopCity] FOREIGN KEY([ShopCityId])
REFERENCES [dbo].[ShopCity] ([Id])
GO
ALTER TABLE [dbo].[ShopInfo] CHECK CONSTRAINT [FK_ShopInfo_ShopCity]
GO
ALTER TABLE [dbo].[ShopProduct]  WITH CHECK ADD  CONSTRAINT [FK_ShopProduct_Product] FOREIGN KEY([ProductId])
REFERENCES [dbo].[Product] ([Id])
GO
ALTER TABLE [dbo].[ShopProduct] CHECK CONSTRAINT [FK_ShopProduct_Product]
GO
ALTER TABLE [dbo].[ShopProduct]  WITH CHECK ADD  CONSTRAINT [FK_ShopProduct_ShopInfo] FOREIGN KEY([ShopInfoId])
REFERENCES [dbo].[ShopInfo] ([Id])
GO
ALTER TABLE [dbo].[ShopProduct] CHECK CONSTRAINT [FK_ShopProduct_ShopInfo]
GO
ALTER TABLE [dbo].[Signers]  WITH CHECK ADD  CONSTRAINT [FK_Signers_LegalSeller] FOREIGN KEY([LegalSellerId])
REFERENCES [dbo].[LegalSeller] ([Id])
GO
ALTER TABLE [dbo].[Signers] CHECK CONSTRAINT [FK_Signers_LegalSeller]
GO
ALTER TABLE [dbo].[Staff]  WITH CHECK ADD  CONSTRAINT [FK_Staff_Accountant] FOREIGN KEY([AccountantId])
REFERENCES [dbo].[Accountant] ([Id])
GO
ALTER TABLE [dbo].[Staff] CHECK CONSTRAINT [FK_Staff_Accountant]
GO
ALTER TABLE [dbo].[Staff]  WITH CHECK ADD  CONSTRAINT [FK_Staff_BirthPlaceStaff] FOREIGN KEY([BirthPlaceStaffId])
REFERENCES [dbo].[BirthPlaceStaff] ([Id])
GO
ALTER TABLE [dbo].[Staff] CHECK CONSTRAINT [FK_Staff_BirthPlaceStaff]
GO
ALTER TABLE [dbo].[Staff]  WITH CHECK ADD  CONSTRAINT [FK_Staff_Doctor] FOREIGN KEY([DoctorId])
REFERENCES [dbo].[Doctor] ([Id])
GO
ALTER TABLE [dbo].[Staff] CHECK CONSTRAINT [FK_Staff_Doctor]
GO
ALTER TABLE [dbo].[Staff]  WITH CHECK ADD  CONSTRAINT [FK_Staff_Driver] FOREIGN KEY([DriverId])
REFERENCES [dbo].[Driver] ([Id])
GO
ALTER TABLE [dbo].[Staff] CHECK CONSTRAINT [FK_Staff_Driver]
GO
ALTER TABLE [dbo].[Staff]  WITH CHECK ADD  CONSTRAINT [FK_Staff_Experts] FOREIGN KEY([ExpertsId])
REFERENCES [dbo].[Experts] ([Id])
GO
ALTER TABLE [dbo].[Staff] CHECK CONSTRAINT [FK_Staff_Experts]
GO
ALTER TABLE [dbo].[Staff]  WITH CHECK ADD  CONSTRAINT [FK_Staff_GuardOrStorekeeper] FOREIGN KEY([GuardOrStorekeeperId])
REFERENCES [dbo].[GuardOrStorekeeper] ([Id])
GO
ALTER TABLE [dbo].[Staff] CHECK CONSTRAINT [FK_Staff_GuardOrStorekeeper]
GO
ALTER TABLE [dbo].[Staff]  WITH CHECK ADD  CONSTRAINT [FK_Staff_HairStylist] FOREIGN KEY([HairStylistId])
REFERENCES [dbo].[HairStylist] ([Id])
GO
ALTER TABLE [dbo].[Staff] CHECK CONSTRAINT [FK_Staff_HairStylist]
GO
ALTER TABLE [dbo].[Staff]  WITH CHECK ADD  CONSTRAINT [FK_Staff_HorseTrainer] FOREIGN KEY([HorseTrainerId])
REFERENCES [dbo].[Trainer] ([Id])
GO
ALTER TABLE [dbo].[Staff] CHECK CONSTRAINT [FK_Staff_HorseTrainer]
GO
ALTER TABLE [dbo].[Staff]  WITH CHECK ADD  CONSTRAINT [FK_Staff_LivePlaceStaff] FOREIGN KEY([LivePlaceStaffId])
REFERENCES [dbo].[LivePlaceStaff] ([Id])
GO
ALTER TABLE [dbo].[Staff] CHECK CONSTRAINT [FK_Staff_LivePlaceStaff]
GO
ALTER TABLE [dbo].[Staff]  WITH CHECK ADD  CONSTRAINT [FK_Staff_Manager] FOREIGN KEY([ManagerId])
REFERENCES [dbo].[Manager] ([Id])
GO
ALTER TABLE [dbo].[Staff] CHECK CONSTRAINT [FK_Staff_Manager]
GO
ALTER TABLE [dbo].[Staff]  WITH CHECK ADD  CONSTRAINT [FK_Staff_Worker] FOREIGN KEY([WorkerId])
REFERENCES [dbo].[Worker] ([Id])
GO
ALTER TABLE [dbo].[Staff] CHECK CONSTRAINT [FK_Staff_Worker]
GO
ALTER TABLE [dbo].[ToComment]  WITH CHECK ADD  CONSTRAINT [FK_ToComment_Buyer] FOREIGN KEY([BuyerId])
REFERENCES [dbo].[Buyer] ([Id])
GO
ALTER TABLE [dbo].[ToComment] CHECK CONSTRAINT [FK_ToComment_Buyer]
GO
ALTER TABLE [dbo].[ToComment]  WITH CHECK ADD  CONSTRAINT [FK_ToComment_HorseOwner] FOREIGN KEY([HorseOwnerId])
REFERENCES [dbo].[HorseOwner] ([Id])
GO
ALTER TABLE [dbo].[ToComment] CHECK CONSTRAINT [FK_ToComment_HorseOwner]
GO
ALTER TABLE [dbo].[ToComment]  WITH CHECK ADD  CONSTRAINT [FK_ToComment_Owner] FOREIGN KEY([OwnerId])
REFERENCES [dbo].[Owner] ([Id])
GO
ALTER TABLE [dbo].[ToComment] CHECK CONSTRAINT [FK_ToComment_Owner]
GO
ALTER TABLE [dbo].[ToComment]  WITH CHECK ADD  CONSTRAINT [FK_ToComment_Sellers] FOREIGN KEY([SellersId])
REFERENCES [dbo].[Sellers] ([Id])
GO
ALTER TABLE [dbo].[ToComment] CHECK CONSTRAINT [FK_ToComment_Sellers]
GO
ALTER TABLE [dbo].[ToComment]  WITH CHECK ADD  CONSTRAINT [FK_ToComment_Staff] FOREIGN KEY([StaffId])
REFERENCES [dbo].[Staff] ([Id])
GO
ALTER TABLE [dbo].[ToComment] CHECK CONSTRAINT [FK_ToComment_Staff]
GO
ALTER TABLE [dbo].[Type]  WITH CHECK ADD  CONSTRAINT [FK_Type_Club] FOREIGN KEY([ClubId])
REFERENCES [dbo].[Club] ([Id])
GO
ALTER TABLE [dbo].[Type] CHECK CONSTRAINT [FK_Type_Club]
GO
ALTER TABLE [dbo].[Type]  WITH CHECK ADD  CONSTRAINT [FK_Type_TypesOfClubHorses] FOREIGN KEY([TypesOfClubHorsesId])
REFERENCES [dbo].[TypesOfClubHorses] ([Id])
GO
ALTER TABLE [dbo].[Type] CHECK CONSTRAINT [FK_Type_TypesOfClubHorses]
GO
ALTER TABLE [dbo].[UserRoles]  WITH CHECK ADD  CONSTRAINT [FK_UserRoles_Roles] FOREIGN KEY([RoleId])
REFERENCES [dbo].[Roles] ([Id])
GO
ALTER TABLE [dbo].[UserRoles] CHECK CONSTRAINT [FK_UserRoles_Roles]
GO
ALTER TABLE [dbo].[UserRoles]  WITH CHECK ADD  CONSTRAINT [FK_UserRoles_Users] FOREIGN KEY([UsersId])
REFERENCES [dbo].[Users] ([Id])
GO
ALTER TABLE [dbo].[UserRoles] CHECK CONSTRAINT [FK_UserRoles_Users]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [FK_Users_HorseOwner] FOREIGN KEY([HorseOwnerId])
REFERENCES [dbo].[HorseOwner] ([Id])
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [FK_Users_HorseOwner]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [FK_Users_Owner] FOREIGN KEY([OwnerId])
REFERENCES [dbo].[Owner] ([Id])
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [FK_Users_Owner]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [FK_Users_Person] FOREIGN KEY([PersonId])
REFERENCES [dbo].[Person] ([Id])
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [FK_Users_Person]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [FK_Users_Staff] FOREIGN KEY([StaffId])
REFERENCES [dbo].[Staff] ([Id])
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [FK_Users_Staff]
GO
ALTER TABLE [dbo].[Village]  WITH CHECK ADD  CONSTRAINT [FK_Village_Part] FOREIGN KEY([PartId])
REFERENCES [dbo].[Part] ([Id])
GO
ALTER TABLE [dbo].[Village] CHECK CONSTRAINT [FK_Village_Part]
GO
ALTER TABLE [dbo].[Accountant]  WITH CHECK ADD  CONSTRAINT [CK_Accountant] CHECK  (([Gender]='مرد' OR [Gender]='زن' AND [Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Accountant] CHECK CONSTRAINT [CK_Accountant]
GO
ALTER TABLE [dbo].[BirthCityStaff]  WITH CHECK ADD  CONSTRAINT [CK_BirthCityStaff] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[BirthCityStaff] CHECK CONSTRAINT [CK_BirthCityStaff]
GO
ALTER TABLE [dbo].[BirthCountryStaff]  WITH CHECK ADD  CONSTRAINT [CK_BirthCountryStaff] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[BirthCountryStaff] CHECK CONSTRAINT [CK_BirthCountryStaff]
GO
ALTER TABLE [dbo].[Buyer]  WITH CHECK ADD  CONSTRAINT [CK_Buyer] CHECK  (([Status]='فعال' OR [Status]='غیرفعال' AND [Gender]='مرد' OR [Gender]='زن'))
GO
ALTER TABLE [dbo].[Buyer] CHECK CONSTRAINT [CK_Buyer]
GO
ALTER TABLE [dbo].[Car]  WITH CHECK ADD  CONSTRAINT [CK_Car] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Car] CHECK CONSTRAINT [CK_Car]
GO
ALTER TABLE [dbo].[City]  WITH CHECK ADD  CONSTRAINT [CK_City] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[City] CHECK CONSTRAINT [CK_City]
GO
ALTER TABLE [dbo].[Club]  WITH CHECK ADD  CONSTRAINT [CK_Club] CHECK  (((([ClubType]='رو باز' OR [ClubType]='رو بسته' OR [ClubType]='هر دو') AND [Status]='فعال' OR [Status]='غیرفعال') AND [OwnershipType]='مالک' OR [OwnerShipType]='اجاره' OR [OwnerShipType]='رهن'))
GO
ALTER TABLE [dbo].[Club] CHECK CONSTRAINT [CK_Club]
GO
ALTER TABLE [dbo].[ClubPhoto]  WITH CHECK ADD  CONSTRAINT [CK_ClubPhoto] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[ClubPhoto] CHECK CONSTRAINT [CK_ClubPhoto]
GO
ALTER TABLE [dbo].[CommentPhoto]  WITH CHECK ADD  CONSTRAINT [CK_CommentPhoto] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[CommentPhoto] CHECK CONSTRAINT [CK_CommentPhoto]
GO
ALTER TABLE [dbo].[Comments]  WITH CHECK ADD  CONSTRAINT [CK_Comments] CHECK  ((([Score]='1' OR [Score]='2' OR [Score]='3' OR [Score]='4' OR [Score]='5') AND [Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Comments] CHECK CONSTRAINT [CK_Comments]
GO
ALTER TABLE [dbo].[CompanyCity]  WITH CHECK ADD  CONSTRAINT [CK_CompanyCity] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[CompanyCity] CHECK CONSTRAINT [CK_CompanyCity]
GO
ALTER TABLE [dbo].[CompanyCountry]  WITH CHECK ADD  CONSTRAINT [CK_CompanyCountry] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[CompanyCountry] CHECK CONSTRAINT [CK_CompanyCountry]
GO
ALTER TABLE [dbo].[Degrees]  WITH CHECK ADD  CONSTRAINT [CK_Degrees] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Degrees] CHECK CONSTRAINT [CK_Degrees]
GO
ALTER TABLE [dbo].[Doctor]  WITH CHECK ADD  CONSTRAINT [CK_Doctor] CHECK  (([Gender]='مرد' OR [Gender]='زن' AND [Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Doctor] CHECK CONSTRAINT [CK_Doctor]
GO
ALTER TABLE [dbo].[Driver]  WITH CHECK ADD  CONSTRAINT [CK_Driver] CHECK  (([Gender]='مرد' OR [Gender]='زن' AND [Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Driver] CHECK CONSTRAINT [CK_Driver]
GO
ALTER TABLE [dbo].[Exercise]  WITH CHECK ADD  CONSTRAINT [CK_Exercise] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Exercise] CHECK CONSTRAINT [CK_Exercise]
GO
ALTER TABLE [dbo].[Exercises]  WITH CHECK ADD  CONSTRAINT [CK_Exercises] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Exercises] CHECK CONSTRAINT [CK_Exercises]
GO
ALTER TABLE [dbo].[Experts]  WITH CHECK ADD  CONSTRAINT [CK_Experts] CHECK  (([Gender]='مرد' OR [Gender]='زن' AND [Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Experts] CHECK CONSTRAINT [CK_Experts]
GO
ALTER TABLE [dbo].[Facilities]  WITH CHECK ADD  CONSTRAINT [CK_Facilities] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Facilities] CHECK CONSTRAINT [CK_Facilities]
GO
ALTER TABLE [dbo].[Food]  WITH CHECK ADD  CONSTRAINT [CK_Food] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Food] CHECK CONSTRAINT [CK_Food]
GO
ALTER TABLE [dbo].[GenuineSeller]  WITH CHECK ADD  CONSTRAINT [CK_GenuineSeller] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[GenuineSeller] CHECK CONSTRAINT [CK_GenuineSeller]
GO
ALTER TABLE [dbo].[GuardOrStorekeeper]  WITH CHECK ADD  CONSTRAINT [CK_GuardOrStorekeeper] CHECK  ((([Gender]='مرد' OR [Gender]='زن' AND [Status]='فعال' OR [Status]='غیرفعال') AND [BodyPower]='کم' OR [BodyPower]='متوسط' OR [BodyPower]='زیاد'))
GO
ALTER TABLE [dbo].[GuardOrStorekeeper] CHECK CONSTRAINT [CK_GuardOrStorekeeper]
GO
ALTER TABLE [dbo].[HairStylist]  WITH CHECK ADD  CONSTRAINT [CK_HairStylist] CHECK  (([Status]='فعال' OR [Status]='غیرفعال' AND [Gender]='مرد' OR [Gender]='زن'))
GO
ALTER TABLE [dbo].[HairStylist] CHECK CONSTRAINT [CK_HairStylist]
GO
ALTER TABLE [dbo].[HealthCondition]  WITH CHECK ADD  CONSTRAINT [CK_HealthCondition] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[HealthCondition] CHECK CONSTRAINT [CK_HealthCondition]
GO
ALTER TABLE [dbo].[HealthConditionStaff]  WITH CHECK ADD  CONSTRAINT [CK_HealthConditionStaff] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[HealthConditionStaff] CHECK CONSTRAINT [CK_HealthConditionStaff]
GO
ALTER TABLE [dbo].[HorseCity]  WITH CHECK ADD  CONSTRAINT [CK_HorseCity] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[HorseCity] CHECK CONSTRAINT [CK_HorseCity]
GO
ALTER TABLE [dbo].[HorseCountry]  WITH CHECK ADD  CONSTRAINT [CK_HorseCountry] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[HorseCountry] CHECK CONSTRAINT [CK_HorseCountry]
GO
ALTER TABLE [dbo].[HorseInfo]  WITH CHECK ADD  CONSTRAINT [CK_HorseInfo] CHECK  (((([Gender]='نریان' OR [Gender]='مادیان') AND [Status]='فعال' OR [Status]='غیرفعال') AND [RaceType]='داخلی' OR [RaceType]='خارجی' OR [RaceType]='دورگه'))
GO
ALTER TABLE [dbo].[HorseInfo] CHECK CONSTRAINT [CK_HorseInfo]
GO
ALTER TABLE [dbo].[HorseOwner]  WITH CHECK ADD  CONSTRAINT [CK_HorseOwner] CHECK  (([Status]='فعال' OR [Status]='غیرفعال' AND [Gender]='مرد' OR [Gender]='زن'))
GO
ALTER TABLE [dbo].[HorseOwner] CHECK CONSTRAINT [CK_HorseOwner]
GO
ALTER TABLE [dbo].[HorsePart]  WITH CHECK ADD  CONSTRAINT [CK_HorsePart] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[HorsePart] CHECK CONSTRAINT [CK_HorsePart]
GO
ALTER TABLE [dbo].[HorsePlace]  WITH CHECK ADD  CONSTRAINT [CK_HorsePlace] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[HorsePlace] CHECK CONSTRAINT [CK_HorsePlace]
GO
ALTER TABLE [dbo].[HorsePrice]  WITH CHECK ADD  CONSTRAINT [CK_HorsePrice] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[HorsePrice] CHECK CONSTRAINT [CK_HorsePrice]
GO
ALTER TABLE [dbo].[HorseProvince]  WITH CHECK ADD  CONSTRAINT [CK_HorseProvince] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[HorseProvince] CHECK CONSTRAINT [CK_HorseProvince]
GO
ALTER TABLE [dbo].[HorseVillage]  WITH CHECK ADD  CONSTRAINT [CK_HorseVillage] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[HorseVillage] CHECK CONSTRAINT [CK_HorseVillage]
GO
ALTER TABLE [dbo].[Insurance]  WITH CHECK ADD  CONSTRAINT [CK_Insurance] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Insurance] CHECK CONSTRAINT [CK_Insurance]
GO
ALTER TABLE [dbo].[LegalSeller]  WITH CHECK ADD  CONSTRAINT [CK_LegalSeller] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[LegalSeller] CHECK CONSTRAINT [CK_LegalSeller]
GO
ALTER TABLE [dbo].[Licence]  WITH CHECK ADD  CONSTRAINT [CK_Licence] CHECK  (([Status]='فعال' OR [Status]='غیرفعال' AND [Type]='1' OR [Type]='2' OR [Type]='3'))
GO
ALTER TABLE [dbo].[Licence] CHECK CONSTRAINT [CK_Licence]
GO
ALTER TABLE [dbo].[LiveCityStaff]  WITH CHECK ADD  CONSTRAINT [CK_LiveCityStaff] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[LiveCityStaff] CHECK CONSTRAINT [CK_LiveCityStaff]
GO
ALTER TABLE [dbo].[LiveCountryStaff]  WITH CHECK ADD  CONSTRAINT [CK_LiveCountryStaff] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[LiveCountryStaff] CHECK CONSTRAINT [CK_LiveCountryStaff]
GO
ALTER TABLE [dbo].[LivePlaceStaff]  WITH CHECK ADD  CONSTRAINT [CK_LivePlaceStaff] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[LivePlaceStaff] CHECK CONSTRAINT [CK_LivePlaceStaff]
GO
ALTER TABLE [dbo].[Manager]  WITH CHECK ADD  CONSTRAINT [CK_Manager] CHECK  (([Gender]='مرد' OR [Gender]='زن' AND [Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Manager] CHECK CONSTRAINT [CK_Manager]
GO
ALTER TABLE [dbo].[Nutrition]  WITH CHECK ADD  CONSTRAINT [CK_Nutrition] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Nutrition] CHECK CONSTRAINT [CK_Nutrition]
GO
ALTER TABLE [dbo].[Owner]  WITH CHECK ADD  CONSTRAINT [CK_Owner] CHECK  (((([Gender]='مرد' OR [Gender]='زن') AND [Status]='فعال' OR [Status]='غیرفعال') AND [OwnerOrAgent]='نماینده' OR [OwnerOrAgent]='مالک'))
GO
ALTER TABLE [dbo].[Owner] CHECK CONSTRAINT [CK_Owner]
GO
ALTER TABLE [dbo].[Part]  WITH CHECK ADD  CONSTRAINT [CK_Part] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Part] CHECK CONSTRAINT [CK_Part]
GO
ALTER TABLE [dbo].[PersonCity]  WITH CHECK ADD  CONSTRAINT [CK_PersonCity] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[PersonCity] CHECK CONSTRAINT [CK_PersonCity]
GO
ALTER TABLE [dbo].[PersonCountry]  WITH CHECK ADD  CONSTRAINT [CK_PersonCountry] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[PersonCountry] CHECK CONSTRAINT [CK_PersonCountry]
GO
ALTER TABLE [dbo].[Photo]  WITH CHECK ADD  CONSTRAINT [CK_Photo] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Photo] CHECK CONSTRAINT [CK_Photo]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [CK_Product] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [CK_Product]
GO
ALTER TABLE [dbo].[Province]  WITH CHECK ADD  CONSTRAINT [CK_Province] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Province] CHECK CONSTRAINT [CK_Province]
GO
ALTER TABLE [dbo].[Race]  WITH CHECK ADD  CONSTRAINT [CK_Race] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Race] CHECK CONSTRAINT [CK_Race]
GO
ALTER TABLE [dbo].[RaceHistories]  WITH CHECK ADD  CONSTRAINT [CK_RaceHistories] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[RaceHistories] CHECK CONSTRAINT [CK_RaceHistories]
GO
ALTER TABLE [dbo].[RoleAccess]  WITH CHECK ADD  CONSTRAINT [CK_RoleAccess] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[RoleAccess] CHECK CONSTRAINT [CK_RoleAccess]
GO
ALTER TABLE [dbo].[Roles]  WITH CHECK ADD  CONSTRAINT [CK_Roles] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Roles] CHECK CONSTRAINT [CK_Roles]
GO
ALTER TABLE [dbo].[ShopCity]  WITH CHECK ADD  CONSTRAINT [CK_ShopCity] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[ShopCity] CHECK CONSTRAINT [CK_ShopCity]
GO
ALTER TABLE [dbo].[ShopCountry]  WITH CHECK ADD  CONSTRAINT [CK_ShopCountry] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[ShopCountry] CHECK CONSTRAINT [CK_ShopCountry]
GO
ALTER TABLE [dbo].[ShopInfo]  WITH CHECK ADD  CONSTRAINT [CK_ShopInfo] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[ShopInfo] CHECK CONSTRAINT [CK_ShopInfo]
GO
ALTER TABLE [dbo].[Signers]  WITH CHECK ADD  CONSTRAINT [CK_Signers] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Signers] CHECK CONSTRAINT [CK_Signers]
GO
ALTER TABLE [dbo].[Spaces]  WITH CHECK ADD  CONSTRAINT [CK_Spaces] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Spaces] CHECK CONSTRAINT [CK_Spaces]
GO
ALTER TABLE [dbo].[Trainer]  WITH CHECK ADD  CONSTRAINT [CK_Trainer] CHECK  (([Gender]='مرد' OR [Gender]='زن' AND [Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Trainer] CHECK CONSTRAINT [CK_Trainer]
GO
ALTER TABLE [dbo].[TypesOfClubHorses]  WITH CHECK ADD  CONSTRAINT [CK_TypesOfClubHorses] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[TypesOfClubHorses] CHECK CONSTRAINT [CK_TypesOfClubHorses]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [CK_Users] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [CK_Users]
GO
ALTER TABLE [dbo].[Village]  WITH CHECK ADD  CONSTRAINT [CK_Village] CHECK  (([Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Village] CHECK CONSTRAINT [CK_Village]
GO
ALTER TABLE [dbo].[Worker]  WITH CHECK ADD  CONSTRAINT [CK_Worker] CHECK  (([Gender]='مرد' OR [Gender]='زن' AND [Status]='فعال' OR [Status]='غیرفعال'))
GO
ALTER TABLE [dbo].[Worker] CHECK CONSTRAINT [CK_Worker]
GO
USE [master]
GO
ALTER DATABASE [db_Samand] SET  READ_WRITE 
GO
