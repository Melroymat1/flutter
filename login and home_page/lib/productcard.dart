// To parse this JSON data, do
//
//     final productCard = productCardFromJson(jsonString);

import 'dart:convert';

ProductCard productCardFromJson(String str) => ProductCard.fromJson(json.decode(str));

String productCardToJson(ProductCard data) => json.encode(data.toJson());

class ProductCard {
    String title;
    String imageUrl;
    int price;

    ProductCard({
        required this.title,
        required this.imageUrl,
        required this.price,
    });

    factory ProductCard.fromJson(Map<String, dynamic> json) => ProductCard(
        title: json["title"],
        imageUrl: json["imageUrl"],
        price: json["price"],
    );

    Map<String, dynamic> toJson() => {
        "title": title,
        "imageUrl": imageUrl,
        "price": price,
    };
}
