// Card at the top of the main screen that summarizes the day:
// how many calories are left (or how far over the user is), a progress bar,
// and the maintenance / eaten numbers side by side.
import 'package:flutter/material.dart';

class CalorieSummaryCard extends StatelessWidget {
  const CalorieSummaryCard({
    super.key,
    required this.maintenance,
    required this.eaten,
  });

  final double maintenance;
  final int eaten;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final remaining = maintenance - eaten;
    final isOver = remaining < 0;
    // Progress bar fills as food is eaten; clamp so it never overflows.
    final progress =
        maintenance <= 0 ? 0.0 : (eaten / maintenance).clamp(0.0, 1.0);
    // Switch to the error color once the user goes over their maintenance.
    final accent = isOver ? scheme.error : scheme.primary;

    return Card(
      elevation: 0,
      color: scheme.primaryContainer,
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              isOver ? 'Over by' : 'Remaining today',
              key: const Key("RemainingLabel"),
              style: textTheme.labelLarge
                  ?.copyWith(color: scheme.onPrimaryContainer),
            ),
            Text(
              '${remaining.abs().toStringAsFixed(0)} cal',
              key: const Key("RemainingText"),
              style: textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isOver ? scheme.error : scheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 10,
                color: accent,
                backgroundColor: scheme.surface,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: <Widget>[
                Expanded(
                  child: _SummaryStat(
                    icon: Icons.local_fire_department_outlined,
                    label: 'Maintenance',
                    value: '${maintenance.toStringAsFixed(0)} cal',
                    valueKey: const Key("MaintenanceText"),
                  ),
                ),
                Expanded(
                  child: _SummaryStat(
                    icon: Icons.restaurant_outlined,
                    label: 'Eaten today',
                    value: '$eaten cal',
                    valueKey: const Key("EatenText"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// One small icon + label + value group inside the summary card.
class _SummaryStat extends StatelessWidget {
  const _SummaryStat({
    required this.icon,
    required this.label,
    required this.value,
    required this.valueKey,
  });

  final IconData icon;
  final String label;
  final String value;
  final Key valueKey;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: <Widget>[
        Icon(icon, size: 20, color: scheme.onPrimaryContainer),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              label,
              style: textTheme.labelSmall
                  ?.copyWith(color: scheme.onPrimaryContainer),
            ),
            Text(
              value,
              key: valueKey,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: scheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ],
    );
  }
}