class User {
  final String id;
  final String name;
  final String email;
  final String profileImage;
  final List<String> savedItemIds;
  final bool notificationsEnabled;
  final DateTime joinedAt;
  
  User({
    required this.id,
    required this.name,
    required this.email,
    this.profileImage = '',
    this.savedItemIds = const [],
    this.notificationsEnabled = true,
    required this.joinedAt,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'profileImage': profileImage,
      'savedItemIds': savedItemIds,
      'notificationsEnabled': notificationsEnabled,
      'joinedAt': joinedAt.toIso8601String(),
    };
  }
  
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      profileImage: json['profileImage'] ?? '',
      savedItemIds: List<String>.from(json['savedItemIds'] ?? []),
      notificationsEnabled: json['notificationsEnabled'] ?? true,
      joinedAt: DateTime.parse(json['joinedAt'] ?? DateTime.now().toIso8601String()),
    );
  }
  
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? profileImage,
    List<String>? savedItemIds,
    bool? notificationsEnabled,
    DateTime? joinedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImage: profileImage ?? this.profileImage,
      savedItemIds: savedItemIds ?? this.savedItemIds,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}