import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  static const String _apiKey = '9cedc348b7e00781ee339efe9b562768';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  Future<Map<String, dynamic>> getCurrentWeather(String cityName) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/weather?q=$cityName&appid=$_apiKey&units=metric'),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load weather data');
      }
    } catch (e) {
      throw Exception('Error fetching weather: $e');
    }
  }

  Future<Map<String, dynamic>> getWeatherByCoordinates(
      double lat, double lon) async {
    try {
      final response = await http.get(
        Uri.parse(
            '$_baseUrl/weather?lat=$lat&lon=$lon&appid=$_apiKey&units=metric'),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load weather data');
      }
    } catch (e) {
      throw Exception('Error fetching weather: $e');
    }
  }

  Future<Map<String, dynamic>> getForecast(String cityName) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/forecast?q=$cityName&appid=$_apiKey&units=metric'),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load forecast data');
      }
    } catch (e) {
      throw Exception('Error fetching forecast: $e');
    }
  }

  String getWeatherIcon(String iconCode) {
    return 'https://openweathermap.org/img/wn/$iconCode@4x.png';
  }

  String getBackgroundImage(String weatherMain) {
    switch (weatherMain.toLowerCase()) {
      case 'clear':
        return 'assets/images/clear_sky.jpg';
      case 'clouds':
        return 'assets/images/cloudy.jpg';
      case 'rain':
        return 'assets/images/rainy.jpg';
      case 'snow':
        return 'assets/images/snowy.jpg';
      case 'thunderstorm':
        return 'assets/images/thunderstorm.jpg';
      case 'drizzle':
        return 'assets/images/drizzle.jpg';
      case 'mist':
      case 'fog':
      case 'haze':
        return 'assets/images/misty.jpg';
      default:
        return 'assets/images/default.jpg';
    }
  }
}
