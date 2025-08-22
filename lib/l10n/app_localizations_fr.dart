// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get welcomeBack => 'Bon Retour';

  @override
  String get signInMessage => 'Connectez-vous pour continuer votre voyage culinaire';

  @override
  String get changeAppLanguage => 'Changer la langue de l\'application';

  @override
  String get email => 'Email';

  @override
  String get password => 'Mot de passe';

  @override
  String get enterYourEmail => 'Entrez votre email';

  @override
  String get enterYourPassword => 'Entrez votre mot de passe';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get signIn => 'Se connecter';

  @override
  String get rememberMe => 'Se souvenir de moi';

  @override
  String get oublierPassword => 'Si vous avez oublié votre mot de passe, demandez-le à l\'administrateur système';

  @override
  String get privateAccount => 'Ne donnez pas vos identifiants à une autre personne, ces identifiants sont internes à l\'entreprise';
}
