import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/cart_item_model.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';
import '../services/auth_service.dart';
import '../services/hive_service.dart';
import '../views/main_view.dart';
import '../views/login_view.dart';

class AuthController extends GetxController {
  final usernameCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  var isPasswordHidden = true.obs;

  void togglePasswordVisibility() => isPasswordHidden.value = !isPasswordHidden.value;

  Future<void> login() async {
    final username = usernameCtrl.text.trim();
    final password = passwordCtrl.text.trim();

    if (username.isEmpty || password.isEmpty) {
      Get.snackbar('Error', 'Username dan Password tidak boleh kosong', backgroundColor: Colors.redAccent, colorText: Colors.white);
      return;
    }
    if (username.length < 5) {
      Get.snackbar('Error', 'Username minimal 5 karakter', backgroundColor: Colors.redAccent, colorText: Colors.white);
      return;
    }
    if (password != '188') {
      Get.snackbar('Error', 'Password tidak valid', backgroundColor: Colors.redAccent, colorText: Colors.white);
      return;
    }

    await AuthService.saveLoginSession(username);
    Get.offAll(() => MainView());
  }

  Future<void> logout() async {
    await AuthService.clearSession();
    Get.offAll(() => LoginView());
  }
}

class MainController extends GetxController {
  var currentIndex = 0.obs;
  void changePage(int index) => currentIndex.value = index;
}

class HomeController extends GetxController {
  var isLoading = true.obs;
  var games = <ProductModel>[].obs;
  var username = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadData();
  }

  Future<void> _loadData() async {
    isLoading(true);
    username.value = await AuthService.getUsername();
    games.value = await ApiService.fetchGames();
    isLoading(false);
  }
}

class DetailController extends GetxController {
  var quantity = 1.obs;

  void increment() => quantity.value++;
  void decrement() {
    if (quantity.value > 1) quantity.value--;
  }

  Future<void> addToCart(ProductModel game) async {
    final username = await AuthService.getUsername();
    final newItem = CartItemModel(
      username: username,
      gameId: game.id,
      gameName: game.name,
      imageUrl: game.backgroundImage ?? '',
      quantity: quantity.value,
    );

    HiveService.addToCart(newItem);
    Get.back();
    Get.snackbar('Sukses', 'Item berhasil ditambahkan ke keranjang', backgroundColor: Colors.green, colorText: Colors.white);
  }
}

class CartController extends GetxController {
  var cartItems = <CartItemModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  Future<void> loadCart() async {
    final username = await AuthService.getUsername();
    cartItems.value = HiveService.getCartItems(username);
  }

  int get totalQuantity => cartItems.fold(0, (sum, item) => sum + item.quantity);

  void updateQuantity(CartItemModel item, int delta) {
    HiveService.updateQuantity(item, delta);
    loadCart();
  }
}