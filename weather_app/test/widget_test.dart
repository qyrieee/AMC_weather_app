
import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/weather_model.dart';

void main() {
  group('Weather.fromJson', () {
    test('should correctly deserialize a JSON string into a Weather object', () {
      // A realistic JSON sample from the OpenWeatherMap API for Manila.
      const jsonString = '''
      {
        "coord": {
          "lon": 120.98,
          "lat": 14.6
        },
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 302.15,
          "feels_like": 306.15,
          "temp_min": 302.15,
          "temp_max": 302.15,
          "pressure": 1010,
          "humidity": 74
        },
        "visibility": 10000,
        "wind": {
          "speed": 3.6,
          "deg": 110
        },
        "clouds": {
          "all": 75
        },
        "dt": 1673514000,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1673474921,
          "sunset": 1673516512
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // 1. Decode the JSON string into a Map.
      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      // 2. Create a Weather object using the fromJson factory.
      final weather = Weather.fromJson(jsonMap);

      // 3. Verify that the properties of the Weather object match the JSON data.
      expect(weather, isA<Weather>());
      expect(weather.city,'Manila');
      expect(weather.temperature, 302.15);
      expect(weather.mainCondition, 'Clouds');

    });
  });
}