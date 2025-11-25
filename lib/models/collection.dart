import 'fashion_item.dart';

class Collection {
  final String id;
  final String name;
  final String description;
  final List<FashionItem> items;
  final DateTime createdAt;
  final String coverImage;
  
  Collection({
    required this.id,
    required this.name,
    required this.description,
    required this.items,
    required this.createdAt,
    this.coverImage = '',
  });
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'items': items.map((item) => item.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'coverImage': coverImage,
    };
  }
  
  factory Collection.fromJson(Map<String, dynamic> json) {
    return Collection(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      items: (json['items'] as List<dynamic>? ?? [])
          .map((item) => FashionItem.fromJson(item))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      coverImage: json['coverImage'] ?? '',
    );
  }
}