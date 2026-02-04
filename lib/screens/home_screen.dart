import 'package:flutter/material.dart';
import '../models/plant.dart';
import '../widgets/plant_card.dart';
import 'plant_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  

  @override
  Widget build(BuildContext context) {
    final List<Plant> plants = [
      Plant(
        id: 1,
        name: 'Сакура',
        price: 1500,
        description: 'Красивое декоративное растение',
        imageUrl:
            'https://images.unsplash.com/photo-1523413651479-597eb2da0ad6',
      ),
      Plant(
        id: 2,
        name: 'Бонсай',
        price: 2200,
        description: 'Миниатюрное дерево',
        imageUrl:
            'https://images.unsplash.com/photo-1501004318641-b39e6451bec6',
      ),
      Plant(
        id: 3,
        name: 'Орхидея',
        price: 1800,
        description: 'Красивый цветок с нежными лепестками',
        imageUrl:
            'https://images.unsplash.com/photo-1524594157367-5b0d66cfd8ec',
      ),
      Plant(
        id: 4,
        name: 'Фикус',
        price: 2000,
        description: 'Зелёное комнатное растение',
        imageUrl:
            'https://images.unsplash.com/photo-1596888350910-7d7f3edee8e6',
      ),
    ];
    
    

    return Scaffold(
      appBar: AppBar(
        title: const Text('🌱 SakuraPlants'),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: plants.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) {
          final plant = plants[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PlantDetailScreen(plant: plant),
                ),
              );
            },
            child: PlantCard(plant: plant),
          );
        },
      ),
    );
    
  }
}
