import 'package:hive/hive.dart';

class CartItemModel extends HiveObject {
  String username;
  String gameId;
  String gameName;
  String imageUrl;
  int quantity;

  CartItemModel({
    required this.username,
    required this.gameId,
    required this.gameName,
    required this.imageUrl,
    required this.quantity,
  });
}

class CartItemModelAdapter extends TypeAdapter<CartItemModel> {
  @override
  final int typeId = 0;

  @override
  CartItemModel read(BinaryReader reader) {
    return CartItemModel(
      username: reader.readString(),
      gameId: reader.readString(),
      gameName: reader.readString(),
      imageUrl: reader.readString(),
      quantity: reader.readInt(),
    );
  }

  @override
  void write(BinaryWriter writer, CartItemModel obj) {
    writer.writeString(obj.username);
    writer.writeString(obj.gameId);
    writer.writeString(obj.gameName);
    writer.writeString(obj.imageUrl);
    writer.writeInt(obj.quantity);
  }
}