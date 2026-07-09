import pandas as pd

df = pd.read_csv(
    r"C:\Users\ASUS\Desktop\Desk\Pro\Customer Chrun\raw data\WA_Fn-UseC_-Telco-Customer-Churn.csv"
)

print("Rows:", df.shape[0])
print("Columns:", df.shape[1])

print("\nMissing Values:")
print(df.isnull().sum())

print("\nDuplicates:")
print(df.duplicated().sum())

print("\nData Types:")
print(df.dtypes)

print((df['TotalCharges'] == ' ').sum())