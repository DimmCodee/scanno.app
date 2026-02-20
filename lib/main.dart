import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'views/landing_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const ScaroApp(),
    ),
  );
}

class ScaroApp extends StatelessWidget {
  const ScaroApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return MaterialApp(
      title: 'Scaro',
      debugShowCheckedModeBanner: false,
      theme: themeProvider.currentTheme,
      home: const LandingPage(),
    );
  }
}

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  ThemeData get currentTheme => _isDarkMode ? _darkTheme : _lightTheme;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  // --- Modern Elegant Blue (Dark) ---
static final ThemeData _darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF0F172A), // Dark Navy
  primaryColor: const Color(0xFF3B82F6), // Bright Blue
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF3B82F6),
    secondary: Color(0xFF2563EB),
    onSurface: Colors.white,
    surface: Color(0xFF0F172A),
    error: Color(0xFFFF5252),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF0F172A),
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
    iconTheme: IconThemeData(color: Colors.white),
  ),
  cardTheme: CardThemeData(
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
      side: const BorderSide(color: Color(0xFF1E293B), width: 1),
    ),
    color: const Color(0xFF1E293B),
  ),
  textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme).apply(
    bodyColor: Colors.white,
    displayColor: Colors.white,
  ),
  iconTheme: const IconThemeData(color: Color(0xFF3B82F6)),
);

// --- Modern Elegant Blue (Light) ---
static final ThemeData _lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  scaffoldBackgroundColor: const Color(0xFFF4F8FF), // Soft Blue Background
  primaryColor: const Color(0xFF2563EB), // Modern Blue
  colorScheme: const ColorScheme.light(
    primary: Color(0xFF2563EB), // Main Blue
    secondary: Color(0xFF1D4ED8), // Darker Blue
    onSurface: Color(0xFF1E293B), // Dark Slate
    surface: Color(0xFFF4F8FF),
    error: Color(0xFFFF5252),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFF4F8FF),
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Color(0xFF2563EB),
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
    iconTheme: IconThemeData(color: Color(0xFF2563EB)),
  ),
  cardTheme: CardThemeData(
    elevation: 6,
    shadowColor: Colors.blue.withValues(alpha: 0.15),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
    ),
    color: Colors.white,
  ),
  textTheme: GoogleFonts.outfitTextTheme().apply(
    bodyColor: const Color(0xFF1E293B),
    displayColor: const Color(0xFF1E293B),
  ),
  iconTheme: const IconThemeData(color: Color(0xFF2563EB)),
);

}