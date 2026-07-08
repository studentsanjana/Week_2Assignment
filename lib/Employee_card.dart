import 'package:flutter/material.dart';

class Employee_card extends StatelessWidget {
  const Employee_card({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF0D47A1), // Professional Blue
          title: const Text(
            'Employee Card',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        backgroundColor: const Color(0xFFEAF4FF), // Light Blue Background
        body: Center(
          child: Card(
            color: Colors.white,
            elevation: 10,
            shadowColor: Colors.blueGrey,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                width: 340,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircleAvatar(
                      radius: 35,
                      backgroundColor: Color(0xFF1565C0),
                      child: Icon(
                        Icons.business,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'Gitakshmi Technology Pvt.ltd',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0D47A1),
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 20),

                    const CircleAvatar(
                      backgroundColor: Color(0xFF42A5F5),
                      radius: 40,
                      child: Icon(
                        Icons.person,
                        size: 50,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      "Aakash Nayaka",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      "Business Analyst",
                      style: TextStyle(
                        color: Colors.blueGrey,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 15),
                    const Divider(),
                    const SizedBox(height: 10),

                    const Row(
                      children: [
                        Icon(
                          Icons.person,
                          size: 25,
                          color: Color(0xFF1565C0),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Employee Id : 101",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    const Row(
                      children: [
                        Icon(
                          Icons.apartment,
                          size: 25,
                          color: Color(0xFF1565C0),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Department : IT",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    const Row(
                      children: [
                        Icon(
                          Icons.phone,
                          size: 25,
                          color: Color(0xFF1565C0),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "+91 9638634964",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    const Row(
                      children: [
                        Icon(
                          Icons.email,
                          size: 25,
                          color: Color(0xFF1565C0),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "aakashnayaka2006@gmail.com",
                            style: TextStyle(fontSize: 17),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.verified_user,
                          color: Colors.white,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0D47A1),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                        ),
                        label: const Text(
                          "Employee",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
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