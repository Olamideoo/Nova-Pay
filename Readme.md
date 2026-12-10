# NovaPay: Fraud Detection for Cross-Border Payments

An end-to-end fraud detection project focused on cross-border payment transactions. The project covers SQL data validation, exploratory data analysis, feature engineering and machine learning to identify potentially fraudulent transactions. It was developed as part of the Amdari Data Science Internship.

## Business Problem

NovaPay is a digital payments company that processes international transfers across web, mobile and ATM channels. Fraudulent transactions can result in financial losses and damage customer trust.

The project aims to:

- Identify potentially fraudulent transactions using transaction, customer, device and risk-related information.
- Understand the factors associated with fraudulent activity.
- Develop machine learning models that can distinguish fraudulent transactions from legitimate ones.
- Support more informed and explainable fraud-risk decisions.

## Dataset

| Description | Details |
|---|---|
| Total transactions | 10,871 (after cleaning) |
| Original features | 26 |
| Engineered features | 40 |
| Fraudulent transactions | 987 |
| Legitimate transactions | 9,884 |
| Fraud rate | 9.08% |
| Target variable | `is_fraud` (0 = legitimate, 1 = fraud) |

The dataset contains transaction details, including amounts, currencies and payment channels, alongside customer and account information such as KYC tier, account age and chargeback history. It also includes risk-related variables such as IP risk score, device trust score, location mismatch and transaction velocity.

## Project Structure

```text
Nova-Pay/
│
├── SQL/
│   ├── 01_data_cleaning_and_initial_analysis.sql
│   └── Nova.pay.sql
│
├── Notebooks/
│   ├── 01_Data cleaning.ipynb
│   ├── 02_EDA.ipynb
│   ├── 03_Feature_Engineering.ipynb
│   ├── 04_model_training.ipynb
│   ├── cleaned_dataset.csv
│   └── featured_dataset.csv
│
├── requirements.txt
└── README.md
```

## Project Approach

**1. SQL Data Validation**

Used SQL Server and T-SQL to inspect the dataset, validate row counts, investigate missing values and duplicate transaction IDs, and perform initial data quality checks.

**2. Data Cleaning**

Used Python and Pandas to handle inconsistent values, standardise categorical variables, investigate invalid records and prepare the cleaned dataset for analysis.

**3. Exploratory Data Analysis (EDA)**

Investigated fraud patterns across transaction channels, countries, KYC tiers, device and location signals, transaction amounts and other risk-related variables.

**4. Feature Engineering**

Created additional features to improve the information available to machine learning models. These included:

- Log-transformed transaction amounts.
- Transaction time features, including hour, day, month and year.
- Currency corridor combinations.
- High transaction velocity indicators.
- Low device trust indicators.
- Flags identifying negative source amounts, fee placeholders and unavailable transaction velocity values.

The resulting feature-engineered dataset contains 40 columns.

**5. Model Training and Evaluation**

Trained and evaluated Logistic Regression and Random Forest classifiers.

A chronological 80:20 train-test split was used to preserve the time order of transactions and assess model performance on later transactions. The internal risk score was excluded from the model features to reduce the risk of target leakage.

## Key Findings

Exploratory analysis identified several patterns associated with fraudulent transactions:

| Signal | Fraud rate |
|---|---:|
| Web channel | 16.6% |
| Mobile channel | 4.8% |
| Low KYC tier | 51.3% |
| Enhanced KYC tier | 2.2% |
| New device | 39.2% |
| Known device | 5.0% |
| Location mismatch | 36.7% |
| No location mismatch | 3.6% |

Additional findings:

- Fraudulent transactions had a higher average transaction amount (approximately $1,031) than legitimate transactions (approximately $394).
- Fraudulent transactions were associated with younger accounts.
- Transaction velocity and IP risk scores were substantially higher among fraudulent transactions.
- Fraud rates increased in the later periods of the dataset, highlighting