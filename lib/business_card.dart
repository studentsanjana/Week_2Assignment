import 'package:flutter/material.dart';

class business_card extends StatelessWidget{
  const business_card({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Scaffold(
        appBar: AppBar(
          title : Text('Business Card', style: TextStyle(color: Colors.white),),
          centerTitle: true,
          backgroundColor: Colors.indigo,
        ),
        body : Center(
            child: Card(
              child: Container(
                width:340,
                padding: EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius : 50,
                      backgroundColor: Colors.indigo,
                      child: Icon(
                        Icons.person,
                        color: Colors.white,
                        size: 60,
                      ),
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      "Sanjana Patel",
                      style : TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 5),

                    Text("Flutter Developer", style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade700),
                    ),

                    const SizedBox(height: 20),

                    const Divider(),

                    const SizedBox(height: 10),

                    const Row(
                      children: [
                        Icon(Icons.phone, color:Colors.green),
                        SizedBox(width: 10),
                        Text("+91 9638634964", style: TextStyle(fontSize: 16),)
                      ],
                    ),

                    const SizedBox(height: 15),

                    const Row(
                      children: [
                        Icon(Icons.email, color:Colors.red),
                        SizedBox(width: 10),
                        Text("sanjanapatel96386349@gmail.com", style: TextStyle(fontSize: 16),),
                      ],
                    ),

                    SizedBox(height: 15),

                    const Row(
                      children: [
                        Icon(Icons.language, color: Colors.blue),
                        SizedBox(width: 10),
                        Text("www.sanjanapatel.com", style: TextStyle(fontSize: 16),),
                      ],
                    ),

                    SizedBox(height: 15),

                    const Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.orange,),
                        SizedBox(width: 10),
                        Text("Ahmedabad Gujarat", style : TextStyle(fontSize: 16)),
                      ],
                    ),

                    const SizedBox(height : 15),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(onPressed: (){},
                          label: Text("Contact Phone", style: TextStyle(fontSize: 16)),
                          icon: Icon(Icons.contact_phone),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 14)),
                    ),
                    ),
                  ],
                ),
              )
            )),
      ),
    );
  }
}