import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/categories_model.dart';
import '../app_colors.dart';

class DetailPage extends StatefulWidget {
  final Categories category;

  const DetailPage({super.key, required this.category});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  List<String> cartIds = [];

  @override
  void initState() {
    super.initState();
    loadCart();
  }

  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    cartIds = prefs.getStringList("cart") ?? [];
    setState(() {});
  }

  Future<void> addToCart() async {
    final prefs = await SharedPreferences.getInstance();
    cartIds.add(widget.category.idCategory.toString());
    await prefs.setStringList("cart", cartIds);
    setState(() {});
  }

  Future<void> removeFromCart() async {
    final prefs = await SharedPreferences.getInstance();
    cartIds.remove(widget.category.idCategory.toString());
    await prefs.setStringList("cart", cartIds);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final bool isInCart = cartIds.contains(widget.category.idCategory.toString());

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.strCategory),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  widget.category.strCategoryThumb,
                  height: 220,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              widget.category.strCategoryDescription,
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      isInCart ? Colors.redAccent : AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                onPressed: () => isInCart ? removeFromCart() : addToCart(),
                child: Text(isInCart ? "Remove from Cart" : "Add to Cart"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
