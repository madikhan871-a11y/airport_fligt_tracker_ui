import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class FlightProgress extends StatelessWidget {
  const FlightProgress({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 11,
              height: 11,
              decoration: const BoxDecoration(
                color: AppColors.cyan,
                shape: BoxShape.circle,
              ),
            ),
            Expanded(
              child: Container(
                height: 3,
                color: AppColors.cyan,
              ),
            ),
            Container(
              width: 29,
              height: 29,
              decoration: const BoxDecoration(
                color: AppColors.blue,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.flight_rounded,
                color: AppColors.white,
                size: 15,
              ),
            ),
            Expanded(
              child: Container(
                height: 3,
                color: AppColors.border,
              ),
            ),
            Container(
              width: 11,
              height: 11,
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.border,
                  width: 3,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Row(
          children: [
            Text(
              'LHE',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 7,
                fontWeight: FontWeight.w900,
              ),
            ),
            Spacer(),
            Text(
              '65% complete',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 6,
              ),
            ),
            Spacer(),
            Text(
              'DXB',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 7,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ],
    );
  }
}