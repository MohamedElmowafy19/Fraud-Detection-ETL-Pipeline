SELECt
    TransactionID,
    TransactionAmount,
    TransactionDuration,
    risk_score,
    is_suspicious
FROM dbo.fact_transaction
ORDER BY risk_score DESC;

SELECT *
FROM dbo.fact_transaction
ORDER BY risk_score DESC;

USE FraudDetectionDB;

-- تأكد إن الـ columns موجودة
SELECT COLUMN_NAME, DATA_TYPE 
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'fact_transaction'
AND COLUMN_NAME IN ('risk_score', 'is_suspicious', 'Risk_Level');\






SELECT COUNT(*) FROM fact_transaction;