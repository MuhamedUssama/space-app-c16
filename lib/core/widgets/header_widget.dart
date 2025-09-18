import 'package:flutter/material.dart';
import 'package:space_app/core/utils/app_assets.dart';
import 'package:space_app/core/utils/app_colors.dart';
import 'package:space_app/core/utils/app_text_styles.dart';

class HeaderWidget extends StatelessWidget {
  final String title;
  final String description;
  final bool isDetailsScreen;

  const HeaderWidget({
    super.key,
    required this.title,
    required this.description,
    this.isDetailsScreen = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(AppImages.halfMoon),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: const [Colors.transparent, AppColors.black],
                begin: AlignmentGeometry.topCenter,
                end: AlignmentGeometry.bottomCenter,
                stops: const [0, .81],
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.bodyMeduim,
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      description,
                      style: AppTextStyles.bodyMeduim,
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Visibility(
          visible: isDetailsScreen,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.red,
                  foregroundColor: AppColors.white,
                  shape: const CircleBorder(),
                  iconSize: 28,
                ),
                icon: Icon(Icons.arrow_back),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
