class Ticket {
  final String code;
  final String passengerName;
  final String operatorName;
  final String route;
  final String date;
  final String seat;
  final String boardingPoint;
  final String status;

  const Ticket({
    required this.code,
    required this.passengerName,
    required this.operatorName,
    required this.route,
    required this.date,
    required this.seat,
    required this.boardingPoint,
    required this.status,
  });

  static Ticket demoFromScan(String raw) {
    return Ticket(
      code: raw.isEmpty ? 'VE-EDU-DEMO' : raw,
      passengerName: 'Sunny Cao',
      operatorName: 'VexEdu Express',
      route: 'Hà Nội → Ninh Bình',
      date: '18/12/2025 • 07:30',
      seat: '12A',
      boardingPoint: 'Bến Mỹ Đình',
      status: 'Valid',
    );
  }
}
