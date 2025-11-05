class CookingTip {
  final String id;
  final String title;
  final String description;
  final String iconName;
  final String category;

  CookingTip({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    required this.category,
  });

  factory CookingTip.fromJson(Map<String, dynamic> json) {
    return CookingTip(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      iconName: json['iconName'] ?? '',
      category: json['category'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'iconName': iconName,
      'category': category,
    };
  }
}
