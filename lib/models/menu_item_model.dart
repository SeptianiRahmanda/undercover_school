import 'package:flutter/material.dart';

class MenuItemModel {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  const MenuItemModel({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}
