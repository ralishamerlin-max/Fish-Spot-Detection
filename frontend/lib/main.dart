import 'package:flutter/material.dart';
import 'package:fish_spot_app/screens/map_screen.dart';
import 'package:fish_spot_app/screens/alerts_screen.dart';
import 'package:fish_spot_app/screens/profile_screen.dart';
import 'package:fish_spot_app/screens/home_screen.dart';

void main() => runApp(const FishingApp());

class FishingApp extends StatelessWidget {
  const FishingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Fishing',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F8FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF007F89),
        ),
      ),
      home: const FishingHome(),
    );
  }
}

class FishingHome extends StatefulWidget {
  const FishingHome({super.key});

  @override
  State<FishingHome> createState() => _FishingHomeState();
}

class _FishingHomeState extends State<FishingHome> {
  int _currentIndex = 0; // Starts on Profile so you can verify it immediately; set to 0 or 1 if preferred
  bool _highConfidenceOnly = false;

  final List<FishingAlert> _alerts = [
    FishingAlert(
      id: 'a1',
      title: 'High-Density Fish Spot Detected',
      description: 'Strong school signal near Negombo West Reef.',
      timeAgo: '5 mins ago',
    ),
    FishingAlert(
      id: 'a2',
      title: 'Moderate Wind Advisory',
      description: 'Gusts up to 22 knots expected offshore this evening.',
      timeAgo: '32 mins ago',
      isWarning: true,
    ),
  ];

  int get _unreadCount => _alerts.where((a) => !a.isRead).length;

  void showNotification() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('You have $_unreadCount unread fishing alerts.'),
        backgroundColor: const Color(0xFF007F89),
      ),
    );
  }

  void _markAllRead() {
    setState(() {
      for (final alert in _alerts) {
        alert.isRead = true;
      }
    });
  }

  void _toggleRead(String id) {
    setState(() {
      final item = _alerts.firstWhere((a) => a.id == id);
      item.isRead = !item.isRead;
    });
  }

  void _dismissAlert(String id) {
    setState(() {
      _alerts.removeWhere((a) => a.id == id);
    });
  }

  void _addSampleAlert() {
    setState(() {
      final num = _alerts.length + 1;
      _alerts.insert(
        0,
        FishingAlert(
          id: 'a_${DateTime.now().millisecondsSinceEpoch}',
          title: 'New Spot Ping #$num',
          description: 'Updated sonar/spot cluster detected near North Offshore Shelf.',
          timeAgo: 'Just now',
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeScreen(),
      const MapScreen(),
      AlertsScreen(
        alerts: _alerts,
        onMarkAllRead: _markAllRead,
        onToggleRead: _toggleRead,
        onDismiss: _dismissAlert,
        onAddSampleAlert: _addSampleAlert,
      ),
      ProfileScreen(
        savedSpotsCount: 3,
        activeAlertsCount: _alerts.length,
        onOpenAlerts: () => setState(() => _currentIndex = 2),
        onZoneChanged: (zone) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Primary coastal zone set to $zone')),
          );
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.waves, color: Color(0xFF007F89)),
            SizedBox(width: 8),
            Text(
              'Smart Fishing',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF164653),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Alerts',
            onPressed: () => setState(() => _currentIndex = 2),
            icon: Badge(
              isLabelVisible: _unreadCount > 0,
              label: Text('$_unreadCount'),
              child: const Icon(Icons.notifications_none),
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Map',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _unreadCount > 0,
              label: Text('$_unreadCount'),
              child: const Icon(Icons.notifications_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: _unreadCount > 0,
              label: Text('$_unreadCount'),
              child: const Icon(Icons.notifications),
            ),
            label: 'Alerts',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Today\'s Sea & Spot Summary',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                const Text('3 active fish spots detected around Negombo coastal waters.'),
                const SizedBox(height: 12),
                Row(
                  children: [
                    conditionCard('Sea State', 'Calm–Moderate'),
                    const SizedBox(width: 10),
                    conditionCard('Wind', '14 knots E'),
                    const SizedBox(width: 10),
                    conditionCard('Water Temp', '28.6°C'),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        SwitchListTile(
          title: const Text('Prioritize High-Confidence Spots'),
          value: _highConfidenceOnly,
          onChanged: (val) => setState(() => _highConfidenceOnly = val),
        ),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: () => setState(() => _currentIndex = 1),
          icon: const Icon(Icons.map),
          label: const Text('Open Fishing Map'),
        ),
      ],
    );
  }

  Widget conditionCard(String title, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFF3F8FA),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              value,
              style: const TextStyle(
                color: Colors.blueGrey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}