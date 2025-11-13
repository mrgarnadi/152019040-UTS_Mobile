// --- weather_page.dart ---

// Imports Wajib
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'const.dart'; // Import API Key dari file const.dart

// ----------------------------------------------------
// 2. Model Data untuk Cuaca
// ----------------------------------------------------
class Weather {
  final String cityName;
  final double temperature; 
  final String condition;
  final String description;
  final String iconCode;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.condition,
    required this.description,
    required this.iconCode,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['name'],
      // Konversi Kelvin ke Celcius
      temperature: (json['main']['temp'].toDouble() - 273.15), 
      condition: json['weather'][0]['main'],
      description: json['weather'][0]['description'],
      iconCode: json['weather'][0]['icon'],
    );
  }

  String get iconUrl => 'https://openweathermap.org/img/wn/$iconCode@4x.png';
}

// ----------------------------------------------------
// 3. Service untuk Mengambil Data API
// ----------------------------------------------------
class WeatherService {
  static const String _baseUrl =
      "https://api.openweathermap.org/data/2.5/weather";

  Future<Weather> fetchWeather(String cityName) async {
    // PERBAIKAN LOGIKA: Cek apakah placeholder API Key masih digunakan
    if (OPENWEATHER_API_KEY == "MASUKKAN_API_KEY_ANDA_DISINI") {
      throw Exception(
          'API Key belum diganti. Silakan ganti di const.dart.');
    }

    // Menggunakan OPENWEATHER_API_KEY yang diimpor dari const.dart
    final String url = '$_baseUrl?q=$cityName&appid=$OPENWEATHER_API_KEY';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return Weather.fromJson(json);
      } else {
        throw Exception(
            'Kota tidak ditemukan (Error ${response.statusCode})');
      }
    } catch (e) {
      // Pastikan error koneksi juga ditangkap
      throw Exception('Gagal memuat data cuaca: $e');
    }
  }
}

// ----------------------------------------------------
// 4. Weather Page (UI Utama)
// ----------------------------------------------------
class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _cityController = TextEditingController();

  Weather? _weather;
  bool _isLoading = false;
  String? _errorMessage;

  void _fetchWeather() async {
    if (_cityController.text.isEmpty) {
      setState(() {
        // PERBAIKAN LOGIKA: Pesan error yang benar jika input kosong
        _errorMessage = "Silakan masukkan nama kota"; 
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _weather = null;
    });

    try {
      final weather = await _weatherService.fetchWeather(_cityController.text);
      setState(() {
        _weather = weather;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceFirst("Exception: ", "");
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cek Cuaca (OpenWeather)'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSearchInput(),
              const SizedBox(height: 25),
              _buildWeatherDisplay(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchInput() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _cityController,
            decoration: InputDecoration(
              labelText: 'Masukkan Nama Kota',
              hintText: 'Contoh: Jakarta',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: const Color.fromARGB(255, 247, 245, 245),
            ),
            onSubmitted: (_) => _fetchWeather(),
          ),
        ),
        const SizedBox(width: 10),
        IconButton(
          icon: const Icon(Icons.search, size: 30),
          style: IconButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: _fetchWeather,
        ),
      ],
    );
  }

  Widget _buildWeatherDisplay() {
    if (_isLoading) {
      return const Center(
        heightFactor: 5,
        child: CircularProgressIndicator(),
      );
    }

    if (_errorMessage != null) {
      return Center(
        heightFactor: 5,
        child: Text(
          _errorMessage!,
          style: const TextStyle(color: Colors.redAccent, fontSize: 16),
          textAlign: TextAlign.center,
        ),
      );
    }

    if (_weather == null) {
      return const Center(
        heightFactor: 5,
        child: Text(
          'Belum ada data. Silakan cari kota Anda.',
          style: TextStyle(fontSize: 16, color: Colors.grey),
          textAlign: TextAlign.center,
        ),
      );
    }

    // --- Tampilan Data Cuaca Jika Sukses ---
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        children: [
          Text(
            _weather!.cityName,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 15),
          Image.network(
            _weather!.iconUrl,
            width: 150,
            height: 150,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const SizedBox(
                width: 150,
                height: 150,
                child: Center(child: CircularProgressIndicator()),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.error_outline, size: 150, color: Colors.grey);
            },
          ),
          const SizedBox(height: 15),
          Text(
            // Format suhu menjadi 1 angka di belakang koma
            '${_weather!.temperature.toStringAsFixed(1)}°C',
            style: const TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.w200,
              color: Colors.white,
            ),
          ),
          Text(
            _weather!.condition,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            _weather!.description,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}