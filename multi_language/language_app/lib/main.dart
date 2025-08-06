import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:language_app/localization/locales.dart';


void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale _locale = const Locale('en');

  void _toggleLanguage() {
    setState(() {
      _locale = _locale.languageCode == 'en'
          ? const Locale('si')
          : const Locale('en');
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
        Locale('si'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,  
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: HomeScreen(onToggleLang: _toggleLanguage),
      theme: ThemeData(fontFamily: 'NotoSansSinhala'), // Optional for Sinhala font
    );
  }
}

class HomeScreen extends StatelessWidget {
  final VoidCallback onToggleLang;

  const HomeScreen({required this.onToggleLang, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(loc.translate('title'))),
      body: Center(
        child: Text(loc.translate('greeting'), style: const TextStyle(fontSize: 24)),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onToggleLang,
        child: const Icon(Icons.language),
      ),
    );
  }
}
