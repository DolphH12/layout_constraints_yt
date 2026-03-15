import 'package:flutter/material.dart';

class LabeledBox extends StatelessWidget {
  const LabeledBox({super.key, required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(label, style: TextStyle(fontWeight: .bold)),
            SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }
}
