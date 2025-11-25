import '../models/fashion_item.dart';
import '../models/collection.dart';
import '../models/user.dart';
import '../utils/constants.dart';
import 'dart:math';

class DataService {
  static final DataService _instance = DataService._internal();
  factory DataService() => _instance;
  DataService._internal();
  
  final Random _random = Random();
  
  List<FashionItem> _fashionItems = [];
  List<Collection> _collections = [];
  User? _currentUser;
  List<String> _savedItemIds = [];
  
  void initialize() {
    _generateFashionItems();
    _generateCollections();
    _initializeUser();
  }
  
  void _generateFashionItems() {
    final titles = [
      'Y2K Butterfly Top',
      'Oversized Vintage Tee',
      'Cargo Pants Street Style',
      'Co-ord Set Minimalist',
      'Retro Sneakers Classic',
      'Chain Accessories Bold',
      'Denim Jacket Layered',
      'Platform Boots Edgy',
      'Mesh Top Trendy',
      'Wide Leg Jeans Comfort',
      'Cropped Hoodie Urban',
      'Statement Earrings',
      'Bucket Hat Casual',
      'Leather Jacket Rock',
      'Plaid Skirt Vintage',
      'Chunky Sneakers White',
      'Graphic Tee Bold',
      'High Waist Shorts',
      'Layered Necklaces',
      'Combat Boots Strong'
    ];
    
    final descriptions = [
      'Perfect for that Instagram-worthy look with a touch of Y2K nostalgia.',
      'Embrace the oversized trend with this comfortable and stylish piece.',
      'Street-style essential with utility pockets and relaxed fit.',
      'Coordinated set for effortless styling and maximum impact.',
      'Classic sneakers with a retro twist, perfect for any casual outfit.',
      'Statement accessories to elevate your everyday look.',
      'Versatile layering piece that adds edge to any outfit.',
      'Bold platform boots that make a statement with every step.',
      'Trendy mesh details for that perfect festival or party look.',
      'Comfortable wide-leg silhouette that\'s both chic and comfortable.',
    ];
    
    _fashionItems = List.generate(20, (index) {
      final category = AppConstants.categories[_random.nextInt(AppConstants.categories.length - 1) + 1];
      final styleType = AppConstants.trendingStyles[_random.nextInt(AppConstants.trendingStyles.length)];
      
      return FashionItem(
        id: 'item_${index + 1}',
        title: titles[index],
        description: descriptions[_random.nextInt(descriptions.length)],
        images: [
          AppConstants.fashionImages[_random.nextInt(AppConstants.fashionImages.length)],
          AppConstants.fashionImages[_random.nextInt(AppConstants.fashionImages.length)],
          AppConstants.fashionImages[_random.nextInt(AppConstants.fashionImages.length)],
        ],
        category: category,
        tags: _generateTags(category),
        styleType: styleType,
        isPopular: _random.nextBool(),
        price: '\$${(_random.nextInt(200) + 20)}',
      );
    });
  }
  
  List<String> _generateTags(String category) {
    final tagMap = {
      'Y2K': ['retro', 'nostalgic', 'colorful', 'bold'],
      'Streetwear': ['urban', 'edgy', 'comfortable', 'trendy'],
      'Oversized': ['relaxed', 'cozy', 'comfortable', 'loose'],
      'Co-ord Sets': ['matching', 'coordinated', 'effortless', 'chic'],
      'Cargos': ['utility', 'functional', 'casual', 'practical'],
      'Sneakers': ['athletic', 'casual', 'comfortable', 'versatile'],
      'Accessories': ['statement', 'decorative', 'stylish', 'accent'],
    };
    
    final baseTags = tagMap[category] ?? ['trendy', 'stylish', 'fashionable'];
    final shuffled = List<String>.from(baseTags)..shuffle(_random);
    return shuffled.take(2).toList();
  }
  
  void _generateCollections() {
    _collections = [
      Collection(
        id: 'col_1',
        name: 'Summer Vibes',
        description: 'Light and breezy outfits perfect for summer',
        items: _fashionItems.take(5).toList(),
        createdAt: DateTime.now().subtract(const Duration(days: 7)),
        coverImage: AppConstants.fashionImages[0],
      ),
      Collection(
        id: 'col_2',
        name: 'Street Style',
        description: 'Urban and edgy looks for everyday wear',
        items: _fashionItems.skip(5).take(4).toList(),
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        coverImage: AppConstants.fashionImages[1],
      ),
    ];
  }
  
  void _initializeUser() {
    _currentUser = User(
      id: 'user_1',
      name: 'Fashion Explorer',
      email: 'explorer@faadu.com',
      profileImage: AppConstants.defaultProfileImage,
      savedItemIds: [],
      notificationsEnabled: true,
      joinedAt: DateTime.now().subtract(const Duration(days: 30)),
    );
  }
  
  List<FashionItem> getFashionItems({String? category, String? query}) {
    var items = List<FashionItem>.from(_fashionItems);
    
    if (category != null && category != 'All') {
      items = items.where((item) => item.category == category).toList();
    }
    
    if (query != null && query.isNotEmpty) {
      items = items.where((item) => 
        item.title.toLowerCase().contains(query.toLowerCase()) ||
        item.description.toLowerCase().contains(query.toLowerCase()) ||
        item.tags.any((tag) => tag.toLowerCase().contains(query.toLowerCase()))
      ).toList();
    }
    
    return items;
  }
  
  List<FashionItem> getTrendingItems() {
    return _fashionItems.where((item) => item.isPopular).toList();
  }
  
  List<FashionItem> getSavedItems() {
    return _fashionItems.where((item) => _savedItemIds.contains(item.id)).toList();
  }
  
  List<Collection> getCollections() {
    return List<Collection>.from(_collections);
  }
  
  User? getCurrentUser() {
    return _currentUser;
  }
  
  FashionItem? getItemById(String id) {
    try {
      return _fashionItems.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }
  
  List<FashionItem> getRelatedItems(String itemId, {int limit = 4}) {
    final currentItem = getItemById(itemId);
    if (currentItem == null) return [];
    
    return _fashionItems
        .where((item) => 
            item.id != itemId && 
            (item.category == currentItem.category || 
             item.styleType == currentItem.styleType))
        .take(limit)
        .toList();
  }
  
  bool isItemSaved(String itemId) {
    return _savedItemIds.contains(itemId);
  }
  
  void toggleSaveItem(String itemId) {
    if (_savedItemIds.contains(itemId)) {
      _savedItemIds.remove(itemId);
    } else {
      _savedItemIds.add(itemId);
    }
    
    _currentUser = _currentUser?.copyWith(savedItemIds: List<String>.from(_savedItemIds));
  }
  
  void addCollection(Collection collection) {
    _collections.add(collection);
  }
  
  void updateCollection(Collection collection) {
    final index = _collections.indexWhere((c) => c.id == collection.id);
    if (index != -1) {
      _collections[index] = collection;
    }
  }
  
  void deleteCollection(String collectionId) {
    _collections.removeWhere((c) => c.id == collectionId);
  }
  
  void updateUser(User user) {
    _currentUser = user;
  }
  
  void updateNotificationSettings(bool enabled) {
    _currentUser = _currentUser?.copyWith(notificationsEnabled: enabled);
  }
}