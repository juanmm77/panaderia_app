import 'package:flutter/material.dart';

void main() => runApp(const PanaderiaApp());

class PanaderiaApp extends StatelessWidget {
  const PanaderiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFFB45309); // naranja/ámbar panadería
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: const Color(0xFFFFFBF5),
        appBarTheme: AppBarTheme(
          centerTitle: false, // Alineado a la izquierda para el logo
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: colorScheme.onSurface,
          titleTextStyle: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: colorScheme.onSurface,
            letterSpacing: 0.2,
          ),
        ),
        textTheme: const TextTheme(
          headlineSmall: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
          titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          bodyMedium: TextStyle(fontSize: 14, height: 1.25),
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: colorScheme.outlineVariant),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: colorScheme.outlineVariant),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: colorScheme.primary, width: 2),
          ),
        ),
      ),
      home: const MenuPrincipal(),
    );
  }
}

// --- MODELO DE DATOS ---
class Ingrediente {
  final String nombre;
  final double ratio; 
  final String unidad;
  const Ingrediente(this.nombre, this.ratio, {this.unidad = 'gr'});
}

class ProductoPanaderia {
  final String nombre;
  final List<Ingrediente> ingredientes;
  final List<String> pasos;

  const ProductoPanaderia(this.nombre, this.ingredientes, this.pasos);
}

// --- BASE DE DATOS ---
const List<ProductoPanaderia> listaProductos = [
  ProductoPanaderia('Pan',
      [Ingrediente('Sal', 20), Ingrediente('Levadura', 1), Ingrediente('Aditivo', 3)],
      [
        'Mezclar la harina, sal y aditivo en la amasadora. Encenderla y programar 15 minutos.',
        'A los 5 minutos echar la levadura.',
        'Cuando la masa esté lista, cortarla en trozos y sobarla. Cada porción debe tener 12 vueltas en la sobadora.',
        'Una vez sobada, colocar la masa en una mesa plana.',
        'Cortar en tiras e introducir en la trinchadora hasta acabar.'
      ]),
  ProductoPanaderia('Tortitas raspaditas',
      [
        Ingrediente('Sal', 30),
        Ingrediente('Azúcar', 10),
        Ingrediente('Grasa', 100),
        Ingrediente('Manteca', 30)
      ],
      [
        'Colocar los ingredientes en la amasadora y encenderla por 15 minutos.',
        'Cuando la masa esté lista, cortarla en trozos y pasarlos por la sobadora.',
        'Cortar tiras y luego trozos de 90 a 100gr.',
        'Hacer "bolita" cada trozo.',
        'Colocar en las latas con una distribución de 6x4.'
      ]),
  ProductoPanaderia('Tortitas de hojaldre', [Ingrediente('Sal', 20), Ingrediente('Levadura', 1)], [
    'Colocar los ingredientes en la amasadora y encenderla por 15 minutos.',
    'A los 5 minutos colocar la levadura.',
    'Una vez que la masa esté lista, hacer hojaldrado simple.',
    'Cortar en cuadrados.',
    'Colocar en las latas con una distribución de 6x4.'
  ]),
  ProductoPanaderia('Tortitas pinchadas',
      [Ingrediente('Sal', 25), Ingrediente('Manteca', 5), Ingrediente('Levadura', 1)],
      [
        'Colocar los ingredientes en la amasadora y encenderla por 15 minutos.',
        'A los 5 minutos colocar la levadura.',
        'Una vez que la masa esté lista, sobarla y luego pincharla con el palo especial.',
        'Cortarla en cuadrados.',
        'Colocar en las latas con una distribución de 6x4.'
      ]),
  ProductoPanaderia('Facturas',
      [Ingrediente('Premezcla', 500), Ingrediente('Azúcar', 20), Ingrediente('Levadura', 2)],
      [
        'Colocar los ingredientes en la amasadora y encenderla por 15 minutos.',
        'A los 5 minutos colocar la levadura.',
        'Una vez que la masa esté lista, hacer hojaldrado simple.',
        'Cortar en tiras y luego en rectángulos.',
        'Armar estilo deseado (medialuna, moño o pañuelo).',
        'Colocar en latas con distribución de 7x5.'
      ]),
  ProductoPanaderia('Pan de salvado',
      [
        Ingrediente('Salvado', 200),
        Ingrediente('Sal', 18),
        Ingrediente('Aceite', 60, unidad: 'ml'),
        Ingrediente('Colorante Negro', 4, unidad: 'gotas'),
        Ingrediente('Colorante Amarillo', 6, unidad: 'gotas'),
        Ingrediente('Esencia Manteca', 5, unidad: 'ml')
      ],
      [
        'En una jarra, preparar la mezcla líquida (colorantes, aceite y esencias).',
        'Colocar los ingredientes en la amasadora y encenderla por 15 minutos.',
        'A los 5 minutos colocar la levadura.',
        'Cortar en trozos y sobarla (12 vueltas por porción).',
        'Colocar la masa sobada en una mesa plana.',
        'Cortar en tiras e introducir en la trinchadora hasta acabar.'
      ]),
];

