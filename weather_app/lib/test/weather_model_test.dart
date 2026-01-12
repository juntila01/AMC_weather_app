import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model Tests', () {
    test('should return a valid Weather model from OpenWeatherMap JSON', () {
      // 1. Arrange: Realistic Manila sample from OpenWeatherMap API
      final Map<String, dynamic> jsonMap = {
        "coord": {"lon": 120.9822, "lat": 14.5995},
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
          "temp": 31.5,
          "feels_like": 35.2,
          "temp_min": 30.0,
          "temp_max": 33.0,
          "pressure": 1008,
          "humidity": 65
        },
        "visibility": 10000,
        "wind": {"speed": 4.12, "deg": 80},
        "clouds": {"all": 75},
        "dt": 1705052400,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1705011845,
          "sunset": 1705052202
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      };

      // 2. Act: Call the fromJson method
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert: Check if the fields are parsed correctly
      // (Note: Adjust these property names based on your actual Weather class fields)
      expect(weather.city, 'Manila');
      expect(weather.temperature, 31.5);
      expect(weather.description, 'Clouds');
    });

    test('should handle missing or null data gracefully if applicable', () {
      // This is a good secondary test to ensure your model doesn't crash
      // if certain optional fields are missing.
      final Map<String, dynamic> incompleteJson = {
        "main": {"temp": 25.0},
        "weather": [{"main": "Clear"}],
        "name": "Manila"
      };

      final weather = Weather.fromJson(incompleteJson);

      expect(weather.city, 'Manila');
      expect(weather.temperature, 25.0);
    });
  });
}
