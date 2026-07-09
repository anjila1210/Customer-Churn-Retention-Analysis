import pandas as pd

df=pd.read_csv(r"C:\Users\ASUS\Desktop\Desk\Pro\Customer Chrun\raw data\WA_Fn-UseC_-Telco-Customer-Churn.csv")

def calculate_health_score(row):

    score = 0

    # Tenure Score (40 points)
    if row['tenure'] >= 48:
        score += 40
    elif row['tenure'] >= 24:
        score += 25
    elif row['tenure'] >= 12:
        score += 15

    # Contract Score (30 points)
    if row['Contract'] == 'Two year':
        score += 30
    elif row['Contract'] == 'One year':
        score += 20

    # Services Score (20 points)

    services = 0

    if row['PhoneService'] == 'Yes':
        services += 1

    if row['InternetService'] != 'No':
        services += 1

    if row['OnlineSecurity'] == 'Yes':
        services += 1

    if row['TechSupport'] == 'Yes':
        services += 1

    score += min(services * 5, 20)

    # Auto Payment Bonus (10 points)

    if row['PaymentMethod'] in [
        'Bank transfer (automatic)',
        'Credit card (automatic)'
    ]:
        score += 10

    return score

#apply score
df['HealthScore'] = df.apply(
    calculate_health_score,
    axis=1
)

print(df[['customerID','HealthScore']].head())
#create health category
def health_status(score):

    if score >= 80:
        return "Healthy"

    elif score >= 50:
        return "Medium Risk"

    else:
        return "High Risk"
    
df['HealthStatus'] = df['HealthScore'].apply(
    health_status
)

print(
    df['HealthStatus'].value_counts()
)
#Analyse health category
health_summary = (
    df.groupby('HealthStatus')
      .size()
      .reset_index(name='Customers')
)

print(health_summary)
#churn by health status
health_churn = (
    df[df['Churn'] == 'Yes']
      .groupby('HealthStatus')
      .size()
      .reset_index(name='ChurnCustomers')
)

print(health_churn)

df.to_csv(
    r"C:\Users\ASUS\Desktop\Desk\Pro\Customer Chrun\cleaned data\customer_health_score.csv",
    index=False
)