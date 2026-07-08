import 'package:flutter/material.dart';

class MusicCard extends StatefulWidget {
  const MusicCard({super.key});

  @override
  State<MusicCard> createState() {
    return _MusicCardState();
  }
}

class _MusicCardState extends State<MusicCard> {
  double progress = 50.0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Music Card',
            style: TextStyle(fontSize: 22, color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: Colors.purple,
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
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Album Cover
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        "https://i.ytimg.com/vi/wh-xdXjtPv4/maxresdefault.jpg",
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 5),

                    // Song Name
                    const Text(
                      "Tere Hawale",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.purple),
                    ),
                    const SizedBox(height: 5),
                    Divider(),
                    // Singer Name
                    const Text(
                      "Arijit Singh",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    // Progress Slider
                    Slider(
                      value: progress,
                      min: 0,
                      max: 100,
                      onChanged: (value) {
                        setState(() {
                          progress = value;
                        });
                      },
                    ),

                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('1:15'),
                        Text('3:45'),
                      ],
                    ),

                    const SizedBox(height: 20),

                  //   Music Controls
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.skip_previous),
                        iconSize: 30,
                        onPressed: (){},
                          ),
                      
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.purple,
                        child:  IconButton(onPressed: (){},
                            icon: Icon(Icons.play_arrow, color: Colors.white,),
                        iconSize: 30,),
                      ),

                      IconButton(
                          onPressed: (){},
                          icon: Icon(Icons.pause),
                          iconSize: 30,),

                      IconButton(
                          onPressed: (){},
                          icon: Icon(Icons.skip_next),
                      iconSize: 30,)
                    ],
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(onPressed: (){},
                          icon: Icon(Icons.favorite, size: 20,),
                          label: Text("Add to Playlist"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 16),
                          )),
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