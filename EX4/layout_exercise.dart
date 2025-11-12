import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        body: SafeArea(
          child: Column(
            children: [
              // Top blue bar with menu icon
              Container(
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFF64B5F6),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Icon(
                      Icons.menu,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Weather cards list
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ListView(
                    children: const [
                      WeatherCard(
                        city: 'PhnomPenh',
                        minTemp: '10.0°C',
                        maxTemp: '30.0°C',
                        currentTemp: '12.2°C',
                        weatherImage: 'assets/images/cloudy.png',
                        gradientColors: [
                          Color(0xFFBA68C8),
                          Color(0xFF9575CD),
                        ],
                      ),
                      SizedBox(height: 20),
                      WeatherCard(
                        city: 'Paris',
                        minTemp: '10.0°C',
                        maxTemp: '40.0°C',
                        currentTemp: '22.2°C',
                        weatherImage: 'assets/images/sunnyCloudy.png',
                        gradientColors: [
                          Color(0xFF4DD0E1),
                          Color(0xFF26C6DA),
                        ],
                      ),
                      SizedBox(height: 20),
                      WeatherCard(
                        city: 'Rome',
                        minTemp: '10.0°C',
                        maxTemp: '40.0°C',
                        currentTemp: '45.2°C',
                        weatherImage: 'assets/images/sunny.png',
                        gradientColors: [
                          Color(0xFFEC407A),
                          Color(0xFFE91E63),
                        ],
                      ),
                      SizedBox(height: 20),
                      WeatherCard(
                        city: 'Toulouse',
                        minTemp: '10.0°C',
                        maxTemp: '40.0°C',
                        currentTemp: '45.2°C',
                        weatherImage: 'assets/images/veryCloudy.png',
                        gradientColors: [
                          Color(0xFFFFB74D),
                          Color(0xFFFFA726),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WeatherCard extends StatelessWidget {
  final String city;
  final String minTemp;
  final String maxTemp;
  final String currentTemp;
  final String weatherImage;
  final List<Color> gradientColors;

  const WeatherCard({
    super.key,
    required this.city,
    required this.minTemp,
    required this.maxTemp,
    required this.currentTemp,
    required this.weatherImage,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return PhysicalModel(
      color: Colors.transparent,
      elevation: 8,
      borderRadius: BorderRadius.circular(20),
      shadowColor: gradientColors[1].withOpacity(0.5),
      child: Container(
        height: 110,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          children: [
            // Single decorative circle at the end
            Positioned(
              right: -40,
              bottom: -40,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.15),
                ),
              ),
            ),
            // Main content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Weather icon container
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(10),
                    child: Image.asset(
                      weatherImage,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 16),
                  // City and temperature info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          city,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Min $minTemp',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Max $maxTemp',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Current temperature
                  Text(
                    currentTemp,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
