class FashionItem {
  final String id;
  final String title;
  final String description;
  final List<String> images;
  final String category;
  final List<String> tags;
  final String styleType;
  final bool isPopular;
  final String price;
  
  FashionItem({
    required this.id,
    required this.title,
    required this.description,
    required this.images,
    required this.category,
    required this.tags,
    required this.styleType,
    this.isPopular = false,
    this.price = '',
  });
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'images': images,
      'category': category,
      'tags': tags,
      'styleType': styleType,
      'isPopular': isPopular,
      'price': price,
    };
  }
  
  factory FashionItem.fromJson(Map<String, dynamic> json) {
    return FashionItem(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      category: json['category'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
      styleType: json['styleType'] ?? '',
      isPopular: json['isPopular'] ?? false,
      price: json['price'] ?? '',
    );
  }
}