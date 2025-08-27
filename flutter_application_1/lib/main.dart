import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Student {
  String name;
  double cgpa;
  int id;
  String dept;

  Student({required this.name,required this.cgpa,required this.id, required this.dept});
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  final List<Student> productList = [
    Student(name: "Nikhil", cgpa: 7.6, id: 503, dept: "CSE"),
    Student(name: "John", cgpa: 9.5, id: 501, dept: "CSE"),
    Student(name: "Anurag", cgpa: 9.8, id: 103, dept: "ECE"),
    Student(name: "Nawaz", cgpa: 6.5, id: 201,dept: "Mech"),
    Student(name: "Abhinay", cgpa: 8.5, id: 202, dept: "Civil"),
    Student(name: "Charan", cgpa: 8.8, id: 102, dept: "ECE"),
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
                  subtitle: Text("CGPA:${product.cgpa}, Department:${product.dept}"),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: (){
                      showDialog(
                        context: context, 
                        builder: (context) => AlertDialog(
                          title: Text("Compose Mail"),
                          content: Text("Write mail to ${product.name}"),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(context), child: Text("Ok"))
                          ],
                        )
                      );
                    }, 
                    child: Text("Send Mail")),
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