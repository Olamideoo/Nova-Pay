USE NovaPay;
GO

SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

USE NovaPay;
GO

SELECT
    TABLE_CATALOG,
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES;

USE NovaPay;
GO

SELECT TOP 5 *
FROM dbo.nova_pay_combined;

SELECT COUNT(*) AS Total_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'nova_pay_combined';

SELECT COUNT(*)
FROM dbo.nova_pay_combined;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN amount_usd IS NULL THEN 1 ELSE 0 END) AS Missing_Amount,
    SUM(CASE WHEN is_fraud IS NULL THEN 1 ELSE 0 END) AS Missing_Fraud_Label
FROM dbo.nova_pay_combined;

SELECT
    COUNT(*) - COUNT(DISTINCT transaction_id) AS Duplicate_Transaction_IDs
FROM dbo.nova_pay_combined;

SELECT
    transaction_id,
    COUNT(*) AS Occurrences
FROM dbo.nova_pay_combined
GROUP BY transaction_id
HAVING COUNT(*) > 1
ORDER BY Occurrences DESC;

SELECT *
FROM dbo.nova_pay_combined
WHERE transaction_id = 'b6c6c532-e34b-4210-bf41-4deed3441074';

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN transaction_id IS NULL THEN 1 ELSE 0 END) AS Missing_transaction_id,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS Missing_customer_id,
    SUM(CASE WHEN timestamp IS NULL THEN 1 ELSE 0 END) AS Missing_timestamp,
    SUM(CASE WHEN home_country IS NULL THEN 1 ELSE 0 END) AS Missing_home_country,
    SUM(CASE WHEN source_currency IS NULL THEN 1 ELSE 0 END) AS Missing_source_currency,
    SUM(CASE WHEN dest_currency IS NULL THEN 1 ELSE 0 END) AS Missing_dest_currency,
    SUM(CASE WHEN channel IS NULL THEN 1 ELSE 0 END) AS Missing_channel,
    SUM(CASE WHEN amount_usd IS NULL THEN 1 ELSE 0 END) AS Missing_amount_usd,
    SUM(CASE WHEN fee IS NULL THEN 1 ELSE 0 END) AS Missing_fee,
    SUM(CASE WHEN exchange_rate_src_to_dest IS NULL THEN 1 ELSE 0 END) AS Missing_exchange_rate,
    SUM(CASE WHEN device_id IS NULL THEN 1 ELSE 0 END) AS Missing_device_id,
    SUM(CASE WHEN new_device IS NULL THEN 1 ELSE 0 END) AS Missing_new_device,
    SUM(CASE WHEN ip_address IS NULL THEN 1 ELSE 0 END) AS Missing_ip_address,
    SUM(CASE WHEN ip_country IS NULL THEN 1 ELSE 0 END) AS Missing_ip_country,
    SUM(CASE WHEN location_mismatch IS NULL THEN 1 ELSE 0 END) AS Missing_location_mismatch,
    SUM(CASE WHEN ip_risk_score IS NULL THEN 1 ELSE 0 END) AS Missing_ip_risk_score,
    SUM(CASE WHEN kyc_tier IS NULL THEN 1 ELSE 0 END) AS Missing_kyc_tier,
    SUM(CASE WHEN account_age_days IS NULL THEN 1 ELSE 0 END) AS Missing_account_age_days,
    SUM(CASE WHEN device_trust_score IS NULL THEN 1 ELSE 0 END) AS Missing_device_trust_score,
    SUM(CASE WHEN chargeback_history_count IS NULL THEN 1 ELSE 0 END) AS Missing_chargeback_history,
    SUM(CASE WHEN risk_score_internal IS NULL THEN 1 ELSE 0 END) AS Missing_risk_score_internal,
    SUM(CASE WHEN txn_velocity_1h IS NULL THEN 1 ELSE 0 END) AS Missing_txn_velocity_1h,
    SUM(CASE WHEN txn_velocity_24h IS NULL THEN 1 ELSE 0 END) AS Missing_txn_velocity_24h,
    SUM(CASE WHEN corridor_risk IS NULL THEN 1 ELSE 0 END) AS Missing_corridor_risk,
    SUM(CASE WHEN is_fraud IS NULL THEN 1 ELSE 0 END) AS Missing_is_fraud
