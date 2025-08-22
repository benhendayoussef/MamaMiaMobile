// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get welcomeBack => 'Welcome Back';

  @override
  String get signInMessage => 'Sign in to continue your culinary journey';

  @override
  String get changeAppLanguage => 'Change App Language';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get enterYourEmail => 'Enter your email';

  @override
  String get enterYourPassword => 'Enter your password';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get signIn => 'Sign In';

  @override
  String get rememberMe => 'Remember Me';

  @override
  String get oublierPassword => 'Si vous avez oublier votre mot de passe, demande it to the agent administrateur de systeme';

  @override
  String get privateAccount => 'Don’t give credentials to any other person those credentials are internal for the entreprise';
}
