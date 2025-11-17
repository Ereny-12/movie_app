import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:movie_app/core/resources/colors_manager.dart';

import '../../../core/resources/assets_manager.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({Key? key}) : super(key: key);



  InputDecoration _buildDecoration({
    required String hint,
    required IconData prefix,
    Widget? suffix,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: ColorsManager.white, fontSize: 14),
      filled: true,
      fillColor: ColorsManager.fieldColor,
      prefixIcon: Icon(prefix, color: ColorsManager.white),
      suffixIcon: suffix,
      contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget _avatarCircle(String asset, {double size = 72}) {
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: Colors.transparent,
      backgroundImage: AssetImage(asset),
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: ColorsManager.backgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.arrow_back, color: ColorsManager.yellow),
                      ),
                      const Spacer(),
                      const Text(
                        'Register',
                        style: TextStyle(
                          color: ColorsManager.yellow,
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                      const Spacer(flex: 2),
                    ],
                  ),
                  const SizedBox(height: 18),

                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _avatarCircle(ImageAssets.avatar1, size: 60),
                          const SizedBox(width: 18),
                          CircleAvatar(
                            radius: 54,
                            backgroundColor: Colors.transparent,
                            backgroundImage: const AssetImage(ImageAssets.avatar2),
                          ),
                          const SizedBox(width: 18),
                          _avatarCircle(ImageAssets.avatar3, size: 60),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Avatar',
                        style: TextStyle(color: ColorsManager.white),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  TextFormField(
                    style: const TextStyle(color: Colors.white),
                    decoration: _buildDecoration(hint: 'Name', prefix: Icons.person),
                  ),
                  const SizedBox(height: 14),

                  TextFormField(
                    style: const TextStyle(color: Colors.white),
                    keyboardType: TextInputType.emailAddress,
                    decoration: _buildDecoration(hint: 'Email', prefix: Icons.email),
                  ),
                  const SizedBox(height: 14),

                  TextFormField(
                    style: const TextStyle(color: ColorsManager.white),
                    obscureText: true,
                    decoration: _buildDecoration(
                      hint: 'Password',
                      prefix: Icons.lock,
                      suffix: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.visibility_off, color: ColorsManager.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  TextFormField(
                    style: const TextStyle(color: ColorsManager.white),
                    obscureText: true,
                    decoration: _buildDecoration(
                      hint: 'Confirm Password',
                      prefix: Icons.lock,
                      suffix: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.visibility_off, color:ColorsManager.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  TextFormField(
                    style: const TextStyle(color: ColorsManager.white),
                    keyboardType: TextInputType.phone,
                    decoration: _buildDecoration(hint: 'Phone Number', prefix: Icons.phone),
                  ),

                  const SizedBox(height: 22),


                  SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorsManager.yellow,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Create Account',
                        style: TextStyle(
                          color: ColorsManager.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),


                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Already Have Account ? ',
                        style: TextStyle(color:ColorsManager.white),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          'Login',
                          style: TextStyle(color: ColorsManager.yellow),
                        ),
                      )
                    ],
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
                          const SizedBox(width: 16),
                          Image.asset(ImageAssets.flagEg, width: 28, height: 18, fit: BoxFit.cover),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}