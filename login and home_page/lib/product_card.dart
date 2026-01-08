import 'package:flutter/material.dart';

class ProductCard extends StatefulWidget {
  final String image;
  final String title;
  final int price;

  const ProductCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {

  int quantity = 0;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          children: [

            Image.asset(
              widget.image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),

            SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.title,
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("₹ ${widget.price}",
                      style: TextStyle(color: Colors.green)),
                ],
              ),
            ),

            Row(
              children: [
                IconButton(
                  onPressed: () {
                    if (quantity > 0) {
                      setState(() => quantity--);
                    }
                  },
                  icon: Icon(Icons.remove),
                ),

                Text("$quantity"),

                IconButton(
                  onPressed: () {
                    setState(() => quantity++);
                  },
                  icon: Icon(Icons.add),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
