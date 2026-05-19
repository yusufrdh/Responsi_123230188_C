import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../controllers/app_controllers.dart';
import '../models/product_model.dart';

class DetailView extends StatelessWidget {
  final ProductModel game;
  final DetailController detailC = Get.put(DetailController());

  DetailView({required this.game}) {
    detailC.quantity.value = 1;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(game.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (game.backgroundImage != null)
              CachedNetworkImage(
                imageUrl: game.backgroundImage!,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(game.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      Text(' ${game.rating} (${game.ratingsCount} ratings)'),
                    ],
                  ),
                  const Divider(height: 32),
                  _buildInfoRow('Game ID', game.id),
                  _buildInfoRow('Tanggal Rilis', game.released),
                  _buildInfoRow('Jumlah Ulasan', '${game.reviewsCount} ulasan'),
                  _buildInfoRow('Terakhir Update', game.updatedAt),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Jumlah:', style: TextStyle(fontSize: 16)),
                      const SizedBox(width: 16),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            IconButton(icon: const Icon(Icons.remove), onPressed: detailC.decrement),
                            Obx(() => Text('${detailC.quantity.value}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                            IconButton(icon: const Icon(Icons.add), onPressed: detailC.increment),
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () => detailC.addToCart(game),
                      icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
                      label: const Text('Tambah ke Keranjang', style: TextStyle(fontSize: 16, color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text(label, style: const TextStyle(color: Colors.grey))),
          Expanded(child: Text(value, style: const TextStyle(fontWeight: FontWeight.w500))),
        ],
      ),
    );
  }
}