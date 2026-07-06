import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_firestor/addProduct.dart';
import 'package:flutter/material.dart';

class DisplayProductScreen extends StatelessWidget {
  const DisplayProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text("Crud", style: TextStyle(color: Colors.orange, fontSize: 20)),
            Text("Flutter", style: TextStyle(color: Colors.blue, fontSize: 20)),
          ],
        ),
      ),
      body: StreamBuilder(
        stream: readUser(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Text("Someting went wrong: ${snapshot.error}");
          } else if (snapshot.hasData) {
            final product = snapshot.data!;
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView(
                children: product.map((p) => buildUser(context, p)).toList(),
              ),
            );
          } else {
            return CircularProgressIndicator();
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Addproduct()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }

  Widget buildUser(BuildContext context, Product product) => Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(
      width: double.infinity,
      height: 90,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black, blurRadius: 1)],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Column(
              children: [
                Image.network(
                  product.image,
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ],
            ),
            SizedBox(width: 15),
            Column(
              children: [
                Text(
                  product.name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Text(
                  "\$${product.price}",
                  style: TextStyle(color: Colors.red, fontSize: 15),
                ),
              ],
            ),
            Spacer(),
            Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => _showEditDialog(context, product),
                      icon: Icon(Icons.edit, color: Colors.blue),
                    ),
                    IconButton(
                      onPressed: () => _confirmDelete(context, product),
                      icon: Icon(Icons.delete, color: Colors.red),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );

  // ---------- EDIT ----------
  void _showEditDialog(BuildContext context, Product product) {
    final nameController = TextEditingController(text: product.name);
    final priceController = TextEditingController(
      text: product.price.toString(),
    );
    final imageController = TextEditingController(text: product.image);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Edit Product"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Price"),
            ),
            TextField(
              controller: imageController,
              decoration: InputDecoration(labelText: "Image URL"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              final updated = Product(
                id: product.id,
                name: nameController.text,
                price: double.tryParse(priceController.text) ?? product.price,
                image: imageController.text,
              );
              await updateUser(context, updated);
              if (context.mounted) Navigator.pop(context);
            },
            child: Text("Save"),
          ),
        ],
      ),
    );
  }

  // ---------- DELETE ----------
  void _confirmDelete(BuildContext context, Product product) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Delete Product"),
        content: Text("Are you sure you want to delete '${product.name}'?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              await deleteUser(context, product.id);
              if (context.mounted) Navigator.pop(context);
            },
            child: Text("Delete", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Stream<List<Product>> readUser() => FirebaseFirestore.instance
      .collection('Products')
      .snapshots()
      .map(
        (snapshot) => snapshot.docs
            .map((doc) => Product.fromJson(doc.data(), doc.id))
            .toList(),
      );

  Future createUser({required String name}) async {
    final docProduts = FirebaseFirestore.instance.collection("Products").doc();
    final user = Product(
      id: docProduts.id,
      name: name,
      price: 100,
      image:
          'https://www.smart.com.kh/_next/image?url=https%3A%2F%2Fsmartaxiata-website-prod-v2.s3.ap-southeast-1.amazonaws.com%2Fi_Phone_Device_List_Smart_Website_1280_x_853_i_Phone_17_Pro_Max_1_6aabe26d36.png&w=3840&q=75',
    );
    final json = user.toJson();
    await docProduts.set(json);
  }

  Future<void> updateUser(BuildContext context, Product product) async {
    try {
      await FirebaseFirestore.instance
          .collection("Products")
          .doc(product.id)
          .update(product.toJson());
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Update failed: $e")));
      }
    }
  }

  Future<void> deleteUser(BuildContext context, String id) async {
    try {
      await FirebaseFirestore.instance.collection("Products").doc(id).delete();
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Delete failed: $e")));
      }
    }
  }
}

class Product {
  String id;
  final String name;
  final double price;
  final String image;
  Product({
    this.id = '',
    required this.name,
    required this.image,
    required this.price,
  });
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'price': price,
    'image': image,
  };

  static Product fromJson(Map<String, dynamic> json, String id) => Product(
    id: id, // always the real Firestore doc ID, never empty
    name: json['name'] ?? '',
    image: json['image'] ?? '',
    price: (json['price'] as num?)?.toDouble() ?? 0.0,
  );
}
