import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Instagram Dark UI Prototype',
      theme: ThemeData.dark(),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  // Fixed list of post images
  final List<String> postImages = [
    "https://tse1.mm.bing.net/th/id/OIP.sjRpKRI-LDnfUzpoqQvIAQHaEK?rs=1&pid=ImgDetMain&o=7&rm=3",
    "https://th.bing.com/th/id/OIP.QCooHNGPDSLbzGxu5_JNOwHaEK?w=289&h=180&c=7&r=0&o=7&pid=1.7&rm=3",
    "https://th.bing.com/th/id/OIP.WlddRTvhZpNl9-Gwbx_BJAHaFj?w=226&h=180&c=7&r=0&o=7&pid=1.7&rm=3",
    "https://th.bing.com/th/id/OIP.t10Cjf5YGv_-wKRO8FvGzAHaEK?w=329&h=185&c=7&r=0&o=7&pid=1.7&rm=3",
    "https://th.bing.com/th/id/OIP.n3_1WA6SeGqdR8G8F1_NdAHaEo?w=283&h=180&c=7&r=0&o=7&pid=1.7&rm=3",
  ];

  // Fixed list of story usernames
  final List<String> storyUsernames = [
    "Emma",
    "Liam",
    "Sophia",
    "Noah",
    "Olivia",
    "Ava",
    "Mason",
    "Isabella",
    "Ethan",
    "Mia",
  ];

  // Generate posts with fixed images
  List<Map<String, String>> generatePosts(int count) {
    return List.generate(
      count,
          (index) => {
        "username": "itsmezel$index",
        "profileImage": "https://i.pravatar.cc/150?img=${index + 1}",
        "postImage": postImages[index % postImages.length],
        "caption": "This is caption for post $index",
      },
    );
  }

  // Generate stories with fixed usernames
  List<Map<String, String>> generateStories(int count) {
    return List.generate(
      count,
          (index) => {
        "username": storyUsernames[index % storyUsernames.length],
        "image": "https://i.pravatar.cc/150?img=${(index + 10) % 70 + 1}",
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final posts = generatePosts(10);
    final stories = generateStories(10);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 1,
        title: Text(
          "Storyline",
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Billabong',
            fontSize: 32,
          ),
        ),
        centerTitle: true,
        actions: [
          Icon(Icons.add_box_outlined, color: Colors.white),
          SizedBox(width: 12),
          Icon(Icons.favorite_border, color: Colors.white),
          SizedBox(width: 12),
          Icon(Icons.send_outlined, color: Colors.white),
          SizedBox(width: 8),
        ],
      ),
      body: ListView(
        children: [
          // Stories Section
          Container(
            height: 100,
            padding: EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: stories.length,
              itemBuilder: (context, index) {
                final story = stories[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(story["image"]!),
                      ),
                      SizedBox(height: 4),
                      Text(
                        story["username"]!,
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Divider(color: Colors.grey[800], height: 1),
          // Posts Section
          ...posts.map((post) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Post Header
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(post["profileImage"]!),
                      ),
                      SizedBox(width: 8),
                      Text(
                        post["username"]!,
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      Spacer(),
                      Icon(Icons.more_vert, color: Colors.white),
                    ],
                  ),
                ),
                // Post Image
                Image.network(
                  post["postImage"]!,
                  fit: BoxFit.cover,
                  height: 300,
                ),
                // Action Buttons (non-functional)
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Row(
                    children: [
                      Icon(Icons.favorite_border, color: Colors.white),
                      SizedBox(width: 16),
                      Icon(Icons.comment_outlined, color: Colors.white),
                      SizedBox(width: 16),
                      Icon(Icons.send_outlined, color: Colors.white),
                      Spacer(),
                      Icon(Icons.bookmark_border, color: Colors.white),
                    ],
                  ),
                ),
                // Caption
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(color: Colors.white),
                      children: [
                        TextSpan(
                            text: post["username"],
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(text: " ${post["caption"]}"),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16),
              ],
            );
          }).toList(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
              icon: Icon(Icons.video_collection), label: "Reels"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined), label: "Shop"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
    );
  }
}