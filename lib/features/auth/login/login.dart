import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/assets_manager.dart';
import 'package:movie_app/core/resources/colors_manager.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

             Image.asset(ImageAssets.SplashLogo),
              const SizedBox(height: 20),

              TextField(
                decoration: InputDecoration(
                  label: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                     Icon(Icons.email,size: 20,color: ColorsManager.white,),
                      SizedBox(width: 6,),
                      Text("Email",style: TextStyle(
                        color: ColorsManager.white,
                        fontSize: 16
                      ),),
                    ],
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                )
                ),
              ),
              const SizedBox(height: 20),


              TextField(
                decoration: InputDecoration(
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.password_outlined,size: 20,color: ColorsManager.white,),
                        SizedBox(width: 6,),
                        Text("Password",style: TextStyle(
                            color: ColorsManager.white,
                            fontSize: 16
                        ),),
                      ],
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    )
                ),
              ),

              const SizedBox(height: 5),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Forget Password?",
                    style: TextStyle(fontSize: 14,color: ColorsManager.yellow),
                  ),
                ),
              ),


              SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorsManager.yellow,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),

                    ),
                  ),
                  child: const Text(
                    "Login",
                    style: TextStyle(fontSize: 16,color: ColorsManager.black),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account?",style: TextStyle(
                    fontSize: 14,color: ColorsManager.white,
                  ),),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Create Account",style: TextStyle(
                      fontSize: 14,color: ColorsManager.yellow,
                    )),
                  ),
                ],
              ),

               SizedBox(height: 20),
               Row(
                 children: [
                   Expanded(
                     child: Divider(thickness: 1,
                       color: ColorsManager.yellow,indent: 42,endIndent: 16,),
                   ),
                   Text("OR",style: TextStyle(
                     fontSize: 16.sp,
                       fontWeight: FontWeight.w400,
                       color: ColorsManager.yellow
                   ),),
                   Expanded(
                     child: Divider(thickness: 1,
                       color: ColorsManager.yellow,indent: 42,endIndent: 16,),
                   ),
                 ],
               ),

               SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorsManager.yellow,
                    padding:  EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),

                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                       Row(
                         children: [
                           Image.asset(ImageAssets.googleIcon,
                             color: ColorsManager.black,
                           width: 20,
                           height: 20,),
                           SizedBox(width: 6,),
                           Text("Login with Google",style: TextStyle(
                            fontSize: 16, color: ColorsManager.black,
                                                 ),),
                         ],
                       ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 6),

              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: ColorsManager.fieldColor,
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(
                      color: ColorsManager.yellow,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(ImageAssets.flagUs, width: 28, height: 18, fit: BoxFit.cover),
                       SizedBox(width: 16),
                      Image.asset(ImageAssets.flagEg, width: 28, height: 18, fit: BoxFit.cover),
                    ],
                  ),
                ),
              ),

               SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}