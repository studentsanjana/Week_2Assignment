import 'package:flutter/material.dart';

class SocialMediaPost extends StatelessWidget {
  const SocialMediaPost({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
    home : Scaffold(
      appBar: AppBar(
        title: const Text("Social Media Post"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      backgroundColor: Colors.grey.shade200,
      body: Center(
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            width: 340,
            padding: const EdgeInsets.all(15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Profile Section
                const Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Sanjana Patel",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          "2 hours ago",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    Spacer(),
                    Icon(Icons.more_vert),
                  ],
                ),

                const SizedBox(height: 15),

                // Caption
                const Text(
                  "Learning Flutter is fun! 🚀 Today I created a beautiful Social Media Post UI using Flutter widgets.",
                  style: TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 15),

                // Post Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    "https://picsum.photos/400/250?random=20",
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 15),

                // Likes and Comments
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.favorite,
                          color: Colors.red,
                          size: 18,
                        ),
                        Text(
                          "1.2K Likes",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Text(
                      "150 Comments",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),

                const Divider(height: 25),

                // Action Buttons
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Icon(Icons.favorite_border, color: Colors.red),
                        SizedBox(height: 5),
                        Text("Like"),
                      ],
                    ),

                    Column(
                      children: [
                        Icon(Icons.comment, color: Colors.blue),
                        SizedBox(height: 5),
                        Text("Comment"),
                      ],
                    ),

                    Column(
                      children: [
                        Icon(Icons.share, color: Colors.green),
                        SizedBox(height: 5),
                        Text("Share"),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.thumb_up),
                    label: const Text("Like Post"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
    );
  }
}
