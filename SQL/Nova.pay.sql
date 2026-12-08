SELECT DB_NAME() AS Current_Database;

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME LIKE '%nova%';


 SELECT
    is_fraud,
    COUNT(*) AS Transaction_Count,
    MIN(amount_usd) AS Minimum_Amount,
    MAX(amount_usd) AS Maximum_Amount,
    AVG(amount_usd) AS Average_Amount
FROM dbo.nova_pay_final
GROUP BY is_fraud
ORDER BY is_fraud;

SELECT
    is_fraud,
    COUNT(*) AS Transaction_Count,
    CAST(MIN(amount_usd) AS DECIMAL(12,2)) AS Minimum_Amount,
    CAST(MAX(amount_usd) AS DECIMAL(12,2)) AS Maximum_Amount,
    CAST(AVG(amount_usd) AS DECIMAL(12,2)) AS Average_Amount
FROM dbo.nova_pay_final
GROUP BY is_fraud
ORDER BY is_fraud;


SELECT
    is_fraud,
    COUNT(*) AS Transaction_Count,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER()
        AS DECIMAL(5,2)
    ) AS Percentage
FROM dbo.nova_pay_final
GROUP BY is_fraud
ORDER BY is_fraud;

SELECT
    channel,
    COUNT(*) AS Total_Transactions,
    SUM(CAST(is_fraud AS INT)) AS Fraud_Count,
    CAST(
        SUM(CAST(is_fraud AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Fraud_Rate
FROM dbo.nova_pay_final
GROUP BY channel
ORDER BY Fraud_Rate DESC;

SELECT
    home_country,
    COUNT(*) AS Total_Transactions,
    SUM(CAST(is_fraud AS INT)) AS Fraud_Count,
    CAST(
        SUM(CAST(is_fraud AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Fraud_Rate
FROM dbo.nova_pay_final
GROUP BY home_country
ORDER BY Fraud_Rate DESC;

SELECT
    new_device,
    COUNT(*) AS Total_Transactions,
    SUM(CAST(is_fraud AS INT)) AS Fraud_Count,
    CAST(
        SUM(CAST(is_fraud AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Fraud_Rate
FROM dbo.nova_pay_final
GROUP BY new_device
ORDER BY Fraud_Rate DESC;

SELECT
    location_mismatch,
    COUNT(*) AS Total_Transactions,
    SUM(CAST(is_fraud AS INT)) AS Fraud_Count,
    CAST(
        SUM(CAST(is_fraud AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Fraud_Rate
FROM dbo.nova_pay_final
GROUP BY location_mismatch
ORDER BY Fraud_Rate DESC;

SELECT
    kyc_tier,
    COUNT(*) AS Total_Transactions,
    SUM(CAST(is_fraud AS INT)) AS Fraud_Count,
    CAST(
        SUM(CAST(is_fraud AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Fraud_Rate
FROM dbo.nova_pay_final
GROUP BY kyc_tier
ORDER BY Fraud_Rate DESC;

SELECT
    CASE
        WHEN ip_risk_score < 30 THEN 'Low Risk'
        WHEN ip_risk_score < 70 THEN 'Medium Risk'
        ELSE 'High Risk'
    END AS IP_Risk_Category,
    COUNT(*) AS Total_Transactions,
    SUM(CAST(is_fraud AS INT)) AS Fraud_Count,
    CAST(
        SUM(CAST(is_fraud AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Fraud_Rate
FROM dbo.nova_pay_final
GROUP BY
    CASE
        WHEN ip_risk_score < 30 THEN 'Low Risk'
        WHEN ip_risk_score < 70 THEN 'Medium Risk'
        ELSE 'High Risk'
    END
ORDER BY Fraud_Rate DESC;

SELECT
    MIN(ip_risk_score) AS Minimum_Score,
    MAX(ip_risk_score) AS Maximum_Score,
    AVG(ip_risk_score) AS Average_Score,
    COUNT(DISTINCT ip_risk_score) AS Unique_Scores
FROM dbo.nova_pay_final;

SELECT TOP 20
    ip_risk_score,
    is_fraud
FROM dbo.nova_pay_final
ORDER BY ip_risk_score DESC;

SELECT
    is_fraud,
    COUNT(*) AS Transaction_Count,
    CAST(MIN(ip_risk_score) AS DECIMAL(10,3)) AS Minimum_Score,
    CAST(MAX(ip_risk_score) AS DECIMAL(10,3)) AS Maximum_Score,
    CAST(AVG(ip_risk_score) AS DECIMAL(10,3)) AS Average_Score
FROM dbo.nova_pay_final
GROUP BY is_fraud
ORDER BY is_fraud;

SELECT
    is_fraud,
    COUNT(*) AS Transaction_Count,
    CAST(MIN(device_trust_score) AS DECIMAL(10,3)) AS Minimum_Score,
    CAST(MAX(device_trust_score) AS DECIMAL(10,3)) AS Maximum_Score,
    CAST(AVG(device_trust_score) AS DECIMAL(10,3)) AS Average_Score
FROM dbo.nova_pay_final
GROUP BY is_fraud
ORDER BY is_fraud;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT transaction_id) AS Unique_Transactions,
    COUNT(*) - COUNT(DISTINCT transaction_id) AS Potential_Duplicates,
    SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS Fraudulent_Transactions,
    SUM(CASE WHEN is_fraud = 0 THEN 1 ELSE 0 END) AS Legitimate_Transactions,
    SUM(CASE WHEN is_fraud IS NULL THEN 1 ELSE 0 END) AS Missing_Fraud_Labels
FROM dbo.nova_pay_final;

SELECT 'nova_pay_cleaned' AS Table_Name, COUNT(*) AS Total_Rows
FROM dbo.nova_pay_cleaned

UNION ALL

SELECT 'nova_pay_combined', COUNT(*)
FROM dbo.nova_pay_combined

UNION ALL

SELECT 'nova_pay_deduplicated', COUNT(*)
FROM dbo.nova_pay_deduplicated

UNION ALL

SELECT 'nova_pay_final', COUNT(*)
FROM dbo.nova_pay_final;

SELECT
    COUNT(*) AS Combined_Rows,
    COUNT(DISTINCT transaction_id) AS Unique_Transaction_IDs,
    SUM(CASE WHEN transaction_id IS NULL THEN 1 ELSE 0 END) AS Missing_Transaction_IDs
FROM dbo.nova_pay_combined;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT transaction_id) AS Unique_Transaction_IDs,
    COUNT(*) - COUNT(DISTINCT transaction_id) AS Repeated_ID_Count
FROM dbo.nova_pay_deduplicated;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN fee IS NULL THEN 1 ELSE 0 END) AS Missing_Fee,
    SUM(CASE WHEN amount_usd IS NULL THEN 1 ELSE 0 END) AS Missing_Amount,
    SUM(CASE WHEN exchange_rate_src_to_dest IS NULL THEN 1 ELSE 0 END) AS Missing_Exchange_Rate
FROM dbo.nova_pay_cleaned;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN transaction_id IS NULL THEN 1 ELSE 0 END) AS Missing_Transaction_ID,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_ID,
    SUM(CASE WHEN timestamp IS NULL THEN 1 ELSE 0 END) AS Missing_Timestamp,
    SUM(CASE WHEN home_country IS NULL THEN 1 ELSE 0 END) AS Missing_Home_Country,
    SUM(CASE WHEN source_currency IS NULL THEN 1 ELSE 0 END) AS Missing_Source_Currency,
    SUM(CASE WHEN dest_currency IS NULL THEN 1 ELSE 0 END) AS Missing_Dest_Currency,
    SUM(CASE WHEN device_id IS NULL THEN 1 ELSE 0 END) AS Missing_Device_ID,
    SUM(CASE WHEN ip_country IS NULL THEN 1 ELSE 0 END) AS Missing_IP_Country,
    SUM(CASE WHEN is_fraud IS NULL THEN 1 ELSE 0 END) AS Missing_Fraud_Label
FROM dbo.nova_pay_cleaned;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN [timestamp] IS NULL THEN 1 ELSE 0 END) AS Missing_Timestamps
FROM dbo.nova_pay_final;

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    ORDINAL_POSITION
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
AND TABLE_NAME = 'nova_pay_cleaned'
ORDER BY ORDINAL_POSITION;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT CHECKSUM(
        transaction_id, customer_id, [timestamp],
        home_country, source_currency, dest_currency,
        channel, amount_src, amount_usd, fee,
        exchange_rate_src_to_dest, device_id, new_device,
        ip_address, ip_country, location_mismatch,
        ip_risk_score, kyc_tier, account_age_days,
        device_trust_score, chargeback_history_count,
        risk_score_internal, txn_velocity_1h,
        txn_velocity_24h, corridor_risk, is_fraud
    )) AS Distinct_Checksums
FROM dbo.nova_pay_cleaned;


SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN [timestamp] IS NULL THEN 1 ELSE 0 END) AS Missing_Timestamps
FROM dbo.nova_pay_final;