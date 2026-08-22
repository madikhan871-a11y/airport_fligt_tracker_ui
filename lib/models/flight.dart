class Flight {
  final String airline;
  final String flightNumber;
  final String from;
  final String fromCity;
  final String to;
  final String toCity;
  final String departure;
  final String arrival;
  final String duration;
  final String gate;
  final String terminal;
  final String status;

  const Flight({
    required this.airline,
    required this.flightNumber,
    required this.from,
    required this.fromCity,
    required this.to,
    required this.toCity,
    required this.departure,
    required this.arrival,
    required this.duration,
    required this.gate,
    required this.terminal,
    required this.status,
  });
}