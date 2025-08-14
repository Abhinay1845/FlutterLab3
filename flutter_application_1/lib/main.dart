import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Product {
  String name;
  double price;
  int quantity;
  Product({required this.name,required this.price,required this.quantity});
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  final List<Product> productList = [
    Product(name: "Ring 1", price: 70000, quantity: 6),
    Product(name: "Ring 2", price: 70000, quantity: 6),
    Product(name: "Ring 3", price: 70000, quantity: 6),
    Product(name: "Bracelet 1", price: 70000, quantity: 6),
    Product(name: "Chain 1", price: 70000, quantity: 6),
    Product(name: "Chain 2", price: 70000, quantity: 6),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Dynamic List View",
      home: Scaffold(
        appBar: AppBar(title: Text("Dynamic ListView"),
        backgroundColor: Colors.blue,
        ),
        body: ListView.builder(
          itemCount: productList.length,
          itemBuilder: (context, index){
            final product = productList[index];
            return Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    child: Text(product.name[0]),
                  ),
                  title: Text(product.name),
                  subtitle: Text("₹${product.price}, Qunatity:${product.quantity}"),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: (){
                      showDialog(
                        context: context, 
                        builder: (context) => AlertDialog(
                          title: Text("Product Order Form"),
                          content: Text("${product.name} order is placed."),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(context), child: Text("Ok"))
                          ],
                        )
                      );
                    }, 
                    child: Text("Place Order")),
                    onTap: (){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${product.name} is selected."),
                          duration: Duration(seconds: 2),
                        )
                      );
                    },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
