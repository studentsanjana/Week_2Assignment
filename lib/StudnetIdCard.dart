import 'package:flutter/material.dart';

class StudnetIdCard extends StatelessWidget{
  const StudnetIdCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text('Student ID Card'),
        centerTitle: true,
        foregroundColor: Colors.white,
      ),
        body: Center(
          child: Card(
            elevation: 10,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                width: 340,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.deepPurple, radius: 40,
                      child: Icon(Icons.school, size: 40, color: Colors.white,),
                    ),

                    SizedBox(height: 10),
                    Text("Government BCA College", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),),

                    SizedBox(height: 10,),

                    CircleAvatar(
                      backgroundColor: Colors.orange,
                      radius: 30,
                      child: Icon(Icons.person, color: Colors.white, size: 40,),
                    ),

                    SizedBox(height: 10),

                    Text("Kashish Solanki", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),

                    SizedBox(height: 10,),
                    const  Divider(),

                    const Row(
                      children: [
                        Icon(Icons.badge, color: Colors.blue, size: 25,),
                        SizedBox(width: 10),
                        Text("Roll No : 101", style: TextStyle(fontSize: 17, fontWeight: FontWeight.normal),),
                      ],
                    ),
                    SizedBox(height: 10),

                    const Row(
                      children: [
                        Icon(Icons.class_, color: Colors.green, size: 25,),
                        SizedBox(width: 10,),
                        Text("Course : BCA - 3rd Year", style: TextStyle(fontSize: 17, fontWeight: FontWeight.normal),),
                      ],
                    ),

                    SizedBox(height: 10),

                    Row(
                      children: [
                        Icon(Icons.group, size: 25, color: Colors.orange,),
                        SizedBox(width: 10),
                        Text("Division A", style: TextStyle(fontSize: 17, fontWeight: FontWeight.normal),),
                      ],
                    ),

                    SizedBox(height: 10),

                    Row(
                      children: [
                        Icon(Icons.bloodtype, size: 25, color: Colors.red,),
                        SizedBox(width: 10),
                        Text("Blood Group A+", style: TextStyle(fontSize: 17, fontWeight: FontWeight.normal),),
                      ],
                    ),

                    SizedBox(height: 10),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(onPressed: (){},
                          icon: Icon(Icons.school),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white, padding: EdgeInsets.symmetric(vertical: 17)),
                          label: Text('Student'),
                      ),
                    )

                  ],
                )
              ),
            ),
          ),
        )
      )
    );
  }
}