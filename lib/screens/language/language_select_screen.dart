import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../l10n/l10n.dart';
import '../../providers/locale_provider.dart';
import '../onboarding/onboarding_screen.dart';

/// Sprachwahl beim allerersten Start (vor dem Onboarding): Der Nutzer wählt
/// seine Sprache; die App stellt sich sofort um (auch dieser Screen), „Weiter“
/// führt zum Onboarding. Die Überschrift ist bewusst in allen Sprachen
/// gleichzeitig sichtbar, damit sie jeder versteht. Als Vorauswahl dient die
/// Gerätesprache, sofern die App sie unterstützt.
class LanguageSelectScreen extends ConsumerStatefulWidget {
  const LanguageSelectScreen({super.key});

  @override
  ConsumerState<LanguageSelectScreen> createState() =>
      _LanguageSelectScreenState();
}

class _LanguageSelectScreenState extends ConsumerState<LanguageSelectScreen> {
  static const List<MapEntry<Locale, String>> _options = [
    MapEntry(Locale('de'), 'Deutsch'),
    MapEntry(Locale('en'), 'English'),
    MapEntry(Locale('fr'), 'Français'),
    MapEntry(Locale('ar'), 'العربية'),
  ];

  static const List<String> _headings = [
    'Wähle deine Sprache',
    'Choose your language',
    'Choisissez votre langue',
    'اختر لغتك',
  ];

  @override
  void initState() {
    super.initState();
    // Gerätesprache vorauswählen, wenn unterstützt (nur beim Erststart).
    final device = ui.PlatformDispatcher.instance.locale.languageCode;
    if (_options.any((o) => o.key.languageCode == device)) {
      Future.microtask(
        () => ref.read(localeProvider.notifier).setLocale(Locale(device)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final active = ref.watch(localeProvider);
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          children: [
            Center(
              child: Image.asset('assets/branding/jumla_logo.png', width: 100),
            ),
            const SizedBox(height: 24),
            for (final h in _headings)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  h,
                  textAlign: TextAlign.center,
                  style: AppTheme.headingStyle(fontSize: 18),
                ),
              ),
            const SizedBox(height: 24),
            for (final option in _options)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  decoration: AppTheme.cardDecoration(
                    color: AppColors.surfaceElevated,
                    borderColor:
                        active.languageCode == option.key.languageCode
                        ? AppColors.gold
                        : AppColors.primary.withValues(alpha: 0.35),
                  ),
                  child: ListTile(
                    leading: Icon(
                      Icons.language,
                      color: active.languageCode == option.key.languageCode
                          ? AppColors.gold
                          : AppColors.textSecondary,
                    ),
                    title: Text(
                      option.value,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight:
                            active.languageCode == option.key.languageCode
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    trailing: active.languageCode == option.key.languageCode
                        ? const Icon(Icons.check, color: AppColors.gold)
                        : null,
                    onTap: () => ref
                        .read(localeProvider.notifier)
                        .setLocale(option.key),
                  ),
                ),
              ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const OnboardingScreen()),
              ),
              child: Text(context.l10n.continueButton),
            ),
          ],
        ),
      ),
    );
  }
}
