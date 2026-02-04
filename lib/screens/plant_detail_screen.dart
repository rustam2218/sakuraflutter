import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/plant.dart';
import '../providers/cart_provider.dart';

class PlantDetailScreen extends StatefulWidget {
  final Plant plant;

  const PlantDetailScreen({super.key, required this.plant});

  @override
  State<PlantDetailScreen> createState() => _PlantDetailScreenState();
}

class _PlantDetailScreenState extends State<PlantDetailScreen> {
  bool fav = false;

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF2E7D32);
    final cart = Provider.of<CartProvider>(context, listen: false);
    final plant = widget.plant;

    return Scaffold(
      appBar: AppBar(
        title: Text(plant.name),
        actions: [
          IconButton(
            icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
            onPressed: () => setState(() => fav = !fav),
          ),
        ],
      ),

      // Кнопка снизу как в макете
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
          child: SizedBox(
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                cart.addToCart(plant);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Добавлено в корзину!'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              child: const Text(
                'В КОРЗИНУ',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Фото с красивыми углами
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: AspectRatio(
              aspectRatio: 1.25,
              child: Image.network(
                plant.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFFECECEC),
                  alignment: Alignment.center,
                  child: const Icon(Icons.image_not_supported_outlined),
                ),
              ),
            ),
          ),

          const SizedBox(height: 14),

          // Название + цена
          Text(
            plant.name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          Text(
            '${plant.price} ₽',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: green,
            ),
          ),

          const SizedBox(height: 14),

          // Блок "Описание"
          const Text(
            'Описание',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(
            plant.description,
            style: const TextStyle(fontSize: 15, height: 1.35),
          ),

          const SizedBox(height: 18),

          // Маленькие "фишки" как в магазинах (визуально)
          Row(
            children: const [
              _InfoChip(icon: Icons.wb_sunny_outlined, text: 'Свет'),
              SizedBox(width: 10),
              _InfoChip(icon: Icons.water_drop_outlined, text: 'Полив'),
              SizedBox(width: 10),
              _InfoChip(icon: Icons.thermostat_outlined, text: 'Темп.'),
            ],
          ),

          const SizedBox(height: 80), // чтобы контент не прятался за кнопкой
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
