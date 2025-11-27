import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme.dart';
import 'organizational_charts_page.dart';
import 'calendar_page.dart';
import 'repository_page.dart';
import 'accreditation_checklist_page.dart';
import 'funds_monitoring_page.dart';
import 'financial_statements_page.dart';
import 'achievements_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.jpg',
              height: 40,
            ),
            const SizedBox(width: 10),
            const Text('TECHN0\'S'),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              themeProvider.themeMode == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () => themeProvider.toggleTheme(),
            tooltip: 'Toggle Theme',
          ),
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(20),
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        children: <Widget>[
          _buildCard(
            context,
            'Organizational Charts',
            Icons.group,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const OrganizationalChartsPage(),
              ),
            ),
          ),
          _buildCard(
            context,
            'Calendar of Activities',
            Icons.calendar_today,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CalendarPage(),
              ),
            ),
          ),
          _buildCard(
            context,
            'Repository',
            Icons.folder,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const RepositoryPage(),
              ),
            ),
          ),
          _buildCard(
            context,
            'Accreditation Checklist',
            Icons.checklist,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AccreditationChecklistPage(),
              ),
            ),
          ),
          _buildCard(
            context,
            'Funds Monitoring',
            Icons.attach_money,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const FundsMonitoringPage(),
              ),
            ),
          ),
          _buildCard(
            context,
            'Financial Statements',
            Icons.account_balance_wallet,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const FinancialStatementsPage(),
              ),
            ),
          ),
           _buildCard(
            context,
            'Achievements',
            Icons.emoji_events,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AchievementsPage(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(
      BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Theme.of(context).primaryColor),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
