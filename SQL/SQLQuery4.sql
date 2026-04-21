USE FraudDetectionDB;
GO

ALTER TABLE dbo.fact_transaction 
ADD CONSTRAINT FK_fact_account
FOREIGN KEY (AccountKey) 
REFERENCES dbo.dim_account(AccountKey);

ALTER TABLE dbo.fact_transaction 
ADD CONSTRAINT FK_fact_merchant
FOREIGN KEY (MerchantKey) 
REFERENCES dbo.dim_merchant(MerchantKey);

ALTER TABLE dbo.fact_transaction 
ADD CONSTRAINT FK_fact_device
FOREIGN KEY (DeviceKey) 
REFERENCES dbo.dim_device(DeviceKey);

ALTER TABLE dbo.fact_transaction 
ADD CONSTRAINT FK_fact_location
FOREIGN KEY (LocationKey) 
REFERENCES dbo.dim_location(LocationKey);

ALTER TABLE dbo.fact_transaction 
ADD CONSTRAINT FK_fact_channel
FOREIGN KEY (ChannelKey) 
REFERENCES dbo.dim_channel(ChannelKey);

ALTER TABLE dbo.fact_transaction 
ADD CONSTRAINT FK_fact_time
FOREIGN KEY (DateKey) 
REFERENCES dbo.dim_time(DateKey);
GO







SELECT 
    *
FROM dbo.fact_transaction;