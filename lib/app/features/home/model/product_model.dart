class ProductModel {
  int? id;
  String? title;
  String? slug;
  int? price;
  String? description;
  List<String>? images;
  String? creationAt;
  String? updatedAt;

  ProductModel({
    this.id,
    this.title,
    this.slug,
    this.price,
    this.description,
    this.images,
    this.creationAt,
    this.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      slug: json['slug'],
      price: json['price'],
      description: json['description'],
      images: List<String>.from(json['images']),
      creationAt: json['creationAt'],
      updatedAt: json['updatedAt'],
    );
  }

  // Método para criar um produto (para POST)
  Map<String, dynamic> toCreateJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['price'] = price;
    data['description'] = description;
    data['categoryId'] = 1;
    data['images'] = images;
    return data;
  }

  Map<String, dynamic> toJson() {
    return{
      'title': title,
      'price': price,
      'description': description,
      'categoryId': 1,
      'images': images,
    };
  }
}
