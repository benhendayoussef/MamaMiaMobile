import 'package:flutter/material.dart';
import 'package:mama_mia/feature/home/presentation/HomePage.dart';

import '../feature/authentification/presentation/LoginScreen.dart';
import '../feature/splashScreen/presentation/splashScreen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/authentification/login';
  static const String mainPage = '/mainPage';

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    mainPage: (context) => const HomePage(),

  };
}