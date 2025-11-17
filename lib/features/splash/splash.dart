import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/prefs_manager.dart';
import '../../core/resources/assets_manager.dart';
import '../../core/resources/colors_manager.dart';
import '../../core/routes_manager.dart';
import '../home.dart';


class SplashScreen  extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {


  void initState(){
    super.initState();
    Future.delayed(Duration(seconds: 2),(){
      if(!mounted) return;
      Navigator.pushReplacementNamed(context,RoutesManagers.onBoarding );
    });
  }

  // void initState(){
  //   super.initState();
  //   _navigate();
  // }
  //
  // void _navigate()async{
  //   bool checkEntering = await PrefsManager.checkEntering();
  //   Future.delayed(Duration(seconds: 3),(){
  //     if(checkEntering){
  //       Navigator.pushReplacementNamed(context,RoutesManagers.home );
  //     }else{
  //       PrefsManager.saveEntering();
  //       Navigator.pushReplacementNamed(context, RoutesManagers.onBoarding);
  //     }
  //
  //   });
  //
  //
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:ColorsManager.black ,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Spacer(flex:4),
          Image.asset(ImageAssets.SplashLogo,width: 400.w, height: 600.h,),
          Spacer(flex:2),
          Image.asset(ImageAssets.Route , width: 200.w, height: 100.w,),

        ],
      ),
    );
  }
}