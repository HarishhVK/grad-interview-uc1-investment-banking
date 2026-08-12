/*
    Investment Banking SQL Dataset Generator
    Database + schema bootstrap script (SQL Server / T-SQL)
*/
	USE Master
	GO

IF DB_ID('InvestmentBankingDW') IS NOT NULL
BEGIN
    ALTER DATABASE InvestmentBankingDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
 

    DROP DATABASE InvestmentBankingDW;
END
GO

CREATE DATABASE InvestmentBankingDW;
GO


USE InvestmentBankingDW;
GO

IF SCHEMA_ID(N'dim') IS NULL EXEC('CREATE SCHEMA dim');
GO
IF SCHEMA_ID(N'fact') IS NULL EXEC('CREATE SCHEMA fact');
GO
IF SCHEMA_ID(N'rpt') IS NULL EXEC('CREATE SCHEMA rpt');
GO
 