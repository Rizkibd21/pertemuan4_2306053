import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: MyApp(name: "Teknik Informatika", year:2026),
    )
  );
}
// stateless
class MyApp extends StatelessWidget {
  //inisialisasi variable
  final String name;
  final int year;

  //constructor/ tempat menerima data dari variable yang dibuat
  MyApp({required this.name, required this.year});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Pertemuan 4'),
          backgroundColor: Colors.red,
      ),
      body: NumberScreen(),
    );
  }
  
}

class NumberScreen extends StatefulWidget {
  @override
  // inisialisasi state
  _NumberScreenState createState() => _NumberScreenState();
}

// class state (tempat untuk menyimpan logic dan data)
class _NumberScreenState extends State<NumberScreen> {
  String name = "Produk Pertama";
  String imageUrl = "https://picsum.photos/id/870/200/300?grayscale&blur=2";
  int qty = 0;
  int price = 21000;
  int totalPrice = 0; // Tambahkan variabel totalPrice

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    flex: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                        ),
                        Image.network(
                          imageUrl,
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                        Text(
                          'RP. 21000',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.red),
                        ),
                        Text('Stock: 0'),
                        SizedBox(height: 10),
                        Text(
                          'Total Harga:RP. ${totalPrice.toString()}',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: const Color.fromARGB(255, 0, 0, 0)),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child:Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.remove),
                          onPressed: (){
                            setState(() {
                              if(qty > 0){
                                qty--;
                                totalPrice = qty * price; // Update totalPrice
                              }
                            });
                          },
                        ),
                        Text(qty.toString()),
                        IconButton(
                          icon: Icon(Icons.add),
                          onPressed: (){
                            setState(() {
                              qty++;
                              totalPrice = qty * price; // Update totalPrice
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                ],
              ),
            )
          ),
        ],
      ),
    );
  }
}