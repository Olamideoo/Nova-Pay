NovaPay: Fraud Detection for Cross-Border Payments

An end-to-end fraud detection project on cross-border payment transactions, covering SQL data validation, exploratory analysis, feature engineering and explainable machine learning. Built as part of the Amdari data science internship.

Business problem

NovaPay is a digital payments company that processes international transfers across web, mobile and ATM channels. Fraud is rare but costly, and the company needs to:

spot fraudulent transactions early without blocking genuine customers
understand which signals drive fraud risk, so decisions can be explained to customers, compliance teams and regulators
Dataset
	
Transactions	10,871 (after cleaning)
Features	26
Fraud rate	9.08% (987 fraudulent transactions)
Target	is_fraud (0 = genuine, 1 = fraud)

The features cover transaction details (amount, fee, currencies, channel), customer and account details (KYC tier, account age, chargeback history) and risk signals (IP risk score, device trust score, location mismatch, transaction velocity, corridor risk).

Project structure
Nova-Pay/
├── SQL/
│   ├── 01_data_cleaning_and_initial_analysis.sql   # data quality checks (SQL Server)
│   └── Nova.pay.sql                                # fraud-rate analysis by segment
├── Notebooks/
│   ├── 01_Data cleaning.ipynb
│   ├── 02_EDA.ipynb
│   ├── 03_Feature_Engineering.ipynb
│   └── cleaned_dataset.csv
├── requirements.txt
└── README.md
Approach
Data validation in SQL: checked row counts, missing values and duplicate transaction IDs, and investigated problem records before analysis.
Cleaning in Python: standardised missing categories, handled inconsistent records and produced cleaned_dataset.csv.
Exploratory analysis: compared fraud rates across channels, countries, KYC tiers and device and location signals.
Feature engineering: built model-ready features from the transaction and risk fields.
Modelling and explainability: trained gradient boosting models (XGBoost, LightGBM) and used SHAP to explain predictions.
Key findings
Signal	Fraud rate
Web channel	16.6% (vs 4.8% on mobile)
Low KYC tier	51.3% (vs 2.2% for enhanced KYC)
New device	39.2% (vs 5.0% for known devices)
IP country differs from home country	36.7% (vs 3.6% when they match)
Fraudulent transactions are on average much larger (about $1,031 vs $394) than genuine ones.
Fraud is concentrated in newer accounts (average age about 79 days vs 424 days).
Fraudulent transactions show a much higher short-term transaction velocity and IP risk score.
Model results
Metric	Score
Accuracy	95.30%
ROC-AUC	97.79%

Because only about 9% of transactions are fraud, accuracy alone is misleading. Precision, recall and PR-AUC are the more useful measures for this problem.

Explainability

SHAP values show which features push an individual transaction towards a fraud or genuine prediction. This supports transparent decision-making and fits the need for model interpretability under regulations such as GDPR and the EU AI Act.

Tech stack

Python (pandas, matplotlib, seaborn, scikit-learn, XGBoost, LightGBM, SHAP), SQL Server (T-SQL), Jupyter Notebook

How to run
bash
git clone https://github.com/Olamideoo/Nova-Pay.git
cd Nova-Pay
pip install -r requirements.txt
jupyter notebook

Run the notebooks in order (01 → 03). The SQL scripts expect a SQL Server database named NovaPay.

Author

Olamide Olatunji: MSc Data Science and Artificial Intelligence, University of Suffolk LinkedIn · olatunjiolamide190@gmail.com