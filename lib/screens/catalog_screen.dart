import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book.dart';
import '../providers/cart_provider.dart';
import '../providers/theme_provider.dart';
import 'cart_screen.dart';

class BookCatalogScreen extends StatelessWidget {
  const BookCatalogScreen({super.key});

  static const List<Book> _catalogBooks = [
    Book(
      id: 'BK-01',
      title: 'Pemrograman Flutter & Dart Modern',
      author: 'Nugraha, M.Kom',
      price: 125000,
      coverIcon: Icons.phone_android_rounded,
      coverColor: Colors.blue,
    ),
    Book(
      id: 'BK-02',
      title: 'Arsitektur Clean Code & State Management',
      author: 'Yulhan Wahyudin, M.Kom',
      price: 140000,
      coverIcon: Icons.architecture_rounded,
      coverColor: Colors.indigo,
    ),
    Book(
      id: 'BK-03',
      title: 'Sistem Basis Data & SQL Terapan',
      author: 'Dr. Hendra Kusuma',
      price: 110000,
      coverIcon: Icons.storage_rounded,
      coverColor: Colors.teal,
    ),
    Book(
      id: 'BK-04',
      title: 'Algoritma & Struktur Data Lanjut',
      author: 'Rina Marlina, M.T.',
      price: 95000,
      coverIcon: Icons.account_tree_rounded,
      coverColor: Colors.deepOrange,
    ),
    Book(
      id: 'BK-05',
      title: 'Rekayasa Perangkat Lunak Berbasis Objek',
      author: 'Budi Santoso, M.Kom',
      price: 130000,
      coverIcon: Icons.developer_board_rounded,
      coverColor: Colors.purple,
    ),
  ];

  String _formatRupiah(double amount) {
    final String value = amount.toStringAsFixed(0);
    final RegExp reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    final String formatted = value.replaceAllMapped(reg, (Match m) => '${m[1]}.');
    return 'Rp $formatted';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeProvider>().isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'NusaBookstore',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: isDark ? 'Ubah ke Light Mode' : 'Ubah ke Dark Mode',
            icon: Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
            onPressed: () {
              context.read<ThemeProvider>().toggleTheme();
            },
          ),
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: IconButton(
                  tooltip: 'Keranjang Belanja',
                  icon: Badge(
                    isLabelVisible: cart.totalItems > 0,
                    label: Text(
                      cart.totalItems.toString(),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: const Icon(Icons.shopping_cart_rounded),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CartScreen(),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _catalogBooks.length,
        itemBuilder: (context, index) {
          final book = _catalogBooks[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 14.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 68,
                    height: 92,
                    decoration: BoxDecoration(
                      color: book.coverColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: book.coverColor.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Icon(
                      book.coverIcon,
                      size: 36,
                      color: book.coverColor,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          book.author,
                          style: TextStyle(
                            fontSize: 13,
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _formatRupiah(book.price),
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              context.read<CartProvider>().addItem(book);
                              ScaffoldMessenger.of(context).hideCurrentSnackBar();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '"${book.title}" ditambahkan ke keranjang',
                                  ),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            },
                            icon: const Icon(Icons.add_shopping_cart_rounded, size: 18),
                            label: const Text('Tambah ke Keranjang'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}