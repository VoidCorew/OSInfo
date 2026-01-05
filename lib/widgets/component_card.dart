import 'package:flutter/material.dart';

Widget componentPanel(
  BuildContext context, {
  required Widget iconWidget,
  required String title,
  required String subtitle,
  required String details,
  required Color color,
}) {
  final theme = Theme.of(context);

  return Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: [
        // Container(
        //   padding: const EdgeInsets.all(12),
        //   decoration: BoxDecoration(
        //     color: theme.colorScheme.onPrimaryContainer.withValues(alpha: 0.1),
        //     shape: BoxShape.circle,
        //   ),
        //   child: Icon(
        //     icon,
        //     size: 32,
        //     color: theme.colorScheme.onPrimaryContainer,
        //   ),
        // ),
        iconWidget,
        // Container(
        //   padding: const EdgeInsets.all(12),
        //   decoration: BoxDecoration(
        //     color: theme.colorScheme.onPrimaryContainer.withValues(alpha: 0.1),
        //     shape: BoxShape.circle,
        //   ),
        //   child: iconWidget,
        // ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: theme.colorScheme.onPrimaryContainer.withValues(
                    alpha: 0.7,
                  ),
                  letterSpacing: 1.1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                details,
                style: TextStyle(
                  fontSize: 14,
                  color: theme.colorScheme.onPrimaryContainer.withValues(
                    alpha: 0.8,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
