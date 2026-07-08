import 'package:flutter/material.dart';

class WeatherCard extends StatelessWidget{
  const WeatherCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Weather Card"),
          centerTitle: true,
          backgroundColor: Colors.lightBlue,
        ),
        backgroundColor: Colors.grey.shade200,
        body: Center(
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20)),
            child: Container(
              width: 340,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Weather Icon
                    const Icon(
                      Icons.wb_sunny,
                      size: 100,
                      color: Colors.orange,
                    ),

                    const SizedBox(height: 15),

                  //   Temperature
                    const Text(
                        "32\u00B0C",
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold
                    ),
                    ),

                    const SizedBox(height: 5),

                  //  Weather Condition
                  Text("Sunny",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.grey.shade200,
                  ),
                  ),

                  //   City
                   const Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Icon(Icons.location_on,
                           color: Colors.red,),
                       SizedBox(width: 5,),
                       Text("Ahmedabad, Gujarat",
                       style: TextStyle(fontSize: 18),)
                     ],
                   ),

                   const SizedBox(height: 20,),
                   const Divider(),
                   const SizedBox(height: 10),

                  //   Humidity
                   const Row(
                     children: [
                       Icon(
                         Icons.water_drop,
                         color: Colors.blue,
                       ),
                       SizedBox(width: 10),
                       Text("Humidity : 65%",
                       style: TextStyle(
                         fontSize: 17,
                       ),)
                     ],
                   ),
                  const SizedBox(height: 10),

                  //   Wind Speed
                  const Row(
                    children: [
                      Icon(
                        Icons.air,
                        color: Colors.green,
                      ),
                      SizedBox(width: 10),
                      Text("Wind Speed : 12 km/h",
                      style: TextStyle(fontSize: 17),
                      )
                    ],
                  ),

                  SizedBox(height: 10),

                  // Pressure
                  const Row(
                    children: [
                      Icon(
                        Icons.speed,
                        color: Colors.deepPurple,
                      ),
                      SizedBox(width: 10),
                      Text("Pressure : 1012 hPa",
                        style: TextStyle(fontSize: 17),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(onPressed: (){},
                        icon: Icon(Icons.refresh, size: 22),
                        label: Text("Refresh Weather"),
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.lightBlue,
                          padding: EdgeInsets.symmetric(vertical: 15),
                        ),),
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