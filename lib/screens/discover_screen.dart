import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/athlete_card.dart';
import 'athlete_detail_screen.dart';
import 'chat_detail_screen.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  String _searchQuery = '';
  String _selectedLevel = 'Tümü';
  String _selectedGoal = 'Tümü';

  final List<String> _levels = const ['Tümü', 'Başlangıç', 'Orta', 'İleri'];
  final List<String> _goals = const [
    'Tümü',
    'Hipertrofi',
    'Güç / Powerlifting',
    'Kilo Verme',
    'Genel Fitness',
  ];

  @override
  Widget build(BuildContext context) {
    final athletes = AppState.instance.athletes.where((athlete) {
      final matchesSearch = _searchQuery.isEmpty ||
          athlete.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          athlete.gymName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          athlete.district.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesLevel =
          _selectedLevel == 'Tümü' || athlete.level == _selectedLevel;
      final matchesGoal =
          _selectedGoal == 'Tümü' || athlete.goal == _selectedGoal;
      return matchesSearch && matchesLevel && matchesGoal;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.fitness_center, color: AppTheme.primary),
            SizedBox(width: 10),
            Text('GymBro Keşfet'),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: TextField(
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: const InputDecoration(
                hintText: 'İsim, salon veya ilçe ara...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _levels.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final level = _levels[index];
                final selected = level == _selectedLevel;
                return ChoiceChip(
                  label: Text('Seviye: $level'),
                  selected: selected,
                  selectedColor: AppTheme.primary,
                  backgroundColor: AppTheme.surface,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : AppTheme.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => setState(() => _selectedLevel = level),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _goals.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final goal = _goals[index];
                final selected = goal == _selectedGoal;
                return ChoiceChip(
                  label: Text(goal),
                  selected: selected,
                  selectedColor: AppTheme.accent,
                  backgroundColor: AppTheme.surface,
                  labelStyle: TextStyle(
                    color: selected ? Colors.black : AppTheme.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => setState(() => _selectedGoal = goal),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: athletes.isEmpty
                ? const Center(
                    child: Text(
                      'Filtrelere uygun sporcu bulunamadı.',
                      style: TextStyle(color: AppTheme.textSecondary),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: athletes.length,
                    itemBuilder: (context, index) {
                      final athlete = athletes[index];
                      return AthleteCard(
                        athlete: athlete,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  AthleteDetailScreen(athlete: athlete),
                            ),
                          );
                        },
                        onMessageTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  ChatDetailScreen(athlete: athlete),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
