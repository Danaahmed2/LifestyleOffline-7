"""Training entry point for Mind Garden.

This script intentionally does not invent target labels. Set TARGET_ADHERENCE and
TARGET_PRODUCTIVITY to the exact target columns used in your approved notebook
before running. Keep the notebook's feature engineering and split strategy aligned.
"""
from pathlib import Path
import argparse
import joblib
import pandas as pd
from sklearn.compose import ColumnTransformer
from sklearn.impute import SimpleImputer
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import OneHotEncoder, StandardScaler
from sklearn.linear_model import LinearRegression
from sklearn.metrics import mean_absolute_error, mean_squared_error, r2_score
from sklearn.model_selection import train_test_split

TARGET_ADHERENCE = None  # Fill from the original notebook; do not guess.
TARGET_PRODUCTIVITY = 'productivity_rating'


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--data', default='../everyday_life_dataset.csv')
    parser.add_argument('--out', default='artifacts')
    args = parser.parse_args()
    data_path = Path(args.data)
    if not data_path.exists():
        raise SystemExit(f'Dataset not found: {data_path}. Place everyday_life_dataset.csv there.')
    df = pd.read_csv(data_path)
    if TARGET_ADHERENCE is None:
        raise SystemExit('Set TARGET_ADHERENCE to the exact adherence target used in Lifestyle_Habits_Project.ipynb before training.')
    if TARGET_ADHERENCE not in df or TARGET_PRODUCTIVITY not in df:
        raise SystemExit('One or more target columns are missing. Check the original notebook and dataset.')
    out = Path(args.out); out.mkdir(parents=True, exist_ok=True)
    for target, filename in [(TARGET_ADHERENCE, 'habit_adherence_pipeline.joblib'), (TARGET_PRODUCTIVITY, 'productivity_pipeline.joblib')]:
        frame = df.dropna(subset=[target]).copy()
        X = frame.drop(columns=[target, 'journal_note'], errors='ignore')
        y = frame[target]
        # Drop identifiers and raw date strings; reproduce approved feature engineering from notebook as needed.
        X = X.drop(columns=['record_id', 'user_id', 'date'], errors='ignore')
        cat = X.select_dtypes(include=['object']).columns.tolist()
        num = X.select_dtypes(exclude=['object']).columns.tolist()
        prep = ColumnTransformer([('num', Pipeline([('impute', SimpleImputer(strategy='median')), ('scale', StandardScaler())]), num),
                                  ('cat', Pipeline([('impute', SimpleImputer(strategy='most_frequent')), ('onehot', OneHotEncoder(handle_unknown='ignore'))]), cat)])
        model = Pipeline([('prep', prep), ('model', LinearRegression())])
        X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=.2, random_state=42)
        model.fit(X_train, y_train)
        pred = model.predict(X_test)
        print(target, {'MAE': mean_absolute_error(y_test, pred), 'RMSE': mean_squared_error(y_test, pred)**.5, 'R2': r2_score(y_test, pred)})
        joblib.dump({'pipeline': model, 'features': X.columns.tolist(), 'target': target}, out / filename)
    print('Saved model pipelines to', out.resolve())

if __name__ == '__main__': main()