// --- WIDGETS AUX ---
class _GradientHeader extends StatelessWidget {
  final Widget child;
  const _GradientHeader({required this.child});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            cs.primaryContainer.withOpacity(0.75),
            cs.secondaryContainer.withOpacity(0.55),
            Colors.transparent,
          ],
        ),
      ),
      child: child,
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: cs.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: cs.onPrimaryContainer),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(color: cs.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

String _formatCantidad(double v) {
  final rounded = v.roundToDouble();
  if ((v - rounded).abs() < 0.000001) return rounded.toStringAsFixed(0);
  return v.toStringAsFixed(1);
}

// --- PANTALLA PRINCIPAL ---
class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: _GradientHeader(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
            child: ListView(
              children: [
                Row(
                  children: [
                    Image.asset(
                      'assets/logo.png',
                      height: 32,
                      width: 32,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => 
                        const Icon(Icons.bakery_dining_rounded, size: 32),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Panadería "El Altísimo"',
                        style: Theme.of(context).textTheme.headlineSmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text('🥖', style: TextStyle(fontSize: 18)),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'Calculá ingredientes por KG de harina y consultá recetas paso a paso.',
                  style: TextStyle(
                    color: cs.onSurfaceVariant,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 18),

                _ActionCard(
                  title: 'Calculadora de ingredientes',
                  subtitle: 'Ingresás los KG y te devuelve las cantidades.',
                  icon: Icons.calculate_rounded,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MenuProductos(esCalculadora: true)),
                  ),
                ),
                _ActionCard(
                  title: 'Recetas',
                  subtitle: 'Procesos reales, paso por paso.',
                  icon: Icons.menu_book_rounded,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MenuProductos(esCalculadora: false)),
                  ),
                ),

                const SizedBox(height: 16),
                Text('Productos', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 10),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: listaProductos
                      .map(
                        (p) => Chip(
                          label: Text(p.nombre),
                          avatar: Icon(Icons.local_dining_rounded, size: 18, color: cs.onSurfaceVariant),
                          side: BorderSide(color: cs.outlineVariant),
                          backgroundColor: Colors.white,
                        ),
                      )
                      .toList(),
                ),

                const SizedBox(height: 16),
                Center(
                  child: Text(
                    'Productos cargados: ${listaProductos.length}',
                    style: TextStyle(
                      color: cs.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- MENÚ DE PRODUCTOS ---
class MenuProductos extends StatelessWidget {
  final bool esCalculadora;
  const MenuProductos({super.key, required this.esCalculadora});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        // EXPLICACIÓN: Se quitó el logo del 'leading' para que aparezca la flecha de atrás.
        // Se puso el logo dentro del 'title' usando un Row.
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/logo.png',
              height: 28,
              width: 28,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
            ),
            const SizedBox(width: 8),
            Text(esCalculadora ? 'Calculadora' : 'Recetas'),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
        child: ListView.separated(
          itemCount: listaProductos.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final p = listaProductos[index];
            return Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => esCalculadora
                        ? PantallaCalculadora(producto: p)
                        : PantallaDetalleReceta(producto: p),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: esCalculadora ? cs.primaryContainer : cs.secondaryContainer,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          // CAMBIO AQUÍ: Ahora siempre usa Icons.calculate para la calculadora
                          esCalculadora ? Icons.calculate : Icons.receipt_long,
                          color: esCalculadora ? cs.onPrimaryContainer : cs.onSecondaryContainer,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(p.nombre, style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text(
                              esCalculadora
                                  ? 'Ingredientes: ${p.ingredientes.length}'
                                  : 'Pasos: ${p.pasos.length}',
                              style: TextStyle(color: cs.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// --- PANTALLA DETALLE RECETA ---
class PantallaDetalleReceta extends StatelessWidget {
  final ProductoPanaderia producto;
  const PantallaDetalleReceta({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/logo.png',
              height: 24,
              width: 24,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            Text(producto.nombre),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
        child: ListView.separated(
          itemCount: producto.pasos.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final paso = producto.pasos[index];
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: cs.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            color: cs.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        paso,
                        style: const TextStyle(fontSize: 14, height: 1.25),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// --- PANTALLA CALCULADORA ---
class PantallaCalculadora extends StatefulWidget {
  final ProductoPanaderia producto;
  const PantallaCalculadora({super.key, required this.producto});

  @override
  State<PantallaCalculadora> createState() => _PantallaCalculadoraState();
}

class _PantallaCalculadoraState extends State<PantallaCalculadora> {
  double kgHarina = 0;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/logo.png',
              height: 24,
              width: 24,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            Text('Calc: ${widget.producto.nombre}'),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Harina', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 10),
                    TextField(
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Harina necesaria',
                        prefixIcon: Icon(Icons.scale_rounded),
                        suffixText: 'kg',
                      ),
                      onChanged: (v) => setState(() => kgHarina = double.tryParse(v.replaceAll(',', '.')) ?? 0),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.info_outline_rounded, size: 18, color: cs.onSurfaceVariant),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Se calcula en base a “ratio por 1kg de harina”.',
                            style: TextStyle(color: cs.onSurfaceVariant),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: Text(
                    'Ingredientes a añadir',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: cs.secondaryContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '${widget.producto.ingredientes.length} items',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: cs.onSecondaryContainer,
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 10),

            Expanded(
              child: ListView.separated(
                itemCount: widget.producto.ingredientes.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final ing = widget.producto.ingredientes[index];
                  final cant = ing.ratio * kgHarina;

                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: cs.primaryContainer,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(Icons.restaurant_rounded, color: cs.onPrimaryContainer),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(ing.nombre, style: Theme.of(context).textTheme.titleMedium),
                                const SizedBox(height: 4),
                                Text(
                                  'Ratio: ${_formatCantidad(ing.ratio)} ${ing.unidad} / 1kg',
                                  style: TextStyle(color: cs.onSurfaceVariant),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              color: cs.tertiaryContainer,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              '${_formatCantidad(cant)} ${ing.unidad}',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w900,
                                color: cs.onTertiaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}