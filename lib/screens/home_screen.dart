import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/destination.dart';
import '../models/flight.dart';
import '../widgets/destination_card.dart';
import '../widgets/flight_header.dart';
import '../widgets/live_flight_card.dart';
import '../widgets/search_flight_bar.dart';
import '../widgets/travel_alert_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const flight = Flight(
    airline: 'SkyAir',
    flightNumber: 'SA 482',
    from: 'LHE',
    fromCity: 'Lahore',
    to: 'DXB',
    toCity: 'Dubai',
    departure: '10:45 AM',
    arrival: '12:55 PM',
    duration: '3h 10m',
    gate: 'A12',
    terminal: 'T1',
    status: 'ON TIME',
  );

  static const destinations = [
    Destination(
      city: 'Dubai',
      country: 'UAE',
      code: 'DXB',
      emoji: '🇦🇪',
    ),
    Destination(
      city: 'Istanbul',
      country: 'Türkiye',
      code: 'IST',
      emoji: '🇹🇷',
    ),
    Destination(
      city: 'London',
      country: 'UK',
      code: 'LHR',
      emoji: '🇬🇧',
    ),
    Destination(
      city: 'Doha',
      country: 'Qatar',
      code: 'DOH',
      emoji: '🇶🇦',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            18,
            18,
            18,
            28,
          ),
          children: [
            const FlightHeader(),
            const SizedBox(height: 20),
            const SearchFlightBar(),
            const SizedBox(height: 20),
            _sectionTitle(
              'Your Flight',
              'Flight details',
            ),
            const SizedBox(height: 10),
            const LiveFlightCard(
              flight: flight,
            ),
            const SizedBox(height: 20),
            _sectionTitle(
              'Popular Destinations',
              'Explore all',
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 65,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: destinations.length,
                separatorBuilder: (_, __) =>
                const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  return DestinationCard(
                    destination: destinations[index],
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            const TravelAlertCard(),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(
      String title,
      String action,
      ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: AppColors.navy,
              fontSize: 14,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Text(
          action,
          style: const TextStyle(
            color: AppColors.blue,
            fontSize: 8,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}