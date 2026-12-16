import 'package:flutter/material.dart';

//import 'package:material_ui/material_ui.dart';
import 'l10n/app_localizations.dart';
import 'market_presentation.dart';

void main() => runApp(const CarShareApp());

const distanceKm = 20.0;
const temperatureC = 20.0;
const fuelLitresPer100Km = 6.7;
final pickupTime = DateTime(2026, 12, 14, 15, 30);
// These are market-specific example prices, NOT currency conversions.
const priceUsd = 45.0;
const priceEur = 38.0;

class CarShareApp extends StatefulWidget {
  const CarShareApp({super.key});

  @override
  State<CarShareApp> createState() => _CarShareAppState();
}

class _CarShareAppState extends State<CarShareApp> {
  Locale selectedLocale = const Locale('en', 'US');

  @override
  Widget build(BuildContext context) => MaterialApp(
        locale: selectedLocale,
        supportedLocales: const [Locale('en', 'US'), Locale('de', 'DE')],
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(builder: (context) {
          final l10n = AppLocalizations.of(context)!;
          final market = MarketPresentation(selectedLocale);
          return Scaffold(
            appBar: AppBar(title: Text(l10n.title)),
            body: ListView(padding: const EdgeInsets.all(20), children: [
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'US', label: Text('US')),
                  ButtonSegment(value: 'DE', label: Text('DE'))
                ],
                selected: {selectedLocale.countryCode ?? 'US'},
                onSelectionChanged: (v) => setState(() {
                  selectedLocale = v.first == 'US'
                      ? const Locale('en', 'US')
                      : const Locale('de', 'DE');
                }),
              ),
              const SizedBox(height: 18),
              Image.asset(market.carImage, height: 150),
              const SizedBox(height: 12),
              Text(l10n.pickup, style: Theme.of(context).textTheme.titleLarge),
              Text('${market.date(pickupTime)} • ${market.time(pickupTime)}'),
              const Divider(),
              ListTile(
                  leading: const Icon(Icons.route),
                  title: Text(l10n.distance),
                  subtitle: Text(market.distance(distanceKm))),
              ListTile(
                  leading: const Icon(Icons.thermostat),
                  title: Text(l10n.temperature),
                  subtitle: Text(market.temperature(temperatureC))),
              ListTile(
                  leading: const Icon(Icons.local_gas_station),
                  title: Text(l10n.consumption),
                  subtitle: Text(market.fuel(fuelLitresPer100Km))),
              ListTile(
                  leading: const Icon(Icons.payments),
                  title: Text(l10n.price),
                  subtitle: Text(market.price())),
              ListTile(
                  leading: Image.asset(market.speedSign, width: 40),
                  title: Text(l10n.speedSign)),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: () {}, child: Text(l10n.confirm)),
            ]),
          );
        }),
      );
}
