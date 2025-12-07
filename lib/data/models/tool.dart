import 'package:flutter/material.dart';

typedef LocalizedString = Map<String, String>;

extension LocalizedStringExtension on LocalizedString {
  String get(Locale locale) {
    return this[locale.languageCode] ?? this['en'] ?? '';
  }
}

class Tool {
  final String id;
  final String name;
  final LocalizedString description;
  final List<String> category;
  final String pricing;
  final String websiteUrl;
  final String iconAsset;

  Tool({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.pricing,
    required this.websiteUrl,
    required this.iconAsset,
  });

  factory Tool.fromJson(Map<String, dynamic> json) {
    return Tool(
      id: json['id'],
      name: json['name'],
      description: Map<String, String>.from(json['description']),
      category: List<String>.from(json['category']),
      pricing: json['pricing'],
      websiteUrl: json['website_url'],
      iconAsset: json['icon_asset'],
    );
  }
}
