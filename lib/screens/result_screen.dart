import 'package:flutter/material.dart';
import '../demo_data.dart';
import '../models/trip.dart';
import '../theme.dart';
import '../widgets/trip_card.dart';
import 'ticket_preview_screen.dart';

class ResultScreen extends StatefulWidget {
  final String? initialTripId;

  const ResultScreen({super.key, this.initialTripId});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  String sort = 'Recommended';

  List<Trip> _sortedTrips() {
    final list = [...DemoData.trips];
    if (sort == 'Best price') {
      list.sort((a, b) => a.priceVnd.compareTo(b.priceVnd));
    } else if (sort == 'Top rated') {
      list.sort((a, b) => b.rating.compareTo(a.rating));
    } else if (sort == 'On-time') {
      list.sort((a, b) => b.onTimePercent.compareTo(a.onTimePercent));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final sorts = ['Recommended', 'Best price', 'Top rated', 'On-time'];
    final list = _sortedTrips();
    Trip? highlight;
    if (widget.initialTripId != null) {
      for (final t in list) {
        if (t.id == widget.initialTripId) {
          highlight = t;
          break;
        }
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Trips')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.card,
              borderRadius: BorderRadius.circular(AppTheme.radius),
              boxShadow: AppTheme.shadow,
            ),
            child: Row(
              children: [
                const Icon(Icons.tune, color: AppTheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: sorts.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, i) {
                        final s = sorts[i];
                        final selected = s == sort;
                        return ChoiceChip(
                          selected: selected,
                          label: Text(s, style: const TextStyle(fontWeight: FontWeight.w800)),
                          onSelected: (_) => setState(() => sort = s),
                          selectedColor: AppTheme.secondary.withOpacity(0.18),
                          labelStyle: TextStyle(
                            color: selected ? AppTheme.secondary : const Color(0xFF475569),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (highlight != null) ...[
            Text(
              'Highlighted',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            TripCard(
              trip: highlight,
              onTap: () => _openPreview(context, highlight),
            ),
            const SizedBox(height: 14),
          ],
          Text(
            'All options',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 10),
          for (final t in list) ...[
            TripCard(
              trip: t,
              onTap: () => _openPreview(context, t),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }

  void _openPreview(BuildContext context, Trip? trip) {
    if (trip == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => TicketPreviewScreen(trip: trip)),
    );
  }
}
