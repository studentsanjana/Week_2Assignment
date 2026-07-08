import 'package:flutter/material.dart';

class HotelCard extends StatelessWidget{
  const HotelCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
        title: Text("Hotel Card", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle:true,
        ),
        backgroundColor: Colors.grey.shade200,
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
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network("https://images.pexels.com/photos/1134176/pexels-photo-1134176.jpeg?cs=srgb&dl=dug-out-pool-hotel-poolside-1134176.jpg&fm=jpg",
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 15),

                  //   Hotel Name
                    const Text("The Grand Palace Gova Beach Hotel",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),),

                    const SizedBox(height: 10),

                  //   Location
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.location_on, color: Colors.red,),
                        SizedBox(width: 5),
                        Text("Ahmedabad, Gujarat", style: TextStyle(fontSize: 16),)
                      ],
                    ),

                    const SizedBox(height: 15),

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
                        Text("4.5", style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),)
                      ],
                    ),

                    const SizedBox(height: 15),

                  //   Price
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.currency_rupee, color: Colors.green,),
                        const Text("3,500 / Night",
                            style: TextStyle(fontSize: 22,
                                color: Colors.green,
                                fontWeight: FontWeight.bold))
                      ],
                    ),

                    const SizedBox(height: 10),

                    Text("Free Wi-fi - Swimming Pool - Breakfast Included",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15,
                        color: Colors.grey.shade700),
                    ),
                    
                    const SizedBox(height: 20),
                    
                  //   Book Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(onPressed: (){}, 
                        icon: Icon(Icons.hotel,size: 20,),
                        label: Text("Book Now"),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 15)),),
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