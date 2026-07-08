import 'package:flutter/material.dart';

class RestaurantCard extends StatelessWidget{
  const RestaurantCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Restaurant Card'),
          centerTitle: true,
          backgroundColor: Colors.black87,
          foregroundColor: Colors.orange.shade50,
        ),
        backgroundColor: Colors.orange.shade50,
        body: Center(
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Container(
              width: 340,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Image.network("https://images.pexels.com/photos/262047/pexels-photo-262047.jpeg?cs=srgb&dl=pexels-pixabay-262047.jpg&fm=jpg",
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      ),
                    ),

                   const SizedBox(height: 15),

                   // Restaurant Name
                   const Text("Food Paradise",
                     style: TextStyle(
                         fontSize: 22,
                         fontWeight: FontWeight.bold),
                   ),

                   const SizedBox(height: 10,),
                   // Food Type
                   const Text("Indian * Chinese * Italian",
                   style: TextStyle(
                     fontSize:16,
                     fontWeight: FontWeight.bold,
                   ),
                   ),

                   const SizedBox(height: 16,),

                  //   Rating
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.star, color: Colors.amber,),
                      Icon(Icons.star, color: Colors.amber,),
                      Icon(Icons.star, color: Colors.amber,),
                      Icon(Icons.star, color: Colors.amber,),
                      Icon(Icons.star_half, color: Colors.amber,),
                      SizedBox(width: 5,),
                      Text("4.6", style: TextStyle(
                        fontSize:18,
                        fontWeight: FontWeight.bold,
                      ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  //   Delivery Time
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.access_time, color: Colors.orange,),
                      const SizedBox(width: 5),
                      Text("30 - 40 Minutes", style: TextStyle(fontSize: 16)),
                    ],
                  ),
                    
                  const SizedBox(height: 15),
                  
                  //   Location
                   const Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Icon(Icons.location_on, color: Colors.red,),
                       const SizedBox(width: 5,),
                       Text("Ahmedabad, Gujarat", style: TextStyle(fontSize: 16),)
                     ],
                   ),

                   const SizedBox(height: 15),

                  //   Offer
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text("20% OFF on your first order",
                    style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold),
                    ),
                  ),
                  
                  const SizedBox(height: 15),
                  
                  //   Order button
                   SizedBox(
                     width: double.infinity,
                     child: ElevatedButton.icon(onPressed: (){}, 
                         icon: Icon(Icons.restaurant_menu, size: 20,),
                         label: Text("Order Now"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black87,
                            foregroundColor: Colors.orange.shade50,
                            padding: EdgeInsets.symmetric(vertical: 15)
                          ),
                     ),
                   ) 
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}