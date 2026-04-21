USE FraudDetectionDB;

-- شيل الـ Foreign Keys
ALTER TABLE dbo.fact_transaction DROP CONSTRAINT FK_fact_time;
ALTER TABLE dbo.fact_transaction DROP CONSTRAINT FK_fact_account;
ALTER TABLE dbo.fact_transaction DROP CONSTRAINT FK_fact_merchant;
ALTER TABLE dbo.fact_transaction DROP CONSTRAINT FK_fact_device;
ALTER TABLE dbo.fact_transaction DROP CONSTRAINT FK_fact_location;
ALTER TABLE dbo.fact_transaction DROP CONSTRAINT FK_fact_channel;

-- امسح الداتا من كل الجداول
TRUNCATE TABLE dbo.dim_time;
TRUNCATE TABLE dbo.dim_account;
TRUNCATE TABLE dbo.dim_merchant;
TRUNCATE TABLE dbo.dim_device;
TRUNCATE TABLE dbo.dim_location;
TRUNCATE TABLE dbo.dim_channel;
TRUNCATE TABLE dbo.fact_transaction;

-- رجّع الـ Foreign Keys
ALTER TABLE dbo.fact_transaction ADD CONSTRAINT FK_fact_account  FOREIGN KEY (AccountKey)  REFERENCES dbo.dim_account(AccountKey);
ALTER TABLE dbo.fact_transaction ADD CONSTRAINT FK_fact_merchant FOREIGN KEY (MerchantKey) REFERENCES dbo.dim_merchant(MerchantKey);
ALTER TABLE dbo.fact_transaction ADD CONSTRAINT FK_fact_device   FOREIGN KEY (DeviceKey)   REFERENCES dbo.dim_device(DeviceKey);
ALTER TABLE dbo.fact_transaction ADD CONSTRAINT FK_fact_location FOREIGN KEY (LocationKey) REFERENCES dbo.dim_location(LocationKey);
ALTER TABLE dbo.fact_transaction ADD CONSTRAINT FK_fact_channel  FOREIGN KEY (ChannelKey)  REFERENCES dbo.dim_channel(ChannelKey);
ALTER TABLE dbo.fact_transaction ADD CONSTRAINT FK_fact_time     FOREIGN KEY (DateKey)     REFERENCES dbo.dim_time(DateKey);

-- تأكد
SELECT 'dim_account'  AS tbl, COUNT(*) AS rows FROM dbo.dim_account
UNION ALL
SELECT 'dim_merchant',        COUNT(*)          FROM dbo.dim_merchant
UNION ALL
SELECT 'dim_device',          COUNT(*)          FROM dbo.dim_device
UNION ALL
SELECT 'dim_location',        COUNT(*)          FROM dbo.dim_location
UNION ALL
SELECT 'dim_channel',         COUNT(*)          FROM dbo.dim_channel
UNION ALL
SELECT 'dim_time',            COUNT(*)          FROM dbo.dim_time
UNION ALL
SELECT 'fact_transaction',            COUNT(*)          FROM dbo.fact_transaction;



USE FraudDetectionDB;

ALTER TABLE dbo.dim_time 
ALTER COLUMN FullDate DATETIME;

TRUNCATE TABLE dbo.dim_time;

USE FraudDetectionDB;

ALTER TABLE dbo.dim_time DROP COLUMN FullDate;



USE FraudDetectionDB;

SELECT TOP 5
    f.TransactionID,
    a.AccountID,
    m.MerchantID,
    d.DeviceID,
    l.LocationName,
    c.ChannelName,
    t.Year, t.Month, t.Day,
    f.TransactionAmount,
    f.TransactionType,
    f.LoginAttempts
FROM dbo.fact_transaction f
JOIN dbo.dim_account  a ON f.AccountKey  = a.AccountKey
JOIN dbo.dim_merchant m ON f.MerchantKey = m.MerchantKey
JOIN dbo.dim_device   d ON f.DeviceKey   = d.DeviceKey
JOIN dbo.dim_location l ON f.LocationKey = l.LocationKey
JOIN dbo.dim_channel  c ON f.ChannelKey  = c.ChannelKey
JOIN dbo.dim_time     t ON f.DateKey     = t.DateKey;





USE FraudDetectionDB;

ALTER TABLE dbo.fact_transaction
ADD risk_score FLOAT NULL;

SELECT COUNT(*) as 'suspicious'
FROM dbo.fact_transaction 
WHERE is_suspicious = 1;





SELECT 
TransactionID,
TransactionAmount,
LoginAttempts,
TransactionDuration,
risk_score,
is_suspicious
FROM dbo.fact_transaction
ORDER BY risk_score DESC;


















