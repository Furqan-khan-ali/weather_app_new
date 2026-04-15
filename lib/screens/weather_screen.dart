import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _cityController = TextEditingController();

  Map<String, dynamic>? _weatherData;
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadDefaultWeather();
  }

  Future<void> _loadDefaultWeather() async {
    await _fetchWeather('Madina');
  }

  Future<void> _fetchWeather(String cityName) async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final weatherData = await _weatherService.getCurrentWeather(cityName);
      setState(() {
        _weatherData = weatherData;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  Color _getGradientColor(String weatherMain) {
    switch (weatherMain.toLowerCase()) {
      case 'clear':
      //return const Color(0xFF87CEEB);
        return const Color(0xFF4682B4);
      case 'clouds':
      //return const Color(0xFF757575);
        return const Color(0xFF4682B4);
      case 'rain':
      return const Color(0xFF4682B4);
        //return const Color(0xFF87CEEB);
      case 'snow':
      //return const Color(0xFFB0C4DE);
        return const Color(0xFF4682B4);
      case 'thunderstorm':
      //return const Color(0xFF483D8B);
        return const Color(0xFF4682B4);
      default:
        return const Color(0xFF4682B4);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: _weatherData != null
                ? [
                    _getGradientColor(_weatherData!['weather'][0]['main']),
                    _getGradientColor(_weatherData!['weather'][0]['main'])
                        .withOpacity(0.7),
                  ]
                : [
                    const Color(0xFF87CEEB),
                    const Color(0xFF87CEEB).withOpacity(0.7),
                  ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Search Bar
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _cityController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: 'Search city...',
                            hintStyle:
                                TextStyle(color: Colors.white.withOpacity(0.7)),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          if (_cityController.text.isNotEmpty) {
                            _fetchWeather(_cityController.text);
                          }
                        },
                        icon: const Icon(Icons.search, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Weather Content
                Expanded(
                  child: _isLoading
                      ? const Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        )
                      : _error != null
                          ? Center(
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.error_outline,
                                      size: 60,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(height: 20),
                                    Text(
                                      _error!,
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 18,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 20),
                                    ElevatedButton(
                                      onPressed: _loadDefaultWeather,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            Colors.white.withOpacity(0.2),
                                        foregroundColor: Colors.white,
                                      ),
                                      child: const Text('Try Again'),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : _weatherData != null
                              ? SingleChildScrollView(
                                  child: _buildWeatherContent(),
                                )
                              : const Center(
                                  child: Text(
                                    'No weather data available',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 20),
        // Location Name
        Text(
          _weatherData!['name'],
          style: GoogleFonts.poppins(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 8),

        // Weather Description
        Text(
          _weatherData!['weather'][0]['description'].toUpperCase(),
          style: GoogleFonts.poppins(
            fontSize: 16,
            color: Colors.white.withOpacity(0.9),
            letterSpacing: 2,
          ),
        ),

        const SizedBox(height: 20),

        // Weather Icon
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(60),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Center(
            child: Image.network(
              _weatherService
                  .getWeatherIcon(_weatherData!['weather'][0]['icon']),
              width: 80,
              height: 80,
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Temperature
        Text(
          '${_weatherData!['main']['temp'].round()}°C',
          style: GoogleFonts.poppins(
            fontSize: 60,
            fontWeight: FontWeight.w300,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 20),

        // Additional Info
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildInfoCard(
                'Feels Like',
                '${_weatherData!['main']['feels_like'].round()}°C',
                Icons.thermostat,
              ),
              _buildInfoCard(
                'Humidity',
                '${_weatherData!['main']['humidity']}%',
                Icons.water_drop,
              ),
              _buildInfoCard(
                'Wind',
                '${_weatherData!['wind']['speed'].toStringAsFixed(1)} m/s',
                Icons.air,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 20),
        const SizedBox(height: 6),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 10,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ],
    );
  }
}
