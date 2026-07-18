-- MSSQL 테스트용 사용자 및 데이터베이스 초기화
-- config/dbinfo.json의 erpDB, sourceDB 설정과 일치

CREATE DATABASE [ERP_DB];
GO

CREATE DATABASE [sourceDB];
GO

CREATE LOGIN sample WITH PASSWORD = 'sample1234!', CHECK_POLICY = OFF;
GO

USE [ERP_DB];
CREATE USER sample FOR LOGIN sample;
ALTER ROLE db_owner ADD MEMBER sample;
GO

USE [sourceDB];
CREATE USER sample FOR LOGIN sample;
ALTER ROLE db_owner ADD MEMBER sample;
GO

USE [SampleDB];
IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = 'sample')
BEGIN
    CREATE USER sample FOR LOGIN sample;
    ALTER ROLE db_owner ADD MEMBER sample;
END
GO
