import 'package:flutter/material.dart';
import 'package:layout_constraints_yt/widgets/demo_card.dart';
import 'package:layout_constraints_yt/widgets/labeled_box.dart';

class GoodConstraintsUi extends StatelessWidget {
  const GoodConstraintsUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Solución: Constraints + LayotuBuilder')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: LayoutBuilder(
          builder: (_, constraints) {
            //Espacio real deconstruccion.
            final maxW = constraints.maxWidth;
            final mediaW = MediaQuery.sizeOf(context).width;
            final isWide = maxW >= 700;

            return Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Ancho disponible: ${maxW.toStringAsFixed(0)} px',
                  style: TextStyle(fontWeight: .bold),
                ),
                Text(
                  'Tamaño completo: ${mediaW.toStringAsFixed(0)} px',
                  style: TextStyle(fontWeight: .bold),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: isWide
                      ? Row(
                          children: [
                            Expanded(
                              child: LabeledBox(
                                label: 'Columna A (Expanded)',
                                child: DemoCard(
                                  title: 'Contenido A',
                                  subtitle: 'Se adapta a tamaños fijos',
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: LabeledBox(
                                label: 'Columna B (Expanded)',
                                child: DemoCard(
                                  title: 'Contenido B',
                                  subtitle: 'Si hay espacio, soy otra columna',
                                ),
                              ),
                            ),
                          ],
                        )
                      : ListView(
                          children: [
                            LabeledBox(
                              label: 'Columna unica (ListView)',
                              child: DemoCard(
                                title: 'Contenido A',
                                subtitle: 'En pantallas angostas, apilo',
                              ),
                            ),
                            const SizedBox(height: 12),
                            LabeledBox(
                              label: 'Columna unica (ListView)',
                              child: DemoCard(
                                title: 'Contenido B',
                                subtitle: 'Todo Fluye',
                              ),
                            ),
                          ],
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
