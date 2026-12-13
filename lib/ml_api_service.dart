import 'dart:convert';
import 'package:http/http.dart' as http;

class MlApiService {
  // Android emulator -> host machine. Override with --dart-define for a phone/server.
  static const String baseUrl = String.fromEnvironment(
    'ML_API_URL',
    defaultValue: 'http://10.0.2.2:8000',
  );

  static Future<Map<String, dynamic>> _post(
    String path,
    Map<String, dynamic> body,
  ) async {
    final response = await http
        .post(
          Uri.parse('$baseUrl$path'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(body),
        )
        .timeout(const Duration(seconds: 20));

    final decoded = jsonDecode(response.body);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(decoded is Map ? decoded['detail'] ?? response.body : response.body);
    }
    return Map<String, dynamic>.from(decoded as Map);
  }

  static Future<Map<String, dynamic>> predictAdherence({
    required double prevWeekRate,
    required double prevAvgSleep,
    required double prevAvgSteps,
    required double prevAvgExercise,
    required double prevAvgCaffeine,
    required double prevAvgMood,
    required double prevAvgProductivity,
    required double prevRateMean3,
    required double prevRateMeanAll,
  }) => _post('/predict/adherence', {
        'prev_week_rate': prevWeekRate,
        'prev_avg_sleep': prevAvgSleep,
        'prev_avg_steps': prevAvgSteps,
        'prev_avg_exercise': prevAvgExercise,
        'prev_avg_caffeine': prevAvgCaffeine,
        'prev_avg_mood': prevAvgMood,
        'prev_avg_productivity': prevAvgProductivity,
        'prev_rate_mean3': prevRateMean3,
        'prev_rate_mean_all': prevRateMeanAll,
      });

  static Future<Map<String, dynamic>> predictProductivity({
    required double sleepHours,
    required double screenTimeHours,
    required double steps,
    required double exerciseMinutes,
    required double caffeineMg,
    required double bedtimeNum,
  }) => _post('/predict/productivity', {
        'sleep_hours': sleepHours,
        'screen_time_hours': screenTimeHours,
        'steps': steps,
        'exercise_minutes': exerciseMinutes,
        'caffeine_mg': caffeineMg,
        'bedtime_num': bedtimeNum,
      });
}
