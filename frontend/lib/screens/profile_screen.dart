import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  final int savedSpotsCount;
  final int activeAlertsCount;
  final VoidCallback onOpenAlerts;
  final ValueChanged<String>? onZoneChanged;

  const ProfileScreen({
    super.key,
    required this.savedSpotsCount,
    required this.activeAlertsCount,
    required this.onOpenAlerts,
    this.onZoneChanged,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _spotAlertsEnabled = true;
  bool _weatherWarningsEnabled = true;
  bool _useMetricDepth = true;
  String _homeZone = 'Negombo';

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.teal.shade100,
                  child: Icon(
                    Icons.person,
                    size: 30,
                    color: Colors.teal.shade800,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Coastal Angler',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 2),
                      Text('Primary Zone: $_homeZone'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Text(
                        '${widget.savedSpotsCount}',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.teal.shade800,
                            ),
                      ),
                      const Text('Map Spots'),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Card(
                child: InkWell(
                  onTap: widget.onOpenAlerts,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Text(
                          '${widget.activeAlertsCount}',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.orange.shade800,
                              ),
                        ),
                        const Text('Alerts'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Text(
          'Preferences',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 6),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.location_on_outlined),
                title: const Text('Home Coastal Zone'),
                subtitle: Text(_homeZone),
                trailing: DropdownButton<String>(
                  value: _homeZone,
                  underline: const SizedBox.shrink(),
                  items: const [
                    DropdownMenuItem(value: 'Negombo', child: Text('Negombo')),
                    DropdownMenuItem(value: 'Galle', child: Text('Galle')),
                    DropdownMenuItem(value: 'Trincomalee', child: Text('Trincomalee')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _homeZone = value);
                      widget.onZoneChanged?.call(value);
                    }
                  },
                ),
              ),
              const Divider(height: 1),
              SwitchListTile(
                secondary: const Icon(Icons.straighten),
                title: const Text('Depth in Meters (m)'),
                subtitle: Text(_useMetricDepth ? 'Using meters (m)' : 'Using fathoms (ftm)'),
                value: _useMetricDepth,
                onChanged: (val) => setState(() => _useMetricDepth = val),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Notifications',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 6),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.set_meal),
                title: const Text('Fish Spot Detection Alerts'),
                value: _spotAlertsEnabled,
                onChanged: (val) => setState(() => _spotAlertsEnabled = val),
              ),
              const Divider(height: 1),
              SwitchListTile(
                secondary: const Icon(Icons.air),
                title: const Text('Offshore Wind & Weather Warnings'),
                value: _weatherWarningsEnabled,
                onChanged: (val) => setState(() => _weatherWarningsEnabled = val),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const ListTile(
          leading: Icon(Icons.info_outline),
          title: Text('Smart Fishing'),
          subtitle: Text('Version 1.0.0 • Flutter Web Preview'),
        ),
      ],
    );
  }
}