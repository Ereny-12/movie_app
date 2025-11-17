import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/routes_manager.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main(){
  runApp(MovieApp());
}


class MovieApp extends StatelessWidget{
  const MovieApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context,child)=> MaterialApp( debugShowCheckedModeBanner: false,
        routes:RoutesManagers.routes ,
        initialRoute:RoutesManagers.onBoarding,)

    );
  }

}
