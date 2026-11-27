import 'package:flutter/material.dart';

class Book {
  final String id;
  final String title;
  final String author;
  final double price;
  final IconData coverIcon;
  final Color coverColor;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.price,
    required this.coverIcon,
    required this.coverColor,
  });
}

class CartItem {
  final Book book;
  int quantity;

  CartItem({
    required this.book,
    this.quantity = 1,
  });

  double get subtotal => book.price * quantity;
}