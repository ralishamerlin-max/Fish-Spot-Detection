import 'package:flutter/material.dart';

class FishingAlert {
  final String id;
  final String title;
  final String description;
  final String timeAgo;
  final bool isWarning;
  bool isRead;

  FishingAlert({
    required this.id,
    required this.title,
    required this.description,
    required this.timeAgo,
    this.isWarning = false,
    this.isRead = false,
  });
}

class AlertsScreen extends StatefulWidget {
  final List<FishingAlert> alerts;
  final VoidCallback onMarkAllRead;
  final ValueChanged<String> onToggleRead;
  final ValueChanged<String> onDismiss;
  final VoidCallback onAddSampleAlert;

  const AlertsScreen({
    super.key,
    required this.alerts,
    required this.onMarkAllRead,
    required this.onToggleRead,
    required this.onDismiss,
    required this.onAddSampleAlert,
  });

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  bool _warningsOnly = false;

  @override
  Widget build(BuildContext context) {
    final displayedAlerts = _warningsOnly
        ? widget.alerts.where((a) => a.isWarning).toList()
        : widget.alerts;

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('Warnings Only'),
                  selected: _warningsOnly,
                  onSelected: (val) => setState(() => _warningsOnly = val),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: widget.alerts.any((a) => !a.isRead)
                      ? widget.onMarkAllRead
                      : null,
                  icon: const Icon(Icons.done_all, size: 18),
                  label: const Text('Mark all read'),
                ),
              ],
            ),
          ),
          Expanded(
            child: displayedAlerts.isEmpty
                ? const Center(
                    child: Text('No alerts to show right now.'),
                  )
                : ListView.builder(
                    itemCount: displayedAlerts.length,
                    itemBuilder: (context, index) {
                      final alert = displayedAlerts[index];
                      return Dismissible(
                        key: ValueKey(alert.id),
                        direction: DismissDirection.endToStart,
                        onDismissed: (_) => widget.onDismiss(alert.id),
                        background: Container(
                          color: Colors.red.shade600,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        child: Card(
                          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                          color: alert.isRead ? null : Colors.teal.withValues(alpha: 0.07),
                          child: ListTile(
                            onTap: () => widget.onToggleRead(alert.id),
                            leading: CircleAvatar(
                              backgroundColor: alert.isWarning
                                  ? Colors.orange.shade100
                                  : Colors.teal.shade100,
                              child: Icon(
                                alert.isWarning
                                    ? Icons.warning_amber_rounded
                                    : Icons.notifications_active,
                                color: alert.isWarning
                                    ? Colors.orange.shade800
                                    : Colors.teal.shade800,
                              ),
                            ),
                            title: Text(
                              alert.title,
                              style: TextStyle(
                                fontWeight:
                                    alert.isRead ? FontWeight.normal : FontWeight.bold,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 2),
                                Text(alert.description),
                                const SizedBox(height: 4),
                                Text(
                                  alert.timeAgo,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                            trailing: alert.isRead
                                ? null
                                : const Icon(Icons.circle, size: 10, color: Colors.teal),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: widget.onAddSampleAlert,
        icon: const Icon(Icons.add_alert),
        label: const Text('Test Alert'),
      ),
    );
  }
}