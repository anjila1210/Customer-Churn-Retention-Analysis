import pandas as pd

df=pd.read_csv(r"C:\Users\ASUS\Desktop\Desk\Pro\Customer Chrun\cleaned data\cleaned_telco_churn.csv")

print(df.head())

total_customer= len(df)
print("Total Customers:", total_customer)

churn_customers= len(df[df['Churn']=='Yes'])
print("Churn Customers:", churn_customers)

active_customers = len(df[df['Churn']=='No'])
print("Active Cusotmers:", active_customers)

churn_rate=(
  churn_customers / total_customer
) * 100
print(f"Churn Rate:{churn_rate:.2f}%")

retention_rate = (
    active_customers / total_customer
) * 100
print(f"Retention Rate: {retention_rate:.2f}%")

avg_monthly_revenue = df['MonthlyCharges'].mean()
print(
    f"Average Monthly Revenue: ${avg_monthly_revenue:.2f}"
)

total_monthly_revenue = df['MonthlyCharges'].sum()
print(
    f"Total Monthly Revenue: ${total_monthly_revenue:.2f}"
)

revenue_lost = df[df['Churn'] == 'Yes']['MonthlyCharges'].sum()
print(
    f"Revenue Lost Due To Churn: ${revenue_lost:.2f}"
)

