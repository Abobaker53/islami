import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../HomePage.dart';
import 'onboarding_model.dart';

class Onboardingscreen extends StatefulWidget {
  const Onboardingscreen({super.key});

  @override
  State<Onboardingscreen> createState() => _OnboardingscreenState();
}

class _OnboardingscreenState extends State<Onboardingscreen> {
  PageController controller = PageController();
  int currentpage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 39),
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Image.asset("assets/images/Mosques.png", width: 291.w),
                    Positioned(
                      top: 70.h,
                      child: ShaderMask(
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
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: PageView.builder(
              controller: controller,
              itemCount: onboardingList.length,
              onPageChanged: (index) {
                setState(() {
                  currentpage = index;
                });
              },
              itemBuilder: (context, index) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      //logo
                      Image.asset(onboardingList[index].image,width: 371.w,height:356.h ,),
                      SizedBox(height: 58.h),
                      //title
                      Text(
                        onboardingList[index].title,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 24,
                          fontFamily: 'Kamali',
                          color: Color(0xffE2BE7F),
                        ),
                      ),
                      SizedBox(height: 26.h),
                      //description
                      Text(
                        onboardingList[index].desc,textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          fontFamily: 'Kamali',
                          color: Color(0xffE2BE7F),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              children: [
                if (currentpage > 0)
                  TextButton(
                    onPressed: () {
                      controller.previousPage(
                        duration: Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: Text(
                      "Back",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: Color(0xffE2BE7F),
                      ),
                    ),
                  ),
                Spacer(),
                SmoothPageIndicator(
                  controller: controller,
                  count: onboardingList.length,
                  effect: WormEffect(
                    dotHeight: 10,
                    dotWidth: 10,
                    activeDotColor: Color(0xffFFD482),
                    dotColor: Color(0xff707070),
                  ),
                ),
                Spacer(),
                TextButton(
                  onPressed: () {
                    if (currentpage < onboardingList.length - 1) {
                      controller.nextPage(
                        duration: Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Homepage()),
                      );
                    }
                  },

                  child: Text(
                    currentpage == onboardingList.length - 1
                        ? "Finish"
                        : "Next",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Color(0xffE2BE7F),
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
