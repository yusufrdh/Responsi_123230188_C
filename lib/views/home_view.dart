import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controllers.dart';
import 'detail_view.dart';
import 'cart_view.dart';

class HomeView extends StatelessWidget {
  final HomeController homeC = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text('Hi, ${homeC.username.value}!')),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Get.to(() => CartView()),
          )
        ],
      ),
      body: Obx(() {
        if (homeC.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: homeC.games.length,
          itemBuilder: (context, index) {
            final game = homeC.games[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                title: Text(game.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text('ID: ${game.id}'),
                    Text('Released: ${game.released}'),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        Text(game.rating),
                      ],
                    )
                  ],
                ),
                onTap: () => Get.to(() => DetailView(game: game)),
              ),
            );
          },
        );
      }),
    );
  }
}