import pandas as pd

df = pd.read_excel('data/raw/Export.xlsx')
df['Date'] = pd.to_datetime(df['Date'])
df = df.sort_values('Date').reset_index(drop=True)

print(df.shape)
print(df.head())

df = df.drop_duplicates(subset=['Date', 'Buying Rate', 'Central Rate', 'Selling Rate'])
print(df.shape)

df['revision_order'] = df.groupby('Date').cumcount() + 1
print(df[df['revision_order'] > 1])

idx = df[df['Date'] == '2003-12-09'].index[0]
before = df.loc[idx - 1]
after = df.loc[idx + 1]

print("Before fix:", df.loc[idx, ['Date', 'Buying Rate', 'Central Rate', 'Selling Rate']].tolist())

for col in ['Buying Rate', 'Central Rate', 'Selling Rate']:
    df.loc[idx, col] = (before[col] + after[col]) / 2

print("After fix:", df.loc[idx, ['Date', 'Buying Rate', 'Central Rate', 'Selling Rate']].tolist())

df.to_csv('data/processed/cbn_usd_ngn_cleaned.csv', index=False)
print("Saved:", df.shape)
