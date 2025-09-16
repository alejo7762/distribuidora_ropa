import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/inventario_screen.dart';
import 'screens/ventas_screen.dart';
import 'screens/clientes_screen.dart';
import 'screens/colaboradores_screen.dart';
import 'screens/reportes_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Distribuidora de Ropa',
      theme: ThemeData(
        fontFamily: 'Arial',
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomeScreen(),
      routes: {
        '/inventario': (_) => const InventarioScreen(),
        '/ventas': (_) => const VentasScreen(),
        '/clientes': (_) => const ClientesScreen(),
        '/colaboradores': (_) => const ColaboradoresScreen(),
        '/reportes': (_) => const ReportesScreen(),
      },
    );
  }
}
