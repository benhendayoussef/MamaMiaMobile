import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart'; // Ajout de cet import
import 'package:mama_mia/routes/AppRoutes.dart';
import 'package:provider/provider.dart';
import 'package:mama_mia/l10n/app_localizations.dart';


import 'core/viewModel/LanguagesViewModel.dart';
import 'feature/authentification/viewModel/loginViewModel.dart';

void main() {
  runApp(
      MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => LoginViewModel()),
            ChangeNotifierProvider(create: (_) => LanguagesViewModel())
          ],
          child: const MyApp()
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LanguagesViewModel>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mama Mia',
      locale: provider.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      theme: ThemeData(
        fontFamily: 'Fredoka',
        scaffoldBackgroundColor: Colors.white,

        colorScheme: const ColorScheme.light(
          primary: Color(0xFFE30613), // Strong red (logo text/border)
          onPrimary: Colors.white,
          secondary: Color(0xFFFFD400), // Yellow accent (wheat)
          onSecondary: Colors.black,
          background: Colors.white,
          onBackground: Colors.black,
          surface: Color(0xFFFFF5F5), // soft light red/white surface
          onSurface: Colors.black,
          tertiary: Color(0xFFD32F2F), // darker red accent
          onTertiary: Colors.white,
          error: Colors.red,
          onError: Colors.white,
          surfaceTint: Colors.green
        ),
        useMaterial3: true,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 20.0, color: Colors.black),
          bodyMedium: TextStyle(fontSize: 16.0, color: Colors.black87),
          bodySmall: TextStyle(fontSize: 14.0, color: Colors.black54),
          titleLarge: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold, color: Colors.black),
          titleMedium: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.black),
          titleSmall: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold, color: Colors.black),
          headlineMedium: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w500, color: Colors.black),
        ),
      ),

      darkTheme: ThemeData(
        fontFamily: 'Fredoka',
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE30613), // Red still strong in dark mode
          onPrimary: Colors.white,
          secondary: Color(0xFFFFD400), // Yellow accent
          onSecondary: Colors.black,
          background: Color(0xFF121212),
          onBackground: Colors.white,
          surface: Color(0xFF1E1E1E),
          onSurface: Colors.white,
          tertiary: Color(0xFFD32F2F),
          onTertiary: Colors.white,
          error: Colors.red,
          onError: Colors.white,
          surfaceTint: Colors.green
        ),
        useMaterial3: true,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 20.0, color: Colors.white),
          bodyMedium: TextStyle(fontSize: 16.0, color: Colors.white70),
          bodySmall: TextStyle(fontSize: 14.0, color: Colors.white54),
          titleLarge: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold, color: Colors.white),
          titleMedium: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.white),
          titleSmall: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold, color: Colors.white),
          headlineMedium: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w500, color: Colors.white),
        ),
      ),

      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}
