import 'package:flutter/material.dart';

class NewsCard  extends StatelessWidget{
  const NewsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('News Card', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),),
          centerTitle: true,
          foregroundColor: Colors.white,
          backgroundColor: Colors.red,
        ),
        backgroundColor: Colors.grey.shade200,
        body: Center(
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Container(
              width: 320,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Image.network("https://static.vecteezy.com/system/resources/previews/000/198/210/original/breaking-news-background-with-earth-planet-vector.jpg",
                      height: 180,
                      width: double.infinity,
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Headline
                    const Text("Flutter 4.0 Released",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),),

                    const SizedBox(height: 10),

                  //   Category
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text("Technology", style: TextStyle(fontWeight: FontWeight.bold,
                      color: Colors.red),
                      ),
                    ),

                    const SizedBox(height: 15),

                  //   Description
                    Text("Flutter 4.0 introduces new performace improvements, better animations, and enhanced developer tools for building beautiful cross-platform applications",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color:  Colors.grey.shade700
                    ),
                    ),
                    const SizedBox(height: 20),
                    
                  //   Date
                    const Row(
                      children: [
                        Icon(Icons.calendar_today, size: 18, color: Colors.blue,),
                        SizedBox(width: 8),
                        Text("07 July 2026",
                        style: TextStyle(fontSize: 15),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 20),
                    
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(onPressed: (){}, 
                          icon: Icon(Icons.article),
                          label: Text("Read More"),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.red,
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
      ),
    );
  }
}
