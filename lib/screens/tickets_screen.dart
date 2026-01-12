import 'package:flutter/material.dart';
import '../demo_data.dart';
import '../models/ticket.dart';
import '../theme.dart';
import '../widgets/ticket_card.dart';
import '../widgets/global_state.dart';
import 'scan_screen.dart';
import 'ticket_detail_screen.dart';

class TicketsScreen extends StatefulWidget {
  const TicketsScreen({super.key});

  @override
  State<TicketsScreen> createState() => _TicketsScreenState();
}

class _TicketsScreenState extends State<TicketsScreen> {
  // Hàm mở chi tiết vé
  void openTicket(Ticket ticket) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => TicketDetailScreen(trip: ticket)),
    );
  }

  // Hàm xử lý quét mã QR
  Future<void> scan() async {
    final value = await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const ScanScreen()),
    );

    if (value is String && value.isNotEmpty) {
      openTicket(Ticket.demoFromScan(value));
    }
  }

  @override
  Widget build(BuildContext context) {
    // Kết hợp vé từ DemoData và vé người dùng vừa mua trong GlobalData
    final allTickets = [
      ...DemoData.tickets,
      ...GlobalData.bookedTrips.map((trip) => Ticket(
        code: 'VE-${trip.id}-NEW',
        passengerName: 'Sunny Cao',
        operatorName: trip.operatorName,
        route: '${trip.from} → ${trip.to}',
        date: trip.departTime,
        seat: 'Chưa chọn', // Hoặc lấy từ GlobalData.selectedSeats nếu có
        boardingPoint: 'Bến xe trung tâm',
        status: 'Paid',
      )),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tickets', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(onPressed: scan, icon: const Icon(Icons.qr_code_scanner)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.accent,
        foregroundColor: Colors.black,
        onPressed: scan,
        icon: const Icon(Icons.qr_code_scanner),
        label: const Text('Scan QR', style: TextStyle(fontWeight: FontWeight.w900)),
      ),
      body: allTickets.isEmpty
          ? const Center(child: Text('Bạn chưa có vé nào.'))
          : ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: allTickets.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final t = allTickets[i];
          return TicketCard(
            ticket: t,
            onTap: () => openTicket(t),
          );
        },
      ),
    );
  }
}