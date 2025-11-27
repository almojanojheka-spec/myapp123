import 'package:flutter/material.dart';

class AchievementsPage extends StatelessWidget {
  const AchievementsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Achievements'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: const <Widget>[
          AchievementTile(
            icon: Icons.star,
            title: 'First Steps',
            subtitle: 'You have successfully logged in for the first time.',
          ),
          AchievementTile(
            icon: Icons.explore,
            title: 'Explorer',
            subtitle: 'You have visited all the main sections of the app.',
          ),
          AchievementTile(
            icon: Icons.lightbulb,
            title: 'Bright Idea',
            subtitle: 'You have shared your first idea in the repository.',
          ),
          AchievementTile(
            icon: Icons.verified_user,
            title: 'Valued Contributor',
            subtitle: 'Your first contribution has been approved.',
          ),
        ],
      ),
    );
  }
}

class AchievementTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const AchievementTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 10.0),
      child: ListTile(
        leading: Icon(icon, size: 40, color: Theme.of(context).colorScheme.primary),
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        subtitle: Text(subtitle),
      ),
    );
  }
}
