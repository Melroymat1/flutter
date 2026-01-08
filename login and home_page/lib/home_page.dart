import 'package:flutter/material.dart';
import 'package:pro_6/product_card.dart';
import 'product_card.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<ProductCard> productCard=[ProductCard(image: "images/rice.jpg",title: "India Gate",price: 100,),ProductCard(image: "images/image1.png",title: "India Gate1",price: 200,)];

  void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Confirm Logout"),
          content: const Text("Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("No"),
            ),
            TextButton(
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.remove("login");

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => LoginPage()),
                );
              },
              child: const Text("Yes"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: TextWidget(text: "Welcom to our Store",fontSize: 15,fontWeight:FontWeight.bold,),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => showLogoutDialog(context),
          ),
        ],
      ),

      body:ListView.builder(
        itemCount: productCard.length,
       itemBuilder: (BuildContext context, int index) {  
        return
ProductCard(image: productCard[index].image, title: productCard[index].title, price:productCard[index].price);
       },
      )
      
      //  ListView(
      //   padding: const EdgeInsets.all(12),
      //   children: [
      //     ProductCard(image: "images/rice.jpg", title: "India Gate", price: 699),
      //     ProductCard(image: "images/image1.png", title: "Sugar.fit Atta (5 kg)", price: 357),
      //     ProductCard(image: "images/image2.png", title: "Fortune Chakki Fresh Atta", price: 53),
      //     ProductCard(image: "images/image3.png", title: "Cooked Rajma", price: 53),
      //     ProductCard(image: "images/image4.png", title: "Orid Dhall", price: 75),
      //     ProductCard(image: "images/image5.png", title: "Daawat Pulav", price: 100),
      //     ProductCard(image: "images/image6.png", title: "Basmati Rice", price: 85),
      //     ProductCard(image: "images/image7.png", title: "NOH Chinese Fried Rice", price: 54),
      //   ],
      // ),
    );
  }
}

class TextWidget extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight? fontWeight;
  const TextWidget({
    super.key, required this.text,required this.fontSize, this.fontWeight
    
  });

  @override
  Widget build(BuildContext context) {
    return  Text(
      text,
      style: TextStyle(fontWeight:fontWeight ?? FontWeight.normal,fontSize:fontSize ),
    );
  }
}
