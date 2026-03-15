import 'package:flutter/material.dart';

class BadFixedUi extends StatelessWidget {
  const BadFixedUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lado Malo')),
      body: Center(
        child: Container(
          width: 360,
          height: 1000,
          padding: EdgeInsets.all(16),
          color: Colors.blueGrey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tarjeta 1',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
              SizedBox(height: 12),
              Text(
                'Texto largo que en pantallas pequeñas se puede explotar mucho porque es increible...',
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(height: 12),
              Text(
                'Tarjeta 2',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
              SizedBox(height: 12),
              Text(
                'Otro texto largo que en pantallas pequeñas se puede explotar mucho porque es increible...',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