FROM dbo.nova_pay_combined;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN amount_usd IS NULL AND device_id IS NULL THEN 1 ELSE 0 END) AS Missing_Both,
    SUM(CASE WHEN amount_usd IS NULL AND device_id IS NOT NULL THEN 1 ELSE 0 END) AS Missing_Amount_Only,
    SUM(CASE WHEN amount_usd IS NOT NULL AND device_id IS NULL THEN 1 ELSE 0 END) AS Missing_Device_Only
FROM dbo.nova_pay_combined;

SELECT
    is_fraud,
    COUNT(*) AS Transaction_Count
FROM dbo.nova_pay_combined
WHERE amount_usd IS NULL
GROUP BY is_fraud;

SELECT
    is_fraud,
    COUNT(*) AS Transaction_Count
FROM dbo.nova_pay_combined
WHERE timestamp IS NULL
GROUP BY is_fraud;

SELECT
    is_fraud,
    COUNT(*) AS Transaction_Count
FROM dbo.nova_pay_combined
WHERE fee IS NULL
GROUP BY is_fraud;

SELECT
    is_fraud,
    COUNT(*) AS Transaction_Count
FROM dbo.nova_pay_combined
WHERE new_device IS NULL
GROUP BY is_fraud;

SELECT
    is_fraud,
    COUNT(*) AS Transaction_Count
FROM dbo.nova_pay_combined
WHERE ip_address IS NULL
GROUP BY is_fraud;

SELECT
    is_fraud,
    COUNT(*) AS Transaction_Count
FROM dbo.nova_pay_combined
WHERE ip_risk_score IS NULL
GROUP BY is_fraud;

SELECT
    is_fraud,
    COUNT(*) AS Transaction_Count
FROM dbo.nova_pay_combined
WHERE account_age_days IS NULL
GROUP BY is_fraud;

SELECT COUNT(*) AS Missing_Account_Age
FROM dbo.nova_pay_combined
WHERE account_age_days IS NULL;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN timestamp IS NULL THEN 1 ELSE 0 END) AS Missing_Timestamp,
    SUM(CASE WHEN amount_usd IS NULL THEN 1 ELSE 0 END) AS Missing_Amount,
    SUM(CASE WHEN fee IS NULL THEN 1 ELSE 0 END) AS Missing_Fee,
    SUM(CASE WHEN ip_address IS NULL THEN 1 ELSE 0 END) AS Missing_IP_Address,
    SUM(CASE WHEN new_device IS NULL THEN 1 ELSE 0 END) AS Missing_New_Device,
    SUM(CASE WHEN ip_risk_score IS NULL THEN 1 ELSE 0 END) AS Missing_IP_Risk_Score,
    SUM(CASE WHEN account_age_days IS NULL THEN 1 ELSE 0 END) AS Missing_Account_Age
FROM dbo.nova_pay_combined;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN amount_usd IS NULL AND ip_address IS NULL THEN 1 ELSE 0 END) AS Missing_Both,
    SUM(CASE WHEN amount_usd IS NULL AND ip_address IS NOT NULL THEN 1 ELSE 0 END) AS Missing_Amount_Only,
    SUM(CASE WHEN amount_usd IS NOT NULL AND ip_address IS NULL THEN 1 ELSE 0 END) AS Missing_IP_Only
FROM dbo.nova_pay_combined;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN amount_usd IS NULL AND fee IS NULL THEN 1 ELSE 0 END) AS Missing_Amount_And_Fee,
    SUM(CASE WHEN amount_usd IS NULL AND fee IS NOT NULL THEN 1 ELSE 0 END) AS Missing_Amount_Only,
    SUM(CASE WHEN amount_usd IS NOT NULL AND fee IS NULL THEN 1 ELSE 0 END) AS Missing_Fee_Only
FROM dbo.nova_pay_combined;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN timestamp IS NULL AND amount_usd IS NULL THEN 1 ELSE 0 END) AS Missing_Both,
    SUM(CASE WHEN timestamp IS NULL AND amount_usd IS NOT NULL THEN 1 ELSE 0 END) AS Missing_Timestamp_Only
