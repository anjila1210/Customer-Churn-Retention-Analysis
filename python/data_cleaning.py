import pandas as pd

df=pd.read_csv(r"C:\Users\ASUS\Desktop\Desk\Pro\Customer Chrun\raw data\WA_Fn-UseC_-Telco-Customer-Churn.csv")

print(df.head())

print(df.info())

df['TotalCharges']=df['TotalCharges'].replace(' ',pd.NA)
print(df['TotalCharges'].isnull().sum())

df['TotalCharges'] = pd.to_numeric(
    df['TotalCharges'],
    errors='coerce'
)

print(df['TotalCharges'].dtype)

df = df.dropna(subset=['TotalCharges'])

print(df.shape)

print(df.isnull().sum())

df.to_csv(
    r"C:\Users\ASUS\Desktop\Desk\Pro\Customer Chrun\cleaned data\cleaned_telco_churn.csv",
    index=False
)

print("Cleaned dataset saved successfully.")