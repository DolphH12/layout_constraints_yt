import 'package:flutter/material.dart';

class DemoCard extends StatelessWidget {
  const DemoCard({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(title, style: TextStyle(fontSize: 20, fontWeight: .bold)),
            const SizedBox(height: 10),
            Text(subtitle),
          ],
        ),
      ),
    );
  }
}
