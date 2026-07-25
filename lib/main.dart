import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class CatalogItem {
  final int id;
  final String title;
  final String description;
  final String category;
  final IconData icon;
  final Color accentColor;

  CatalogItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.icon,
    required this.accentColor,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Neon Catalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F0E17),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F0E17),
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            color: Colors.white,
          ),
        ),
      ),
      home: const CatalogScreen(),
    );
  }
}

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  String selectedCategory = 'Все';

  final List<CatalogItem> allItems = [
    CatalogItem(id: 1, title: 'Item 1', description: 'Квантовый модуль с высокой производительностью.', category: 'Tech', icon: Icons.bolt, accentColor: const Color(0xFFFF007A)),
    CatalogItem(id: 2, title: 'Item 2', description: 'Автономный интерфейс для анализа данных.', category: 'AI', icon: Icons.psychology, accentColor: const Color(0xFF7928CA)),
    CatalogItem(id: 3, title: 'Item 3', description: 'Беспроводной контроллер с обратной связью.', category: 'Gadgets', icon: Icons.gamepad, accentColor: const Color(0xFF00DFD8)),
    CatalogItem(id: 4, title: 'Item 4', description: 'Оптический сенсор следующего поколения.', category: 'Tech', icon: Icons.remove_red_eye, accentColor: const Color(0xFFFF4D4D)),
    CatalogItem(id: 5, title: 'Item 5', description: 'Зашифрованное хранилище ключей.', category: 'Security', icon: Icons.security, accentColor: const Color(0xFF00F5A0)),
    CatalogItem(id: 6, title: 'Item 6', description: 'Голографический дисплей низкого энергопотребления.', category: 'Gadgets', icon: Icons.blur_on, accentColor: const Color(0xFFF9F500)),
    CatalogItem(id: 7, title: 'Item 7', description: 'Биометрический трекер активности.', category: 'Tech', icon: Icons.favorite_border, accentColor: const Color(0xFFFF007A)),
    CatalogItem(id: 8, title: 'Item 8', description: 'Облачный ускоритель вычислений.', category: 'AI', icon: Icons.cloud_done, accentColor: const Color(0xFF00DFD8)),
    CatalogItem(id: 9, title: 'Item 9', description: 'Акустическая система с объемным звуком.', category: 'Gadgets', icon: Icons.headphones, accentColor: const Color(0xFF7928CA)),
    CatalogItem(id: 10, title: 'Item 10', description: 'Энергетический накопитель высокой емкости.', category: 'Security', icon: Icons.battery_charging_full, accentColor: const Color(0xFF00F5A0)),
  ];

  final List<String> categories = ['Все', 'Tech', 'AI', 'Gadgets', 'Security'];

  @override
  Widget build(BuildContext context) {
    final filteredItems = selectedCategory == 'Все'
        ? allItems
        : allItems.where((item) => item.category == selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('NEON CATALOG'),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF1F1D2B),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white12),
            ),
            child: Text(
              '${filteredItems.length} items',
              style: const TextStyle(fontSize: 12, color: Colors.white70),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: categories.map((tag) {
                final isSelected = tag == selectedCategory;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCategory = tag;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    decoration: BoxDecoration(
                      gradient: isSelected
                          ? const LinearGradient(colors: [Color(0xFFFF007A), Color(0xFF7928CA)])
                          : null,
                      color: isSelected ? null : const Color(0xFF1F1D2B),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        tag,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1F1D2B),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: item.accentColor.withOpacity(0.08),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: item.accentColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: item.accentColor.withOpacity(0.3)),
                        ),
                        child: Icon(item.icon, color: item.accentColor, size: 26),
                      ),
                      title: Text(
                        item.title,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          item.description,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 13),
                        ),
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.05),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.white54),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(item: item),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DetailScreen extends StatefulWidget {
  final CatalogItem item;

  const DetailScreen({super.key, required this.item});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool isFavorite = false;

  void _showTopNotification(BuildContext context, String text) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        dismissDirection: DismissDirection.up,
        backgroundColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).size.height - 160,
          left: 20,
          right: 20,
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        content: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFF1F1D2B),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: widget.item.accentColor.withOpacity(0.5)),
            boxShadow: [
              BoxShadow(
                color: widget.item.accentColor.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(widget.item.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: widget.item.accentColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(36),
                  border: Border.all(color: widget.item.accentColor.withOpacity(0.4), width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: widget.item.accentColor.withOpacity(0.25),
                      blurRadius: 30,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(widget.item.icon, size: 70, color: widget.item.accentColor),
              ),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: widget.item.accentColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                widget.item.category.toUpperCase(),
                style: TextStyle(
                  color: widget.item.accentColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  letterSpacing: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.item.title,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 16),
            Text(
              widget.item.description,
              style: TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.6), height: 1.5),
            ),
            const Spacer(),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: isFavorite
                    ? const LinearGradient(colors: [Color(0xFF00F5A0), Color(0xFF00D9F5)])
                    : const LinearGradient(colors: [Color(0xFFFF007A), Color(0xFF7928CA)]),
                boxShadow: [
                  BoxShadow(
                    color: (isFavorite ? const Color(0xFF00F5A0) : const Color(0xFFFF007A)).withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                ),
                onPressed: () {
                  setState(() {
                    isFavorite = !isFavorite;
                  });
                  _showTopNotification(
                    context,
                    isFavorite ? 'Добавлено в избранное!' : 'Удалено из избранного',
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isFavorite ? Icons.check_circle : Icons.favorite,
                      color: isFavorite ? Colors.black : Colors.white,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      isFavorite ? 'Добавлено в избранное' : 'Добавить в избранное',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isFavorite ? Colors.black : Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}