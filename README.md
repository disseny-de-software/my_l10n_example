# Car-sharing localization: before vs after

Two equivalent Flutter teaching projects, both supporting English (US) and German (Germany).

- `before/`: deliberate anti-pattern. Inline `us ? ... : ...` conditions for every localized label, asset and measurement.
- `after/`: Flutter official `gen-l10n` + ARB for strings; `MarketPresentation` for formatting, units, and asset selection.

## Run
Install a current Flutter SDK. In each project directory:

```sh
flutter create --platforms=android,ios,web .
flutter pub get
flutter run
```

For `after/`, `flutter gen-l10n` is also supported and normally invoked by the build.

## Compare in class
1. Find all `us ? ... : ...` branches in `before/lib/main.dart`.
2. Add Catalan to the first app: how many locations must change?
3. Compare `after/lib/l10n/app_en.arb` and `app_de.arb`.
4. Observe that images, signs and unit conversions still require policy logic, but not inline UI conditionals.
5. Discuss why unit preferences and locale must be decoupled in production.

## Important scope
- Car panels are **schematic illustrations**, not photographs or verified market-specific vehicle models.
- Speed signs are simplified teaching icons, not legal road-sign reproductions.
- Market-specific prices ($45, €38) are illustrative, not currency conversions.
- Buttons are UI demonstrations; confirmation has no backend action.
- A production app should use an explicit measurement preference, currency/market selection, localized accessibility text, and appropriate formatting/rounding.
- Visual in this file was generated with Microsoft Copilot. (The car panels and road-sign icons are illustrative assets prepared for this teaching sample.)

Reference: https://docs.flutter.dev/ui/internationalization
