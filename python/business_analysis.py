import pandas as pd

df = pd.read_csv(r"C:\Users\ASUS\Desktop\Desk\Pro\Customer Chrun\cleaned data\cleaned_telco_churn.csv")
#  which contract type loses most customer
contract_churn = (
    df[df['Churn'] == 'Yes']
    .groupby('Contract')
    .size()
    .reset_index(name='ChurnCustomers')
    .sort_values(by='ChurnCustomers', ascending=False)
)

print(contract_churn)

#Which payment method is associated with the most churn?
payment_churn = (
    df[df['Churn'] == 'Yes']
    .groupby('PaymentMethod')
    .size()
    .reset_index(name='ChurnCustomers')
    .sort_values(by='ChurnCustomers', ascending=False)
)

print(payment_churn)

#Which customer segment generates the most revenue?
revenue_contract = (
    df.groupby('Contract')['MonthlyCharges']
    .sum()
    .reset_index()
    .sort_values(by='MonthlyCharges', ascending=False)
)

print(revenue_contract)

#Creating customer segments
df['TenureGroup'] = pd.cut(
    df['tenure'],
    bins=[0,12,24,48,72],
    labels=[
        'New Customer',
        'Regular Customer',
        'Loyal Customer',
        'Very Loyal Customer'
    ]
)

print(df['TenureGroup'].value_counts())

#Which customer stage is most likely to leave?
tenure_churn = (
    df[df['Churn'] == 'Yes']
    .groupby('TenureGroup')
    .size()
    .reset_index(name='ChurnCustomers')
    .sort_values(by='ChurnCustomers', ascending=False)
)

print(tenure_churn)

#Who are our most valuable customers?
high_value = df[df['MonthlyCharges'] > 80]

print("High Value Customers:", len(high_value))

#High-Value Customers Who Churned
high_value_churn = df[
    (df['MonthlyCharges'] > 80)
    & (df['Churn'] == 'Yes')
]

print(
    "High Value Churn Customers:",
    len(high_value_churn)
)

#Top 10 Revenue Customers
top_customers = (
    df[['customerID','MonthlyCharges','TotalCharges']]
    .sort_values(
        by='TotalCharges',
        ascending=False
    )
    .head(10)
)

print(top_customers)