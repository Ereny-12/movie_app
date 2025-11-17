import 'package:flutter/cupertino.dart';
import 'package:movie_app/features/auth/register/register.dart';
import '../features/auth/login/login.dart';
import '../features/home.dart';
import '../features/onboarding/onboarding.dart';
import '../features/splash/splash.dart';


class RoutesManagers{
  static const String splash ="/splash";
  static const String onBoarding ="/onBoarding";
  static const String home ="/home";
  static const String loginScreen ="/loginScreen";
  static const String registerScreen ="/registerScreen";

  static Map<String , WidgetBuilder> routes ={
    splash : (_)=> SplashScreen(),
    onBoarding : (_)=> Onboarding(),
   loginScreen : (_)=> LoginScreen(),
   registerScreen : (_)=> RegisterScreen(),
    home : (_) => Home()

  };
}