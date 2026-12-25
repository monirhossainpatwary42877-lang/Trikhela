import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

final ValueNotifier<String> appLang = ValueNotifier('bn');

const Map<String, Map<String, String>> _text = {
  'bn': {
    'tagline': 'তিনটি খেলা, অফুরন্ত আনন্দ',
    'ludo': 'লুডু',
    'ludoDesc': 'ছক্কা চালুন, ঘুঁটি ঘরে তুলুন',
    'carrom': 'ক্যারম',
    'carromDesc': 'নিশানা করুন, গুটি পকেটে ফেলুন',
    'spy': 'গুপ্তচর কে?',
    'spyDesc': 'প্রশ্ন করুন, গুপ্তচর ধরুন',
    'players24': '২-৪ জন',
    'players312': '৩-১২ জন',
    'soon': 'খুব শিগগিরই আসছে!',
    'langButton': 'English',
  },
  'en': {
    'tagline': 'Three games, endless fun',
    'ludo': 'Ludo',
    'ludoDesc': 'Roll the dice, bring your tokens home',
    'carrom': 'Carrom',
    'carromDesc': 'Aim, strike and pocket the coins',
    'spy': "Who's the Spy",
    'spyDesc': 'Ask questions, catch the spy',
    'players24': '2-4 players',
    'players312': '3-12 players',
    'soon': 'Coming soon!',
    'langButton': 'বাংলা',
  },
};

String tr(String key) => _text[appLang.value]?[key] ?? key;

Future<void> loadLang() async {
  final prefs = await SharedPreferences.getInstance();
  appLang.value = prefs.getString('lang') ?? 'bn';
}

Future<void> toggleLang() async {
  appLang.value = appLang.value == 'bn' ? 'en' : 'bn';
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('lang', appLang.value);
}
