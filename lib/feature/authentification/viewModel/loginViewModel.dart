

import 'package:flutter/foundation.dart';

class LoginViewModel extends ChangeNotifier {
  //final LoginUseCase loginUseCase;

  /*LoginViewModel(UserDao userDao,OrderDao orderDao)
      : loginUseCase = LoginUseCase(
    AuthRepositoryImpl(AuthRemoteDataSource(),userDao,orderDao),
  );*/

  bool isLoading = false;
  bool isError = false;
  String message = '';

  Future<void> login(String email, String password,{Function(String token)? onSuccess}) async {
    print('Attempting to login with email: $email and password: $password');
    isLoading = true;
    isError = false;
    message = '';
    notifyListeners();
    Future.delayed(const Duration(milliseconds: 2000),(){
      isLoading=false;
      notifyListeners();
      onSuccess?.call("dummy_token_12345");
    });
    //loginUseCase.logout();
/*
    try {
      FirebaseMessaging messaging = FirebaseMessaging.instance;

      await FirebaseMessaging.instance.requestPermission();

      var FCMToken=await messaging.getToken();
      print("FCM Token: $FCMToken");
      LoginResponse response = await loginUseCase(email, password,FCMToken??"");
      message = response.message;
      String token= response.token;
      SharedPreferencesUtils.saveToken(token);
      if (onSuccess != null) {
        onSuccess(token);
      }

    } catch (e) {
      isError = true;
      if( e is CustomException) {
        message = e.message.message;
      } else {
        message = 'Login failed';
      }
      print('Login error: $message');
    } finally {
      isLoading = false;
      notifyListeners();
    }*/
  }
}