FROM dbo.nova_pay_combined;

SELECT TOP 5
    transaction_id,
    timestamp,
    amount_usd,
    fee,
    ip_address,
    is_fraud
FROM dbo.nova_pay_combined
WHERE amount_usd IS NULL
  AND ip_address IS NULL;

  SELECT
    transaction_id,
    timestamp,
    amount_usd,
    fee,
    ip_address,
    is_fraud
FROM dbo.nova_pay_combined
WHERE amount_usd IS NULL
  AND is_fraud = 1;

  SELECT *
FROM dbo.nova_pay_combined
WHERE transaction_id = 'adc74103-d3b7-491e-a3c9-02aae2050d46';

SELECT *
INTO dbo.nova_pay_cleaned
FROM dbo.nova_pay_combined
WHERE amount_usd IS NOT NULL
  AND ip_address IS NOT NULL;

  SELECT COUNT(*) AS Cleaned_Total_Records
FROM dbo.nova_pay_cleaned;

SELECT COUNT(*) AS Cleaned_Total_Records
FROM dbo.nova_pay_cleaned;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN amount_usd IS NULL THEN 1 ELSE 0 END) AS Missing_Amount,
    SUM(CASE WHEN ip_address IS NULL THEN 1 ELSE 0 END) AS Missing_IP_Address,
    SUM(CASE WHEN fee IS NULL THEN 1 ELSE 0 END) AS Missing_Fee
FROM dbo.nova_pay_cleaned;

SELECT
    COUNT(*) - COUNT(DISTINCT transaction_id) AS Duplicate_Transaction_IDs
FROM dbo.nova_pay_cleaned;

SELECT
    transaction_id,
    COUNT(*) AS Occurrences
FROM dbo.nova_pay_cleaned
GROUP BY transaction_id
HAVING COUNT(*) > 1
ORDER BY Occurrences DESC;

SELECT DISTINCT *
INTO dbo.nova_pay_deduplicated
FROM dbo.nova_pay_cleaned;

SELECT
    COUNT(*) - COUNT(DISTINCT transaction_id) AS Remaining_Duplicate_IDs
FROM dbo.nova_pay_deduplicated;

    SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'nova_pay_deduplicated';

SELECT TOP 10
    timestamp,
    TRY_CONVERT(datetime2, timestamp) AS Converted_Timestamp
FROM dbo.nova_pay_deduplicated;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(
        CASE
            WHEN timestamp IS NOT NULL
             AND TRY_CONVERT(datetimeoffset, timestamp) IS NULL
            THEN 1
            ELSE 0
        END
    ) AS Invalid_Timestamps
FROM dbo.nova_pay_deduplicated;

SELECT
    transaction_id,
    timestamp,
    is_fraud
FROM dbo.nova_pay_deduplicated
WHERE timestamp IS NOT NULL
  AND TRY_CONVERT(datetimeoffset, timestamp) IS NULL;

  SELECT
    *,
    TRY_CONVERT(datetimeoffset, timestamp) AS timestamp_converted
INTO dbo.nova_pay_final
FROM dbo.nova_pay_deduplicated;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(timestamp_converted) AS Valid_Timestamps,
    SUM(
        CASE
            WHEN timestamp_converted IS NULL THEN 1
            ELSE 0
        END
    ) AS Missing_Or_Invalid_Timestamps
FROM dbo.nova_pay_final;

SELECT
    is_fraud,
    COUNT(*) AS Transaction_Count,
    CAST(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM dbo.nova_pay_final)
        AS DECIMAL(5,2)
    ) AS Percentage
FROM dbo.nova_pay_final
GROUP BY is_fraud
ORDER BY is_fraud;Get-ChildItem "$env:USERPROFILE\OneDrive\Documents" -Filter "01_data_cleaning_and_initial_analysis.sql" -File -Recurse

EXPLORATORY ANALYSIS

SELECT
    is_fraud,
    COUNT(*) AS Transaction_Count,
    MIN(amount_usd) AS Minimum_Amount,
    MAX(amount_usd) AS Maximum_Amount,
    AVG(amount_usd) AS Average_Amount
FROM dbo.nova_pay_final
GROUP BY is_fraud
ORDER BY is_fraud;