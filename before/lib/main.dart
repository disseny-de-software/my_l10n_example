import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() => runApp(const CarShareApp());

const distanceKm = 20.0;
const temperatureC = 20.0;
const fuelLitresPer100Km = 6.7;
final pickupTime = DateTime(2026, 12, 14, 15, 30);
const priceEur = 38.0;

class CarShareApp extends StatefulWidget {
  const CarShareApp({super.key});

  @override
  State<CarShareApp> createState() => _CarShareAppState();
}

class _CarShareAppState extends State<CarShareApp> {
  bool us = true;

  double _kmsToMiles(km) => km / 1.609344;

  double _celsiusToFarenheit(celsius) => celsius * 9.0 / 5.0 + 32.0;

  double _litersPer100KmToMilesPerGallon(liters) => 235.214583 / liters;

  double _EurToUsd(euros) => euros * 1.10;

  @override
  Widget build(BuildContext context) {
    final locale = us ? 'en_US' : 'de_DE';
    final date = DateFormat.yMd(locale).format(pickupTime);
    final time = DateFormat.jm(locale).format(pickupTime);
    final distance = us
        ? '${_kmsToMiles(distanceKm).toStringAsFixed(1)} mi'
        : '${distanceKm.toStringAsFixed(0)} km';
    final temp = us
        ? '${_celsiusToFarenheit(temperatureC).toStringAsFixed(0)} °F'
        : '${temperatureC.toStringAsFixed(0)} °C';
    final consumption = us
        ? '${_litersPer100KmToMilesPerGallon(fuelLitresPer100Km).toStringAsFixed(0)} mpg (US)'
        : '${fuelLitresPer100Km.toStringAsFixed(1)} L/100 km';
    final price =
        NumberFormat.simpleCurrency(locale: locale, name: us ? 'USD' : 'EUR')
            .format(us ? _EurToUsd(priceEur) : priceEur);
    return MaterialApp(
      locale: Locale(us ? 'en' : 'de', us ? 'US' : 'DE'),
      supportedLocales: const [Locale('en', 'US'), Locale('de', 'DE')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      home: Scaffold(
        appBar:
            AppBar(title: Text(us ? 'Your reservation' : 'Ihre Reservierung')),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: true, label: Text('US')),
              ButtonSegment(value: false, label: Text('DE'))
            ],
            selected: {us},
            onSelectionChanged: (v) => setState(() => us = v.first),
          ),
          const SizedBox(height: 18),
          Image.asset(
              us
                  ? 'assets/images/american_car.jpg'
                  : 'assets/images/german_car.jpg',
              height: 150),
          const SizedBox(height: 12),
          Text(us ? 'Ford Mustang' : 'VW Golf',
              style: Theme.of(context).textTheme.titleLarge),
          Text('$date • $time'),
          const Divider(),
          ListTile(
              leading: const Icon(Icons.route),
              title: Text(us ? 'Distance' : 'Entfernung'),
              subtitle: Text(distance)),
          ListTile(
              leading: const Icon(Icons.thermostat),
              title: Text(us ? 'Temperature' : 'Temperatur'),
              subtitle: Text(temp)),
          ListTile(
              leading: const Icon(Icons.local_gas_station),
              title: Text(us ? 'Fuel consumption' : 'Kraftstoffverbrauch'),
              subtitle: Text(consumption)),
          ListTile(
              leading: const Icon(Icons.payments),
              title: Text(us ? 'Price' : 'Preis'),
              subtitle: Text(price)),
          ListTile(
              leading: Image.asset(
                  us
                      ? 'assets/icons/speed_us.png'
                      : 'assets/icons/speed_de.png',
                  width: 40),
              title: Text(
                  us ? 'Local speed-limit sign' : 'Lokales Tempolimitschild')),
          const SizedBox(height: 12),
          ElevatedButton(
              onPressed: () {},
              child:
                  Text(us ? 'Confirm reservation' : 'Reservierung bestätigen')),
        ]),
      ),
    );
  }
}
