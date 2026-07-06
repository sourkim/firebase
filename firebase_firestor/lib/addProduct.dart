import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_firestor/display_product_screen.dart';
import 'package:flutter/material.dart';

class Addproduct extends StatelessWidget {
  const Addproduct({super.key});

  @override
  Widget build(BuildContext context) {
    final controllerName = TextEditingController();
    final controllerPrice = TextEditingController();
    final controllerImage = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: Text('Add Product')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: controllerName,
              decoration: InputDecoration(
                hintText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: controllerPrice,
              decoration: InputDecoration(
                hintText: "Price",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: controllerImage,
              decoration: InputDecoration(
                hintText: "Image",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                final user = Product(
                  name: controllerName.text,
                  image: controllerImage.text,
                  price: double.parse(controllerPrice.text),
                );
                createUser(user);
                Navigator.pop(context);
              },
              child: Text('Create', style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }

  Future createUser(Product user) async {
    final docProduts = FirebaseFirestore.instance.collection('Products').doc();
    final json = user.toJson();
    await docProduts.set(json);
  }
}
