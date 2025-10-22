import 'package:flutter/material.dart';

class Category {
  final int categoryId;
  final String name;
  final IconData icon;

  const Category({
    required this.categoryId,
    required this.name,
    required this.icon,
  });
}

final allCategory = Category(
  categoryId: 0,
  name: "All",
  icon: Icons.search,
);

final musicCategory = Category(
  categoryId: 1,
  name: "Music",
  icon: Icons.music_note,
);

final meetUpCategory = Category(
  categoryId: 2,
  name: "Meetup",
  icon: Icons.location_on,
);

final golfCategory = Category(
  categoryId: 3,
  name: "Sports",
  icon: Icons.sports,
);

final culturalCategory = Category(
  categoryId: 4,
  name: "Cultural",
  icon: Icons.theater_comedy,
);

final codingcategories = Category(
  categoryId: 5,
  name: "Coding",
  icon: Icons.computer,
);

final techtalkcategories = Category(
  categoryId: 6,
  name: "Tach Talk",
  icon: Icons.lightbulb_outline,
);
final artcategories = Category(
  categoryId: 7,
  name: "Art",
  icon: Icons.brush,
);

final categories = [
  allCategory,
  musicCategory,
  meetUpCategory,
  golfCategory,
  culturalCategory,
  codingcategories,
  techtalkcategories,
  artcategories,
];
