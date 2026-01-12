import 'package:flutter/material.dart';
import '../models/trip.dart';
import '../theme.dart';

class TicketDetailScreen extends StatefulWidget {
  final Trip trip;

  const TicketDetailScreen({super.key, required this.trip});

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  List<String> selectedSeats = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.trip.operatorName)),
      body: Column(
        children: [
          // Hiển thị thông tin tóm tắt chuyến đi
          Container(
            padding: const EdgeInsets.all(16),
            color: AppTheme.primary.withOpacity(0.1),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${widget.trip.from} ➔ ${widget.trip.to}',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(widget.trip.departTime, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
                Text('${widget.trip.priceVnd ~/ 1000}.000đ/ghế',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary)),
              ],
            ),
          ),

          const SizedBox(height: 20),
          const Text('Sơ đồ ghế ngồi', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),

          // Sơ đồ chọn ghế
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, // 4 ghế mỗi hàng
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: 24, // Giả định xe có 24 chỗ
              itemBuilder: (context, index) {
                // Tạo mã ghế (A1, A2, B1, B2...)
                String seatId = index < 12 ? 'A${index + 1}' : 'B${index - 11}';
                bool isOccupied = widget.trip.occupiedSeats.contains(seatId);
                bool isSelected = selectedSeats.contains(seatId);

                return GestureDetector(
                  onTap: isOccupied ? null : () {
                    setState(() {
                      if (isSelected) {
                        selectedSeats.remove(seatId);
                      } else {
                        selectedSeats.add(seatId);
                      }
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isOccupied
                          ? Colors.grey[300]
                          : (isSelected ? AppTheme.primary : Colors.white),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade400),
                    ),
                    child: Center(
                      child: Text(seatId,
                          style: TextStyle(
                            color: isSelected ? Colors.white : (isOccupied ? Colors.grey : Colors.black),
                            fontWeight: FontWeight.bold,
                          )),
                    ),
                  ),
                );
              },
            ),
          ),

          // Thanh tổng tiền và nút đặt vé
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Ghế: ${selectedSeats.isEmpty ? "Chưa chọn" : selectedSeats.join(", ")}'),
                      Text('Tổng: ${(selectedSeats.length * widget.trip.priceVnd) ~/ 1000}.000đ',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary)),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: selectedSeats.isEmpty ? null : () {
                    // Logic chuyển sang màn hình thanh toán
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accent,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: const Text('ĐẶT VÉ', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}