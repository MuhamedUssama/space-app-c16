import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:space_app/core/models/planet_model.dart';
import 'package:space_app/core/utils/app_colors.dart';
import 'package:space_app/core/utils/app_text_styles.dart';
import 'package:space_app/core/widgets/header_widget.dart';

class PlanetDetailsScreen extends StatelessWidget {
  static const String routeName = '/details-screen';

  const PlanetDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Planet planet = ModalRoute.of(context)?.settings.arguments as Planet;
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          HeaderWidget(
            title: planet.planetName,
            description: planet.title,
            isDetailsScreen: true,
          ),
          Expanded(
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  AspectRatio(
                    aspectRatio: 1,
                    child: ModelViewer(
                      backgroundColor: AppColors.black,
                      src: 'assets/models/${planet.model3d}',
                      alt: planet.title,
                      autoRotate: true,
                      disableZoom: true,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('About', style: AppTextStyles.bodyMeduim),
                  const SizedBox(height: 8),
                  Text(planet.about, style: AppTextStyles.bodySmall),
                  const SizedBox(height: 16),
                  Text(
                    'Distance from Sun (km) : ${planet.distanceFromSun}',
                    style: AppTextStyles.bodySmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),

                  Text(
                    'Orbital Period (Earth years) : ${planet.orbitalPeriod}',
                    style: AppTextStyles.bodySmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),

                  Text(
                    'Radius (km)  : ${planet.radius}',
                    style: AppTextStyles.bodySmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),

                  Text(
                    'Mass (kg)  : ${planet.mass}',
                    style: AppTextStyles.bodySmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),

                  Text(
                    'Gravity (m/s²) : ${planet.gravity}',
                    style: AppTextStyles.bodySmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Surface Area (km²)  : ${planet.surfaceArea}',
                    style: AppTextStyles.bodySmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
