"""Quick smoke test: python test_models.py"""
from fastapi.testclient import TestClient
from main import app

client = TestClient(app)
assert client.get("/health").json()["models_loaded"] is True
a = client.post("/predict/adherence", json={
    "prev_week_rate": .70, "prev_avg_sleep": 7, "prev_avg_steps": 7000,
    "prev_avg_exercise": 30, "prev_avg_caffeine": 150, "prev_avg_mood": 3,
    "prev_avg_productivity": 7, "prev_rate_mean3": .65, "prev_rate_mean_all": .60
})
assert a.status_code == 200, a.text
p = client.post("/predict/productivity", json={
    "sleep_hours": 7, "screen_time_hours": 4, "steps": 7000,
    "exercise_minutes": 30, "caffeine_mg": 150, "bedtime_num": 5
})
assert p.status_code == 200, p.text
print("OK - both trained models returned predictions")
print("Adherence:", a.json())
print("Productivity:", p.json())
