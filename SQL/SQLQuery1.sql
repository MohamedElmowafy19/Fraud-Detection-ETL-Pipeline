-- Create new database
CREATE DATABASE FraudDetectionDB;
GO

USE FraudDetectionDB;
GO

-- dim_account
CREATE TABLE dbo.dim_account (
    AccountKey          INT IDENTITY(1,1) PRIMARY KEY,
    AccountID           VARCHAR(10),
    CustomerAge         INT,
    CustomerOccupation  VARCHAR(50),
    AccountBalance      DECIMAL(12,2)
);

-- dim_merchant
CREATE TABLE dbo.dim_merchant (
    MerchantKey  INT IDENTITY(1,1) PRIMARY KEY,
    MerchantID   VARCHAR(10)
);

-- dim_device
CREATE TABLE dbo.dim_device (
    DeviceKey  INT IDENTITY(1,1) PRIMARY KEY,
    DeviceID   VARCHAR(10),
    IPAddress  VARCHAR(20)
);

-- dim_location
CREATE TABLE dbo.dim_location (
    LocationKey   INT IDENTITY(1,1) PRIMARY KEY,
    LocationName  VARCHAR(100)
);

-- dim_channel
CREATE TABLE dbo.dim_channel (
    ChannelKey   INT IDENTITY(1,1) PRIMARY KEY,
    ChannelName  VARCHAR(20)
);

-- dim_time
CREATE TABLE dbo.dim_time (
    DateKey    INT PRIMARY KEY,
    FullDate   DATE,
    Year       INT,
    Month      INT,
    Day        INT,
    Hour       INT,
    DayOfWeek  VARCHAR(10),
    IsWeekend  BIT
);

-- fact_transaction
CREATE TABLE dbo.fact_transaction (
    TransactionID        VARCHAR(10) PRIMARY KEY,
    AccountKey           INT,
    MerchantKey          INT,
    DeviceKey            INT,
    LocationKey          INT,
    ChannelKey           INT,
    DateKey              INT,
    TransactionAmount    DECIMAL(12,2),
    TransactionType      VARCHAR(10),
    TransactionDuration  INT,
    LoginAttempts        INT,
    is_suspicious        BIT,
    risk_score           FLOAT,
    CONSTRAINT FK_fact_account  FOREIGN KEY (AccountKey)  REFERENCES dbo.dim_account(AccountKey),
    CONSTRAINT FK_fact_merchant FOREIGN KEY (MerchantKey) REFERENCES dbo.dim_merchant(MerchantKey),
    CONSTRAINT FK_fact_device   FOREIGN KEY (DeviceKey)   REFERENCES dbo.dim_device(DeviceKey),
    CONSTRAINT FK_fact_location FOREIGN KEY (LocationKey) REFERENCES dbo.dim_location(LocationKey),
    CONSTRAINT FK_fact_channel  FOREIGN KEY (ChannelKey)  REFERENCES dbo.dim_channel(ChannelKey),
    CONSTRAINT FK_fact_time     FOREIGN KEY (DateKey)     REFERENCES dbo.dim_time(DateKey)
);
GO

-- Verify
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_CATALOG = 'FraudDetectionDB'
ORDER BY TABLE_NAME;