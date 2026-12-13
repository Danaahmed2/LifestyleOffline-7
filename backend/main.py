from pathlib import Path
from typing import Dict, Any
import joblib
import pandas as pd
from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field

BASE = Path(__file__).resolve().parent
MODELS = BASE / "models"

app = FastAPI(title="Mind Garden ML API", version="1.0.0")
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"], allow_credentials=False,
    allow_methods=["*"], allow_headers=["*"],
)

try:
    adherence_model = joblib.load(MODELS / "habit_adherence_model.pkl")
    adherence_features = joblib.load(MODELS / "habit_adherence_features.pkl")
    productivity_model = joblib.load(MODELS / "productivity_model.pkl")
    productivity_meta = joblib.load(MODELS / "productivity_meta.pkl")
    productivity_features = productivity_meta["features"]
    productivity_classes = productivity_meta["classes"]
except Exception as exc:
    raise RuntimeError(f"Could not load Mind Garden ML artifacts: {exc}") from exc

class AdherenceInput(BaseModel):
    prev_week_rate: float = Field(ge=0, le=1)
    prev_avg_sleep: float = Field(ge=0, le=24)
    prev_avg_steps: float = Field(ge=0)
    prev_avg_exercise: float = Field(ge=0)
    prev_avg_caffeine: float = Field(ge=0)
    prev_avg_mood: float
    prev_avg_productivity: float
    prev_rate_mean3: float = Field(ge=0, le=1)
    prev_rate_mean_all: float = Field(ge=0, le=1)

class ProductivityInput(BaseModel):
    sleep_hours: float = Field(ge=0, le=24)
    screen_time_hours: float = Field(ge=0, le=24)
    steps: float = Field(ge=0)
    exercise_minutes: float = Field(ge=0)
    caffeine_mg: float = Field(ge=0)
    bedtime_num: float

@app.get("/health")
def health():
    return {"status": "ok", "models_loaded": True,
            "models": ["habit_adherence", "productivity"]}

@app.get("/models")
def model_info():
    return {"adherence_features": adherence_features,
            "productivity_features": productivity_features,
            "productivity_classes": productivity_classes}

@app.post("/predict/adherence")
def predict_adherence(payload: AdherenceInput):
    try:
        row = pd.DataFrame([[getattr(payload, name) for name in adherence_features]],
                           columns=adherence_features)
        raw = float(adherence_model.predict(row)[0])
        score = max(0.0, min(1.0, raw))
        return {"prediction": score, "percentage": round(score * 100, 1),
                "model": "LinearRegression"}
    except Exception as exc:
        raise HTTPException(status_code=500, detail=str(exc))

@app.post("/predict/productivity")
def predict_productivity(payload: ProductivityInput):
    try:
        row = pd.DataFrame([[getattr(payload, name) for name in productivity_features]],
                           columns=productivity_features)
        class_id = int(productivity_model.predict(row)[0])
        probabilities = productivity_model.predict_proba(row)[0]
        return {
            "prediction": productivity_classes[class_id],
            "class_id": class_id,
            "probabilities": {
                productivity_classes[int(label)]: round(float(prob), 4)
                for label, prob in zip(productivity_model.classes_, probabilities)
            },
            "model": "XGBoost"
        }
    except Exception as exc:
        raise HTTPException(status_code=500, detail=str(exc))
