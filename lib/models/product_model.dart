class ProductModel {
  final String id;
  final String name;
  final String released;
  final String rating;
  final int ratingsCount;
  final int reviewsCount;
  final String updatedAt;
  final String? backgroundImage;

  ProductModel({
    required this.id,
    required this.name,
    required this.released,
    required this.rating,
    required this.ratingsCount,
    required this.reviewsCount,
    required this.updatedAt,
    this.backgroundImage,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      released: json['released'] ?? '',
      rating: json['rating']?.toString() ?? '0.0',
      ratingsCount: json['ratings_count'] ?? 0,
      reviewsCount: json['reviews_count'] ?? 0,
      updatedAt: json['updated_at'] ?? '',
      backgroundImage: json['background_image'],
    );
  }
}