USE [DW_BNPL]
GO
/****** Objet : Table [dbo].[BNPL] Date de script : 13/12/2026 19:39:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BNPL](
	[user_id] [nvarchar](100) NULL,
	[age] [nvarchar](100) NULL,
	[employment_type] [nvarchar](100) NULL,
	[monthly_income] [nvarchar](100) NULL,
	[credit_score] [nvarchar](100) NULL,
	[purchase_amount] [nvarchar](100) NULL,
	[product_category] [nvarchar](100) NULL,
	[bnpl_installments] [nvarchar](100) NULL,
	[repayment_delay_days] [nvarchar](100) NULL,
	[missed_payments] [nvarchar](100) NULL,
	[default_flag] [nvarchar](100) NULL,
	[app_usage_frequency] [nvarchar](100) NULL,
	[location] [nvarchar](100) NULL,
	[transaction_date] [nvarchar](100) NULL,
	[debt_to_income_ratio] [nvarchar](100) NULL,
	[risk_score] [nvarchar](100) NULL,
	[customer_segment] [nvarchar](100) NULL
) ON [PRIMARY]
GO
/****** Objet : Table [dbo].[BNPL_Clean] Date de script : 13/12/2026 19:39:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BNPL_Clean](
	[user_id] [int] NULL,
	[age] [int] NULL,
	[employment_type] [nvarchar](100) NULL,
	[monthly_income] [decimal](18, 2) NULL,
	[credit_score] [int] NULL,
	[purchase_amount] [decimal](18, 2) NULL,
	[product_category] [nvarchar](100) NULL,
	[bnpl_installments] [int] NULL,
	[repayment_delay_days] [int] NULL,
	[missed_payments] [int] NULL,
	[default_flag] [int] NULL,
	[app_usage_frequency] [decimal](10, 2) NULL,
	[location] [nvarchar](100) NULL,
	[transaction_date] [date] NULL,
	[debt_to_income_ratio] [decimal](18, 10) NULL,
	[risk_score] [decimal](18, 2) NULL,
	[customer_segment] [nvarchar](100) NULL
) ON [PRIMARY]
GO
/****** Objet : Table [dbo].[BNPL_Staging] Date de script : 13/12/2026 19:39:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BNPL_Staging](
	[user_id] [nvarchar](200) NULL,
	[age] [nvarchar](200) NULL,
	[employment_type] [nvarchar](200) NULL,
	[monthly_income] [nvarchar](200) NULL,
	[credit_score] [nvarchar](200) NULL,
	[purchase_amount] [nvarchar](200) NULL,
	[product_category] [nvarchar](200) NULL,
	[bnpl_installments] [nvarchar](200) NULL,
	[repayment_delay_days] [nvarchar](200) NULL,
	[missed_payments] [nvarchar](200) NULL,
	[default_flag] [nvarchar](200) NULL,
	[app_usage_frequency] [nvarchar](200) NULL,
	[location] [nvarchar](200) NULL,
	[transaction_date] [nvarchar](200) NULL,
	[debt_to_income_ratio] [nvarchar](200) NULL,
	[risk_score] [nvarchar](200) NULL,
	[customer_segment] [nvarchar](200) NULL
) ON [PRIMARY]
GO
/****** Objet : Table [dbo].[DimCustomer] Date de script : 13/12/2026 19:39:13 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimCustomer](
	[CustomerKey] [int] IDENTITY(1,1) NOT NULL,
	[UserID] [int] NOT NULL,
	[Age] [int] NULL,
	[EmploymentType] [nvarchar](100) NULL,
	[MonthlyIncome] [decimal](18, 2) NULL,
	[CreditScore] [int] NULL,
	[CustomerSegment] [nvarchar](100) NULL,
	[AgeGroup] [nvarchar](20) NULL,
	[IncomeBand] [nvarchar](30) NULL,
	[CreditScoreBand] [nvarchar](20) NULL,
PRIMARY KEY CLUSTERED 
(
	[CustomerKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[UserID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objet : Table [dbo].[DimDate] Date de script : 13/12/2026 19:39:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimDate](
	[DateKey] [int] IDENTITY(1,1) NOT NULL,
	[TransactionDate] [date] NOT NULL,
	[DayNumber] [int] NULL,
	[MonthNumber] [int] NULL,
	[MonthName] [nvarchar](30) NULL,
	[QuarterNumber] [int] NULL,
	[YearNumber] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[DateKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objet : Table [dbo].[DimInstallmentPlan] Date de script : 13/12/2026 19:39:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimInstallmentPlan](
	[InstallmentPlanKey] [int] IDENTITY(1,1) NOT NULL,
	[NumberOfInstallments] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[InstallmentPlanKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[NumberOfInstallments] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objet : Table [dbo].[DimLocation] Date de script : 13/12/2026 19:39:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimLocation](
	[LocationKey] [int] IDENTITY(1,1) NOT NULL,
	[Location] [nvarchar](100) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[LocationKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[Location] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objet : Table [dbo].[DimProduct] Date de script : 13/12/2026 19:39:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimProduct](
	[ProductKey] [int] IDENTITY(1,1) NOT NULL,
	[ProductCategory] [nvarchar](100) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ProductKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[ProductCategory] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objet : Table [dbo].[DimRiskBand] Date de script : 13/12/2026 19:39:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimRiskBand](
	[RiskBandKey] [int] IDENTITY(1,1) NOT NULL,
	[RiskBand] [nvarchar](50) NOT NULL,
	[MinScore] [decimal](18, 2) NULL,
	[MaxScore] [decimal](18, 2) NULL,
PRIMARY KEY CLUSTERED 
(
	[RiskBandKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[RiskBand] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objet : Table [dbo].[DimUsage] Date de script : 13/12/2026 19:39:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimUsage](
	[UsageKey] [int] IDENTITY(1,1) NOT NULL,
	[UsageFrequency] [nvarchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[UsageKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[UsageFrequency] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objet : Table [dbo].[FactBNPL] Date de script : 13/12/2026 19:39:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FactBNPL](
	[TransactionKey] [int] IDENTITY(1,1) NOT NULL,
	[UserID] [int] NOT NULL,
	[CustomerKey] [int] NOT NULL,
	[ProductKey] [int] NOT NULL,
	[LocationKey] [int] NOT NULL,
	[DateKey] [int] NOT NULL,
	[UsageKey] [int] NOT NULL,
	[InstallmentPlanKey] [int] NOT NULL,
	[RiskBandKey] [int] NOT NULL,
	[PurchaseAmount] [decimal](18, 2) NOT NULL,
	[IsDefault] [tinyint] NOT NULL,
	[MissedPayments] [int] NULL,
	[RepaymentDelayDays] [int] NULL,
	[DebtToIncomeRatio] [decimal](18, 10) NULL,
	[RiskScore] [decimal](18, 2) NULL,
PRIMARY KEY CLUSTERED 
(
	[TransactionKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[FactBNPL]  WITH CHECK ADD  CONSTRAINT [FK_FactBNPL_Customer] FOREIGN KEY([CustomerKey])
REFERENCES [dbo].[DimCustomer] ([CustomerKey])
GO
ALTER TABLE [dbo].[FactBNPL] CHECK CONSTRAINT [FK_FactBNPL_Customer]
GO
ALTER TABLE [dbo].[FactBNPL]  WITH CHECK ADD  CONSTRAINT [FK_FactBNPL_Date] FOREIGN KEY([DateKey])
REFERENCES [dbo].[DimDate] ([DateKey])
GO
ALTER TABLE [dbo].[FactBNPL] CHECK CONSTRAINT [FK_FactBNPL_Date]
GO
ALTER TABLE [dbo].[FactBNPL]  WITH CHECK ADD  CONSTRAINT [FK_FactBNPL_InstallmentPlan] FOREIGN KEY([InstallmentPlanKey])
REFERENCES [dbo].[DimInstallmentPlan] ([InstallmentPlanKey])
GO
ALTER TABLE [dbo].[FactBNPL] CHECK CONSTRAINT [FK_FactBNPL_InstallmentPlan]
GO
ALTER TABLE [dbo].[FactBNPL]  WITH CHECK ADD  CONSTRAINT [FK_FactBNPL_Location] FOREIGN KEY([LocationKey])
REFERENCES [dbo].[DimLocation] ([LocationKey])
GO
ALTER TABLE [dbo].[FactBNPL] CHECK CONSTRAINT [FK_FactBNPL_Location]
GO
ALTER TABLE [dbo].[FactBNPL]  WITH CHECK ADD  CONSTRAINT [FK_FactBNPL_Product] FOREIGN KEY([ProductKey])
REFERENCES [dbo].[DimProduct] ([ProductKey])
GO
ALTER TABLE [dbo].[FactBNPL] CHECK CONSTRAINT [FK_FactBNPL_Product]
GO
ALTER TABLE [dbo].[FactBNPL]  WITH CHECK ADD  CONSTRAINT [FK_FactBNPL_RiskBand] FOREIGN KEY([RiskBandKey])
REFERENCES [dbo].[DimRiskBand] ([RiskBandKey])
GO
ALTER TABLE [dbo].[FactBNPL] CHECK CONSTRAINT [FK_FactBNPL_RiskBand]
GO
ALTER TABLE [dbo].[FactBNPL]  WITH CHECK ADD  CONSTRAINT [FK_FactBNPL_Usage] FOREIGN KEY([UsageKey])
REFERENCES [dbo].[DimUsage] ([UsageKey])
GO
ALTER TABLE [dbo].[FactBNPL] CHECK CONSTRAINT [FK_FactBNPL_Usage]
GO
