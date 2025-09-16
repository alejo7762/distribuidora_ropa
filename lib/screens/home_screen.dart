import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // 🔹 Barra superior
          Container(
            color: const Color(0xFFFDECC8), // amarillo claro
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                NavButton(icon: Icons.home, label: "Inicio"),
                NavButton(icon: Icons.inventory, label: "Inventario"),
                NavButton(icon: Icons.shopping_cart, label: "Ventas"),
                NavButton(icon: Icons.people, label: "Clientes"),
                NavButton(icon: Icons.group, label: "Colaboradores"),
                NavButton(icon: Icons.bar_chart, label: "Reportes"),
              ],
            ),
          ),

          // 🔹 Banner
          Container(
            color: const Color(0xFF7B2D26), // rojo vino
            width: double.infinity,
            padding: const EdgeInsets.all(32),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Distribuidora de Ropa",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Conocenos y prueba nuestras prendas para que confirmes la calidad de nuestros productos con tus propios ojos",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),

          // 🔹 Tarjetas
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.2,
                children: [
                  _buildCard(
                    context,
                    Icons.inventory,
                    "Inventario",
                    "Body text for whatever you'd like to say...",
                    "/inventario",
                  ),
                  _buildCard(
                    context,
                    Icons.shopping_cart,
                    "Ventas",
                    "Body text for whatever you'd like to say...",
                    "/ventas",
                  ),
                  _buildCard(
                    context,
                    Icons.people,
                    "Clientes",
                    "Body text for whatever you'd like to say...",
                    "/clientes",
                  ),
                  _buildCard(
                    context,
                    Icons.group,
                    "Colaboradores",
                    "Body text for whatever you'd like to say...",
                    "/colaboradores",
                  ),
                  _buildCard(
                    context,
                    Icons.bar_chart,
                    "Reportes",
                    "Body text for whatever you'd like to say...",
                    "/reportes",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context, IconData icon, String title,
      String description, String route) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
        side: const BorderSide(color: Color(0xFF7B2D26)),
      ),
      elevation: 2,
      color: const Color(0xFFFDECC8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 28, color: Colors.black87),
            const SizedBox(height: 8),
            Text(title,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Text(description,
                style: const TextStyle(fontSize: 12, color: Colors.black54)),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[400],
              ),
              onPressed: () {
                Navigator.pushNamed(context, route);
              },
              child: const Text("Ver Información"),
            ),
          ],
        ),
      ),
    );
  }
}

class NavButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const NavButton({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 24, color: Colors.black87),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
