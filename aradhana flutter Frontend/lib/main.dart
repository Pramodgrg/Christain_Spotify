import 'package:aradhana/pages/home_page.dart';
import 'package:aradhana/provider/theme_provider.dart';
import 'package:aradhana/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Theme Demo',
      theme: lightTheme().copyWith(
        textTheme: GoogleFonts.rubikTextTheme(Theme.of(context).textTheme),
      ),
      darkTheme: darkTheme().copyWith(
        textTheme: GoogleFonts.rubikTextTheme(Theme.of(context).textTheme),
      ),
      themeMode: themeProvider.themeMode,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
      routes: {'/home': (context) => const Homepage()},
    );
  }
}
