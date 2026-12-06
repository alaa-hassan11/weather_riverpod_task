import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';
import '../providers/weather_providers.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  IconData _weatherIcon(double temperature) {
    if (temperature >= 30) return Icons.wb_sunny_rounded;
    if (temperature <= 15) return Icons.ac_unit_rounded;
    return Icons.cloud_queue_rounded;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCity = ref.watch(selectedCityProvider);
    final weatherAsync = ref.watch(weatherProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Refresh weather',
            onPressed: () => ref.invalidate(weatherProvider),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Choose a city',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: City.all.map((city) {
                    return ChoiceChip(
                      label: Text(city.name),
                      selected: selectedCity.name == city.name,
                      onSelected: (_) => ref
                          .read(selectedCityProvider.notifier)
                          .selectCity(city),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 36),
                weatherAsync.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.all(32),
                    child: Column(
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text('Loading weather...'),
                      ],
                    ),
                  ),
                  error: (error, stackTrace) => Column(
                    children: [
                      const Icon(Icons.cloud_off, color: Colors.red, size: 56),
                      const SizedBox(height: 12),
                      Text(
                        'Could not load the weather. Please check your internet connection.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.red.shade700),
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: () => ref.invalidate(weatherProvider),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Try again'),
                      ),
                    ],
                  ),
                  data: (weather) => Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 28,
                      ),
                      child: Column(
                        children: [
                          Text(
                            selectedCity.name,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 20),
                          Icon(
                            _weatherIcon(weather.temperature),
                            size: 64,
                            color: Colors.orange,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${weather.temperature.toStringAsFixed(1)} °C',
                            style: Theme.of(context)
                                .textTheme
                                .displayMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.air),
                              const SizedBox(width: 8),
                              Text(
                                'Wind speed: ${weather.windSpeed.toStringAsFixed(1)} km/h',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ],
                      ),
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
}
