import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final appLocaleProvider = StateProvider<Locale>((ref) => const Locale('vi'));

class AppStrings {
  const AppStrings(this.locale);

  final Locale locale;

  static const supportedLocales = [Locale('vi'), Locale('en')];

  static const _values = <String, Map<String, String>>{
    'vi': {
      'appTitle': 'AI Fitness Coach',
      'home': 'Trang chu',
      'workout': 'Tap luyen',
      'nutrition': 'Dinh duong',
      'progress': 'Tien do',
      'profile': 'Ca nhan',
      'coach': 'Tro ly AI',
      'todayPlan': 'Ke hoach hom nay',
      'quickStart': 'Bat dau buoi tap',
      'calories': 'Calo hom nay',
      'streak': 'Chuoi ngay tap',
      'scanMeal': 'Quet bua an',
      'cameraCoach': 'Huong dan qua camera',
      'comingSoon': 'Tinh nang dang duoc phat trien',
      'toggleLanguage': 'Doi ngon ngu',
      'welcome': 'Tuong lai Fitness Viet Nam',
      'subtitle': 'PT ao cho moi nha, san sang 24/7',
    },
    'en': {
      'appTitle': 'AI Fitness Coach',
      'home': 'Home',
      'workout': 'Workout',
      'nutrition': 'Nutrition',
      'progress': 'Progress',
      'profile': 'Profile',
      'coach': 'AI Coach',
      'todayPlan': 'Today plan',
      'quickStart': 'Start workout',
      'calories': 'Calories today',
      'streak': 'Current streak',
      'scanMeal': 'Scan meal',
      'cameraCoach': 'Camera form coaching',
      'comingSoon': 'Feature is under active development',
      'toggleLanguage': 'Switch language',
      'welcome': 'Vietnam AI Fitness Revolution',
      'subtitle': 'Your always-on coach, available 24/7',
    },
  };

  String get _lang => _values.containsKey(locale.languageCode) ? locale.languageCode : 'en';

  String t(String key) => _values[_lang]?[key] ?? key;

  static AppStrings of(BuildContext context) {
    return Localizations.of<AppStrings>(context, AppStrings) ??
        const AppStrings(Locale('en'));
  }
}

class AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const AppStringsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppStrings.supportedLocales
        .map((item) => item.languageCode)
        .contains(locale.languageCode);
  }

  @override
  Future<AppStrings> load(Locale locale) async {
    return AppStrings(locale);
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppStrings> old) => false;
}
