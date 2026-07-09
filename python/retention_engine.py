import pandas as pd

df=pd.read_csv(r"C:\Users\ASUS\Desktop\Desk\Pro\Customer Chrun\cleaned data\customer_health_score.csv")

#customer value segment
def customer_value(monthly_charge):

    if monthly_charge >= 80:
        return "High Value"

    elif monthly_charge >= 40:
        return "Medium Value"

    else:
        return "Low Value"
df['CustomerValue'] = df['MonthlyCharges'].apply(
    customer_value
)

#Retention recommendation logic
def retention_action(row):

    # High Value + High Risk

    if (
        row['HealthStatus'] == 'High Risk'
        and row['CustomerValue'] == 'High Value'
    ):
        return "Offer Discount & Priority Support"

    # High Risk Customers

    elif row['HealthStatus'] == 'High Risk':
        return "Customer Retention Campaign"

    # New Customers

    elif row['tenure'] <= 12:
        return "Provide Onboarding Support"

    # Loyal Customers

    elif row['tenure'] >= 48:
        return "Loyalty Rewards Program"

    # Medium Risk

    elif row['HealthStatus'] == 'Medium Risk':
        return "Personalized Engagement"

    # Healthy Customers

    else:
        return "Maintain Current Experience"
df['RetentionRecommendation'] = df.apply(
    retention_action,
    axis=1
)
print(
    df[
        [
            'customerID',
            'HealthStatus',
            'CustomerValue',
            'RetentionRecommendation'
        ]
    ].head()
)

#analysze recoomendation distribution 
recommendation_summary = (
    df['RetentionRecommendation']
      .value_counts()
      .reset_index()
)

print(recommendation_summary)

#potential revenue at risk 
high_risk_revenue = df[
    df['HealthStatus'] == 'High Risk'
]['MonthlyCharges'].sum()

print(
    f"Revenue At Risk: ${high_risk_revenue:.2f}"
)

df.to_csv(
    r"C:\Users\ASUS\Desktop\Desk\Pro\Customer Chrun\cleaned data/final_retention_dataset.csv",
    index=False
)

print("Final dataset saved.")