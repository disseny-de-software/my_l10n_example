import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

// Unit preferences are separate from translated UI text.
// This demo uses market defaults; a real app should offer user preferences.
class MarketPresentation {
  final Locale locale;

  const MarketPresentation(this.locale);

  bool get isUs => locale.countryCode == 'US';

  String get carImage =>
      'assets/images/${isUs ? 'american_car' : 'german_car'}.jpg';

  String get speedSign => 'assets/icons/speed_${isUs ? 'us' : 'de'}.png';

  String date(DateTime value) =>
      DateFormat.yMd(locale.toString()).format(value);

  String time(DateTime value) => DateFormat.jm(locale.toString()).format(value);

  String distance(double km) => isUs
      ? '${(km / 1.609344).toStringAsFixed(1)} mi'
      : '${km.toStringAsFixed(0)} km';

  String temperature(double c) => isUs
      ? '${(c * 9 / 5 + 32).toStringAsFixed(0)} °F'
      : '${c.toStringAsFixed(0)} °C';

  String fuel(double litresPer100Km) => isUs
      ? '${(235.214583 / litresPer100Km).toStringAsFixed(0)} mpg (US)'
      : '${litresPer100Km.toStringAsFixed(1)} L/100 km';

  // Market-specific prices, not currency conversion.
  String price() => NumberFormat.simpleCurrency(
        locale: locale.toString(),
        name: isUs ? 'USD' : 'EUR',
      ).format(isUs ? 45.0 : 38.0);
}
