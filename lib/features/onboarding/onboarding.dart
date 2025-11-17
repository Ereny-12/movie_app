import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:movie_app/core/resources/colors_manager.dart';
import '../../core/resources/assets_manager.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});


  Widget customButton(String text) {
    bool isBack = text.toLowerCase() == "back";

    return Container(
      width: double.infinity,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: isBack ? ColorsManager.black : ColorsManager.yellow,
        borderRadius: BorderRadius.circular(12),
        border: isBack ? Border.all(color: ColorsManager.yellow) : null,
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isBack ? ColorsManager.yellow : ColorsManager.black,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    );
  }

  PageViewModel buildPage({
    required String image,
    required String title,
    required String body,
    required Widget bottomButtons,
    required List<Color> gradientColors,
  }) {
    return PageViewModel(
      titleWidget: const SizedBox.shrink(),
      bodyWidget: Column(
        children: [

          Container(
            width: double.infinity,
            height: 600.h,
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 600.h,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 600.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: gradientColors,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: ColorsManager.black,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                )
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  body,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    color: ColorsManager.white,
                  ),
                ),
                const SizedBox(height: 25),
                bottomButtons,
              ],
            ),
          ),
        ],
      ),
      decoration: const PageDecoration(
        imagePadding: EdgeInsets.zero,
        contentMargin: EdgeInsets.zero,
        titlePadding: EdgeInsets.zero,
        bodyFlex: 1,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        buildPage(
          image: ImageAssets.onboarding6,
          title: "Find Your Next Favorite Movie Here",
          body: "Get access to a huge library of movies to suit all tastes. You will surely like it...",
          bottomButtons: customButton("Explore Now"),
          gradientColors: [
            ColorsManager.black.withOpacity(0.4),
            ColorsManager.black.withOpacity(0.9),
          ],
        ),
        buildPage(
          image: ImageAssets.onboarding1,
          title: "Discover Movies",
          body: "Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease..",
          bottomButtons: customButton("Next"),
          gradientColors: [
            ColorsManager.blue.withOpacity(0.0),
            ColorsManager.blue.withOpacity(0.9),
          ],
        ),
        buildPage(
          image: ImageAssets.onboarding2,
          title: "Explore All Genres",
          body: "Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day..",
          bottomButtons: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              customButton("Next"),
              const SizedBox(height: 10),
              customButton("Back"),
            ],
          ),
          gradientColors: [
            ColorsManager.brown.withOpacity(0.4),
            ColorsManager.brown.withOpacity(0.7),
          ],
        ),
        buildPage(
          image: ImageAssets.onboarding3,
          title: "Create Watchlists",
          body: "Save movies to your watchlist to keep track of what you want to watch next. Enjoy films in various qualities and genres..",
          bottomButtons: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              customButton("Next"),
              const SizedBox(height: 10),
              customButton("Back"),
            ],
          ),
          gradientColors: [
            ColorsManager.purple.withOpacity(0.4),

            ColorsManager.purple.withOpacity(0.9),
          ],
        ),
        buildPage(
          image: ImageAssets.onboarding4,
          title: "Rate, Review, and Learn",
          body: "Share your thoughts on the movies you've watched. Dive deep into film details and help others discover great movies with your reviews..",
          bottomButtons: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              customButton("Next"),
              const SizedBox(height: 10),
              customButton("Back"),
            ],
          ),
          gradientColors: [
            ColorsManager.burgundy.withOpacity(0.4),
            ColorsManager.burgundy.withOpacity(0.7),
          ],
        ),
        buildPage(
          image: ImageAssets.onboarding5,
          title: "Start Watching Now",
          body: "",
          bottomButtons: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              customButton("Finish"),
              const SizedBox(height: 10),
              customButton("Back"),
            ],
          ),
          gradientColors: [
            ColorsManager.gray.withOpacity(0.4),
            ColorsManager.gray.withOpacity(0.9),
          ],
        ),
      ],

      showNextButton: false,
      showBackButton: false,
      showDoneButton: false,
      showBottomPart: false,

      globalBackgroundColor: Colors.transparent,
    );
  }
}




