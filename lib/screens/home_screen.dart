import 'package:flutter/material.dart';
import 'package:space_app/core/models/planet_model.dart';
import 'package:space_app/core/utils/app_colors.dart';
import 'package:space_app/core/utils/app_text_styles.dart';
import 'package:space_app/core/widgets/custom_explore_button.dart';
import 'package:space_app/core/widgets/header_widget.dart';
import 'package:space_app/screens/planet_details_screen.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/home-screen';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentPage = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    super.dispose();
    _pageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          const HeaderWidget(
            title: 'Explore',
            description: 'Which planet\nwould you like to explore?',
          ),
          const SizedBox(height: 24),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: Planet.planets.length,
              onPageChanged: (page) {
                currentPage = page;
                setState(() {});
              },
              itemBuilder: (context, index) {
                return Image.asset(
                  'assets/images/${Planet.planets[index].pngImage}',
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                    _pageController.animateToPage(
                      (currentPage - 1),
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.red,
                    foregroundColor: AppColors.white,
                    shape: const CircleBorder(),
                    iconSize: 28,
                  ),
                  icon: Icon(Icons.arrow_back),
                ),
                Text(
                  Planet.planets[currentPage].planetName,
                  style: AppTextStyles.bodyMeduim,
                ),
                IconButton(
                  onPressed: () {
                    _pageController.animateToPage(
                      (currentPage + 1),
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.red,
                    foregroundColor: AppColors.white,
                    shape: const CircleBorder(),
                    iconSize: 28,
                  ),
                  icon: Icon(Icons.arrow_forward),
                ),
              ],
            ),
          ),
          CustomExploreButton(
            title: 'Explore ${Planet.planets[currentPage].planetName}',
            onPressed: () {
              Navigator.pushNamed(
                context,
                PlanetDetailsScreen.routeName,
                arguments: Planet.planets[currentPage],
              );
            },
          ),
        ],
      ),
    );
  }
}
