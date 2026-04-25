import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'onboarding/OnboardingScreen.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>  Onboardingscreen()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          //background
          Positioned.fill(
            child: Image.asset(
              "assets/images/background.png",
              fit: BoxFit.cover,
            ),
          ),

          //mosques
          Positioned(
            top: 57,
            left: 69,
            right: 57,
            child: Image.asset(
              "assets/images/Mosques.png",
              height: 193.h,
              width: 291.w,
            ),
          ),

          //Right shape
          Positioned(
            top: 214,
            left: -8,
            child: Image.asset(
              "assets/images/RightShape.png",
              height: 187.h,
              width: 87.w,
            ),
          ),
          //Lift shape
          Positioned(
            top: 440,
            right: -6,
           // bottom: 10,
            child: Image.asset(
              "assets/images/LiftShape.png",
              width: 101.w,
              height: 216.h,
            ),
          ),

          //lantern
          Positioned(
            top: 0,
            right: 13,
            child: Image.asset(
              "assets/images/lantern.png",
              width: 88.w,
              height: 313.h,
            ),
          ),

          //main mosque
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  "assets/images/OBJECTS.svg",
                  width: 174.w,
                  height: 155.h,
                ),
                SizedBox(height: 5.h),
                ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (bounds) {
                    return LinearGradient(
                      colors: [Color(0xFFC0A37C), Color(0xFFFFD482)],
                    ).createShader(
                      Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                    );
                  },
                  child: Text(
                    " Islami ",
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 80,
                      fontFamily: 'Kamali',
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
