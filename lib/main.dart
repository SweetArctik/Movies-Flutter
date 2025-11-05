import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';
import 'screens/detail_screen.dart';
import 'models/movie.dart';

void main() {
  runApp(const MoviesApp());
}

class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(brightness: Brightness.light);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Top Movies',
      theme: base.copyWith(
        colorScheme: const ColorScheme.light(
          primary: Color(0xFFFF4D7E),
          secondary: Color(0xFF2E2E2E),
          surface: Colors.white,
          background: Color(0xFFF7D9E3),
        ),
        textTheme: GoogleFonts.poppinsTextTheme(base.textTheme),
        scaffoldBackgroundColor: const Color(0xFFF7D9E3),
        appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0),
      ),
      routes: {
        '/': (_) => const HomeScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == DetailScreen.routeName) {
          final movie = settings.arguments as Movie;
          return MaterialPageRoute(builder: (_) => DetailScreen(movie: movie));
        }
        return null;
      },
    );
  }
}
