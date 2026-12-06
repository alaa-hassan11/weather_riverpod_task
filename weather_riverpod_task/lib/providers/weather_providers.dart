import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';
import '../models/weather.dart';
import '../repo/weather_repo.dart';

final dioProvider = Provider<Dio>((ref) => Dio());

final weatherRepoProvider = Provider<WeatherRepo>((ref) {
  return WeatherRepo(ref.watch(dioProvider));
});

class CityNotifier extends Notifier<City> {
  @override
  City build() => City.cairo;

  void selectCity(City city) {
    state = city;
  }
}

final selectedCityProvider = NotifierProvider<CityNotifier, City>(
  CityNotifier.new,
);

final weatherProvider = FutureProvider<Weather>((ref) async {
  final city = ref.watch(selectedCityProvider);
  final repository = ref.watch(weatherRepoProvider);
  return repository.getWeather(city.latitude, city.longitude);
});
