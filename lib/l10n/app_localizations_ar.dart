// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get welcomeBack => 'مرحبًا بعودتك';

  @override
  String get signInMessage => 'سجل الدخول لمواصلة رحلتك الطهوية';

  @override
  String get changeAppLanguage => 'تغيير لغة التطبيق';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get enterYourEmail => 'أدخل بريدك الإلكتروني';

  @override
  String get enterYourPassword => 'أدخل كلمة المرور الخاصة بك';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get rememberMe => 'تذكرني';

  @override
  String get oublierPassword => 'إذا نسيت كلمة المرور الخاصة بك، يرجى طلبها من المسؤول الإداري للنظام';

  @override
  String get privateAccount => 'لا تعط بيانات الاعتماد لأي شخص آخر، فهذه البيانات داخلية للمؤسسة';
}
