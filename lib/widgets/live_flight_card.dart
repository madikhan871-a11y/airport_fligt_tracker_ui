import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/flight.dart';
import 'flight_info_tile.dart';
import 'flight_progress.dart';
import 'flight_status_badge.dart';

class LiveFlightCard extends StatelessWidget {
  final Flight flight;

  const LiveFlightCard({
    super.key,
    required this.flight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.navyDark,
            AppColors.navy,
          ],
        ),
        borderRadius: BorderRadius.circular(23),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Text(
                'LIVE FLIGHT',
                style: TextStyle(
                  color: AppColors.cyan,
                  fontSize: 7,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Spacer(),
              FlightStatusBadge(
                status: flight.status,
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Text(
                      flight.from,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      flight.fromCity,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 7,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      flight.departure,
                      style: const TextStyle(
                        color: AppColors.cyan,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(
                  Icons.flight_rounded,
                  color: AppColors.cyan,
                  size: 26,
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      flight.to,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      flight.toCity,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 7,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      flight.arrival,
                      style: const TextStyle(
                        color: AppColors.cyan,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const FlightProgress(),
          const SizedBox(height: 17),
          Row(
            children: [
              FlightInfoTile(
                icon: Icons.confirmation_number_outlined,
                label: 'FLIGHT',
                value: flight.flightNumber,
              ),
              const SizedBox(width: 7),
              FlightInfoTile(
                icon: Icons.door_front_door_outlined,
                label: 'GATE',
                value: flight.gate,
              ),
              const SizedBox(width: 7),
              FlightInfoTile(
                icon: Icons.business_outlined,
                label: 'TERMINAL',
                value: flight.terminal,
              ),
            ],
          ),
        ],
      ),
    );
  }
}