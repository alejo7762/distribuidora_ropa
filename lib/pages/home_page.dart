import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber[100],
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.home, color: Colors.brown[900]),
            const SizedBox(width: 8),
            const Text("Inicio"),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.person_outline, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Banner principal
            Container(
              width: double.infinity,
              color: Colors.brown[700],
              padding: const EdgeInsets.all(20),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Distribuidora de Ropa",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Conocenos y prueba nuestras prendas para que confirmes "
                    "la calidad de nuestros productos con tus propios ojos",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Tarjetas de módulos
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _buildCard(Icons.inventory, "Inventario", context),
                  _buildCard(Icons.shopping_cart, "Ventas", context),
                  _buildCard(Icons.people, "Clientes", context),
                  _buildCard(Icons.group, "Colaboradores", context),
                  _buildCard(Icons.bar_chart, "Reportes", context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Función para crear cada tarjeta
  Widget _buildCard(IconData icon, String title, BuildContext context) {
    return SizedBox(
      width: 160,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: Colors.brown.shade300),
        ),
        color: Colors.amber[50],
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 40, color: Colors.brown[700]),
              const SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.brown[900],
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Body text for whatever you'd like to say. Add main takeaway points, quotes, anecdotes...",
                style: TextStyle(fontSize: 12),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[400],
                  ),
                  child: const Text("Ver Información"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
