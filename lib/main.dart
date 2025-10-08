import 'package:flutter/material.dart';
void main() {
  runApp(MyApp());
}
class Medicine {
 
 String name;
 
 double price;
 int id;
 String category;
 Medicine({required this.name, required this.price, required this.id, required this.category});
}
class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<Medicine> medicineList = [
    Medicine(name: "Paracetamol", price: 25.0, id: 201, category: "Pain Relief"),
    Medicine(name: "Amoxicillin", price: 50.0, id: 202, category: "Antibiotic"),
    Medicine(name: "Cetirizine", price: 30.0, id: 203, category: "Allergy"),
    Medicine(name: "Dolo 650", price: 35.0, id: 204, category: "Fever"),
    Medicine(name: "Omeprazole", price: 45.0, id: 205, category: "Acidity"),
    Medicine(name: "Insulin", price: 150.0, id: 206, category: "Diabetes"),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Pharmacy Info List View",
      home: Scaffold(
        appBar: AppBar(
          title: Text("Medicine List"),
          backgroundColor: const Color.fromARGB(255, 237, 29, 29),
        ),
        body: ListView.builder(
          itemCount: medicineList.length,
          itemBuilder: (context, index) {
            final medicine = medicineList[index];
            return Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    child: Text(medicine.name[0]),
                  ),
                  title: Text(medicine.name),
                  subtitle: Text("Price: ₹${medicine.price}, Category: ${medicine.category}"),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Order Now"),
                          content: Text("Would you like to order ${medicine.name}?"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("Ok"),
                            )
                          ],
                        ),
                      );
                    },
                    child: Text("Order"),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${medicine.name} is selected."),
                        duration: Duration(seconds: 2),
                      ),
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
