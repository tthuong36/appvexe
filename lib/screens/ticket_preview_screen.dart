import 'package:flutter/material.dart';
import '../models/trip.dart';
import '../models/ticket.dart';
import '../theme.dart';
import 'ticket_detail_screen.dart';

class TicketPreviewScreen extends StatelessWidget {
  final Trip trip;

  const TicketPreviewScreen({super.key, required this.trip});

  String _formatVnd(int vnd) {
    final s = vnd.toString();
    return s.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.') + 'đ';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.card,
              borderRadius: BorderRadius.circular(AppTheme.radius),
              boxShadow: AppTheme.shadow,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${trip.from} → ${trip.to}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.schedule, size: 16, color: Color(0xFF475569)),
                    const SizedBox(width: 6),
                    Text('${trip.departTime} • ${trip.duration}', style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF475569))),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _Chip(text: trip.operatorName),
                    const SizedBox(width: 10),
                    _Chip(text: trip.verified ? 'Verified operator' : 'Standard operator'),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Expanded(
                      child: Text('Total', style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF64748B))),
                    ),
                    Text(_formatVnd(trip.priceVnd), style: const TextStyle(fontWeight: FontWeight.w900, color: AppTheme.primary, fontSize: 18)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.card,
              borderRadius: BorderRadius.circular(AppTheme.radius),
              boxShadow: AppTheme.shadow,
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Passenger', style: TextStyle(fontWeight: FontWeight.w900)),
                SizedBox(height: 10),
                _InfoRow(label: 'Name', value: 'Sunny Cao'),
                _InfoRow(label: 'Phone', value: '09xx xxx xxx'),
                _InfoRow(label: 'Seat', value: '12A'),
                _InfoRow(label: 'Boarding', value: 'Main station'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              final ticket = Ticket(
                code: 'VE-${DateTime.now().millisecondsSinceEpoch.toString().substring(6)}',
                passengerName: 'Sunny Cao',
                operatorName: trip.operatorName,
                route: '${trip.from} → ${trip.to}',
                date: 'Today • ${trip.departTime}',
                seat: '12A',
                boardingPoint: 'Main station',
                status: 'Paid',
              );
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => TicketDetailScreen(trip: widget.trip),
            },
            style: FilledButton.styleFrom(
              backgroundColor: AppTheme.accent,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text('Generate e-ticket', style: TextStyle(fontWeight: FontWeight.w900)),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;

  const _Chip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.secondary.withOpacity(0.10),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppTheme.secondary.withOpacity(0.22)),
      ),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12, color: AppTheme.secondary)),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w800)),
          ),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}
