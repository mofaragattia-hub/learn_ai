import 'tool.dart';

class Category {
  final String id;
  final LocalizedString name;
  final String iconName;
  final LocalizedString description;

  Category({
    required this.id,
    required this.name,
    required this.iconName,
    required this.description,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: Map<String, String>.from(json['name']),
      iconName: json['icon_name'],
      description: Map<String, String>.from(json['description']),
    );
  }
}
