import 'package:hive/hive.dart';
import '../models/cart_item_model.dart';

class HiveService {
  static final Box<CartItemModel> _box = Hive.box<CartItemModel>('cartBox');

  static void addToCart(CartItemModel newItem) {
    final existingItems = _box.values.where(
      (item) => item.gameId == newItem.gameId && item.username == newItem.username
    );

    if (existingItems.isNotEmpty) {
      final existingItem = existingItems.first;
      existingItem.quantity += newItem.quantity;
      existingItem.save();
    } else {
      _box.add(newItem);
    }
  }

  static List<CartItemModel> getCartItems(String username) {
    return _box.values.where((item) => item.username == username).toList();
  }

  static void updateQuantity(CartItemModel item, int delta) {
    item.quantity += delta;
    if (item.quantity < 1) {
      item.delete();
    } else {
      item.save();
    }
  }
}