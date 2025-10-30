import 'dart:convert';
import 'dart:ui';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:weather_app/weather_forecast_details.dart';
import 'package:weather_app/additional_info.dart';
import 'package:weather_app/city_searchbar.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/secrets.dart';
import 'package:intl/intl.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  late Future<Map<String, dynamic>> weather;
  String currentCity = 'Sweden'; // Default city
  
  @override
  void initState() {
    super.initState();
    weather = getCurrentWeather();
  }

  Future<Map<String, dynamic>> getCurrentWeather({String? cityName}) async {
    try {
      String city = cityName ?? currentCity;
      
      // Add timeout to catch network issues faster
      final res = await http.get(
        Uri.parse(
          'https://api.openweathermap.org/data/2.5/forecast?q=$city&APPID=$openWeatherAPIKey',
        ),
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw 'Connection timeout. Please check your internet connection.';
        },
      );

      final data = jsonDecode(res.body);

      if (data['cod'] != '200') {
        if (data['cod'] == '404') {
          throw 'City "$city" not found. Please check the spelling.';
        }
        throw 'Error: ${data['message'] ?? 'Something went wrong'}';
      }
      return data;
    } on SocketException {
      throw 'No internet connection. Please check your network settings.';
    } on HttpException {
      throw 'Could not reach the weather service. Please try again later.';
    } on FormatException {
      throw 'Invalid response from server. Please try again.';
    } catch (e) {
      if (e is String) {
        throw e;
      }
      throw 'An unexpected error occurred: ${e.toString()}';
    }
  }

  void _searchCity(String city) {
    setState(() {
      currentCity = city;
      weather = getCurrentWeather(cityName: city);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Weather App',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                weather = getCurrentWeather();
              });
            },
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: FutureBuilder(
        future: weather,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  CircularProgressIndicator.adaptive(),
                  SizedBox(height: 16),
                  Text('Loading weather data...'),
                ],
              ),
            );
          }
          
          if (snapshot.hasError) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  CitySearchBar(onCitySubmitted: _searchCity),
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.cloud_off,
                          size: 80,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Oops!',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          snapshot.error.toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton.icon(
                          onPressed: () {
                            setState(() {
                              weather = getCurrentWeather();
                            });
                          },
                          icon: const Icon(Icons.refresh),
                          label: const Text('Try Again'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              currentCity = 'London';
                              weather = getCurrentWeather(cityName: 'London');
                            });
                          },
                          child: const Text('Try with London'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          final data = snapshot.data!;
          final currentWeatherData = data['list'][0];
          final currentTemp = (currentWeatherData['main']['temp'] - 273.15).toStringAsFixed(1);
          final currentSky = currentWeatherData['weather'][0]['main'];
          final currentPressure = currentWeatherData['main']['pressure'];
          final currentWindSpeed = currentWeatherData['wind']['speed'];
          final currentHumidity = currentWeatherData['main']['humidity'];

          return SingleChildScrollView(
            child: Column(
              children: [
                // Search Bar
                CitySearchBar(onCitySubmitted: _searchCity),
                
                // Weather Content
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // City Name Display
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.location_on, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              currentCity,
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      
                      //main card
                      SizedBox(
                        width: double.infinity,
                        child: Card(
                          color: const Color.fromARGB(255, 45, 40, 50),
                          elevation: 6,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          borderOnForeground: true,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  children: [
                                    Text(
                                      '$currentTemp°C',
                                      style: TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 16),
                                    Icon(
                                      currentSky == 'Clouds' || currentSky == 'Rain'
                                          ? Icons.cloud
                                          : Icons.sunny,
                                      size: 64,
                                    ),
                                    SizedBox(height: 16),
                                    Text(
                                      '$currentSky',
                                      style: TextStyle(fontSize: 20),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      //Weather forecast cards
                      const Text(
                        'Hourly Forecast',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      
                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          itemCount: 5,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            final hourlyForecast = data['list'][index + 1];
                            final hourlySky =
                                data['list'][index + 1]['weather'][0]['main'];
                            final hourlyTemp =
                                (hourlyForecast['main']['temp'] - 273.15).toStringAsFixed(1);
                            final time = DateTime.parse(hourlyForecast['dt_txt']);
                            return HourlyForecastItem(
                              time: DateFormat.j().format(time),
                              icon:
                                  hourlySky == 'Clouds' || hourlySky == 'Rain'
                                      ? Icons.cloud
                                      : Icons.sunny,
                              temp: '$hourlyTemp°C',
                            );
                          },
                        ),
                      ),
                      
                      //additional weather info
                      SizedBox(height: 20),
                      const Text(
                        'Additional Information',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          AdditionalInfo(
                            icon: Icons.water_drop,
                            label: 'Humidity',
                            value: currentHumidity.toString(),
                          ),
                          AdditionalInfo(
                            icon: Icons.air,
                            label: 'Wind Speed',
                            value: currentWindSpeed.toString(),
                          ),
                          AdditionalInfo(
                            icon: Icons.beach_access,
                            label: 'Pressure',
                            value: currentPressure.toString(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20), // Extra padding at bottom
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}