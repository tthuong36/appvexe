import 'package:flutter/material.dart';
import '../demo_data.dart';
import '../theme.dart';
import '../widgets/primary_button.dart';
import '../widgets/trip_card.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedFilter = 'Recommended';

  @override
  Widget build(BuildContext context) {
    final filters = ['Recommended', 'Best Price', 'Top Rated', 'Early'];
    final trips = DemoData.trips;

    return Scaffold(
      appBar: AppBar(
        title: const Text('VexEdu', style: TextStyle(fontWeight: FontWeight.w900)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.person_outline)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Hero(),
          const SizedBox(height: 16),
          _SearchCard(
            onSearch: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ResultScreen()));
            },
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Text('Discover', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
              const Spacer(),
              TextButton(onPressed: () {}, child: const Text('See all')),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, i) {
                final f = filters[i];
                final selected = f == selectedFilter;
                return ChoiceChip(
                  selected: selected,
                  label: Text(f, style: const TextStyle(fontWeight: FontWeight.w800)),
                  onSelected: (_) => setState(() => selectedFilter = f),
                  selectedColor: AppTheme.secondary.withOpacity(0.18),
                  labelStyle: TextStyle(
                    color: selected ? AppTheme.secondary : const Color(0xFF475569),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 14),
          Column(
            children: [
              for (final t in trips.take(3)) ...[
                TripCard(
                  trip: t,
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => ResultScreen(initialTripId: t.id)));
                  },
                ),
                const SizedBox(height: 12),
              ]
            ],
          ),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTheme.radius),
        boxShadow: AppTheme.shadow,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.primary, AppTheme.secondary],
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Premium bus ticketing',
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900),
          ),
          SizedBox(height: 6),
          Text(
            'APP MUA VE XE TUYET NHAT HUTECH',
            style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _SearchCard extends StatelessWidget {
  final VoidCallback onSearch;

  const _SearchCard({required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(AppTheme.radius),
        boxShadow: AppTheme.shadow,
      ),
      child: Column(
        children: [
          const Row(
            children: [
              Expanded(child: _Field(label: 'From', hint: 'Hà Nội')),
              SizedBox(width: 10),
              Expanded(child: _Field(label: 'To', hint: 'Ninh Bình')),
            ],
          ),
          const SizedBox(height: 10),
          const Row(
            children: [
              Expanded(child: _Field(label: 'Date', hint: 'Today')),
              SizedBox(width: 10),
              Expanded(child: _Field(label: 'Passengers', hint: '1')),
            ],
          ),
          const SizedBox(height: 14),
          PrimaryButton(text: 'Search tickets', onPressed: onSearch, icon: Icons.search),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final String hint;

  const _Field({required this.label, required this.hint});

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: true,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        suffixIcon: const Icon(Icons.keyboard_arrow_down),
      ),
    );
  }
}
