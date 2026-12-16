import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

// Unit preferences are separate from translated UI text.
// This demo uses market defaults; a real app should offer user preferences.
class MarketPresentation {
  final Locale locale;

  const MarketPresentation(this.locale);

  double _kmsToMiles(km) => km / 1.609344;

  double _celsiusToFarenheit(celsius) => celsius * 9.0 / 5.0 + 32.0;

  double _litersPer100KmToMilesPerGallon(liters) => 235.214583 / liters;

  double _EurToUsd(euros) => euros * 1.10;

  bool get isUs => locale.countryCode == 'US';

  String get carImage =>
      'assets/images/${isUs ? 'american_car' : 'german_car'}.jpg';

  String get speedSign => 'assets/icons/speed_${isUs ? 'us' : 'de'}.png';

  String date(DateTime value) =>
      DateFormat.yMd(locale.toString()).format(value);

  String time(DateTime value) => DateFormat.jm(locale.toString()).format(value);

  String distance(double km) => isUs
      ? '${_kmsToMiles(km).toStringAsFixed(1)} mi'
      : '${km.toStringAsFixed(0)} km';

  String temperature(double celsius) => isUs
      ? '${_celsiusToFarenheit(celsius).toStringAsFixed(0)} °F'
      : '${celsius.toStringAsFixed(0)} °C';

  String fuel(double litresPer100Km) => isUs
      ? '${_litersPer100KmToMilesPerGallon(litresPer100Km).toStringAsFixed(0)} mpg (US)'
      : '${litresPer100Km.toStringAsFixed(1)} L/100 km';

  String price(euros) => NumberFormat.simpleCurrency(
        locale: locale.toString(),
        name: isUs ? 'USD' : 'EUR',
      ).format(isUs ? _EurToUsd(euros) : euros);
}
