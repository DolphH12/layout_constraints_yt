import 'package:flutter/material.dart';
import 'package:layout_constraints_yt/good_constraints_ui.dart';

import 'bad_fixed_ui.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Constraints Mindset')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          FilledButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => BadFixedUi()),
            ),
            child: const Text('Lado Malo: UI Fija'),
          ),
          SizedBox(height: 15),
          FilledButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => GoodConstraintsUi()),
            ),
            child: const Text('Lado Maravilloso'),
          ),
        ],
      ),
    );
  }
}
