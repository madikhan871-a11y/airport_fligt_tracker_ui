import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class FlightHeader extends StatelessWidget {
  const FlightHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(
            Icons.flight_takeoff_rounded,
            color: AppColors.cyan,
            size: 23,
          ),
        ),
        const SizedBox(width: 11),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'TRAVEL DASHBOARD',
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 7,
                  letterSpacing: 1.3,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Good morning, Traveler ✈️',
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(13),
            border: Border.all(color: AppColors.border),
          ),
          child: const Icon(
            Icons.notifications_none_rounded,
            color: AppColors.navy,
            size: 20,
          ),
        ),
      ],
    );
  }
}