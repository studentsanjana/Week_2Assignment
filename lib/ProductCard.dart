import 'package:flutter/material.dart';

class Productcard extends StatelessWidget{
  const Productcard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Scaffold(
        appBar: AppBar(
          title: Text("Product Card"),
          centerTitle: true,
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
        backgroundColor: Colors.grey.shade200,
        body: Center(
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Container(
              width: 350,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                  //   Product Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network("https://img.freepik.com/premium-photo/wireless-colorful-headphones-with-neon-light_943471-521.jpg",
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 15),

                  //   Product Name
                    const Text("Wireless Headphones",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),

                    const SizedBox(height: 8,),

                  //   Product Description
                    const Text("High quality Bluetooth headphones with noise cancellation.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, color: Colors.grey),
                    ),

                    const SizedBox(height: 15,),
                  

                  //   Price
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.currency_rupee, color: Colors.green,),
                        const Text("2,499", style: TextStyle(fontSize: 24, color: Colors.green,
                            fontWeight: FontWeight.bold),),
                      ],
                    ),

                    const SizedBox(height: 10,),

                  //   Rating
                  //   Rating
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.star, color: Colors.amber,),
                        Icon(Icons.star, color: Colors.amber,),
                        Icon(Icons.star, color: Colors.amber,),
                        Icon(Icons.star, color: Colors.amber,),
                        Icon(Icons.star_half, color: Colors.amber,),
                        SizedBox(width: 8),
                        Text("4.5", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)
                      ],
                    ),
                    const SizedBox(height: 20),

                  //   Buy Now Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(onPressed: (){},
                          icon: Icon(Icons.shopping_cart),
                          label: Text(
                            'Buy Now',
                          ),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 15)),
                          ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      )
    );
  }
}