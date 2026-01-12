class Weather {
  final String city;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;

  Weather ({
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
});

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      city: json['name'] ?? 'Unknown',
      // The '?' ensures that if 'main' is null, it doesn't try to read 'temp'
      temperature: (json['main']?['temp'] ?? 0).toDouble(),
      description: (json['weather'] != null && json['weather'].isNotEmpty)
          ? json['weather'][0]['main'] ?? 'Unknown'
          : 'Unknown',
      humidity: json['main']?['humidity'] ?? 0,
      // The '?' prevents the []("speed") error if 'wind' is missing
      windSpeed: (json['wind']?['speed'] ?? 0).toDouble(),
    );
  }


}