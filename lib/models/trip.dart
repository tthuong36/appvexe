class Trip {
  final String id;
  final String from;
  final String to;
  final String departTime;
  final String duration;
  final int priceVnd;
  final double rating;
  final String operatorName;
  final int onTimePercent;
  final bool verified;
  final List<String> occupiedSeats; // Thêm danh sách ghế đã có người đặt

  const Trip({
    required this.id,
    required this.from,
    required this.to,
    required this.departTime,
    required this.duration,
    required this.priceVnd,
    required this.rating,
    required this.operatorName,
    required this.onTimePercent,
    required this.verified,
    this.occupiedSeats = const [],
  });
}