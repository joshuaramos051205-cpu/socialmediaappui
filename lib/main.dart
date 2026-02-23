import 'package:flutter/material.dart';
import 'package:vimeo_video_player/vimeo_video_player.dart';

void main() {
  runApp(const SocialApp());
}

class SocialApp extends StatelessWidget {
  const SocialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: const Text('InstantAi', 
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, letterSpacing: -1)),
        actions: [
          IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
          IconButton(icon: const Icon(Icons.chat_bubble_outline), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- STORY BAR ---
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemCount: 10,
                itemBuilder: (context, index) => StoryItem(index: index),
              ),
            ),
            const Divider(height: 1, thickness: 0.5),

            // --- POST 1 (IMAGE) ---
            const PostCard(
              username: "boy_minecraft",
              location: "ComputerShop",
              imageUrl: "assets/chicken.jpg",
              caption: "My Favorite Animal in Minecraft <3",
              likes: "1,240",
            ),

            // --- POST 2 (VIMEO VIDEO) ---
            const PostCard(
              username: "vimeo_creator",
              location: "Online",
              isVideo: true,
              vimeoUrl: "https://vimeo.com/753s580183",
              caption: "Check out this Vimeo cinematic! 🎬",
              likes: "3,500",
            ),

            // --- POST 3 (IMAGE) ---
            const PostCard(
              username: "coffee_lungs",
              location: "LikodBahayLang",
              imageUrl: "assets/greatest.jpeg",
              caption: "Best coffee, Greatest White",
              likes: "850",
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: 'Add'),
          BottomNavigationBarItem(icon: Icon(Icons.video_library_outlined), label: 'Reels'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  final String username;
  final String location;
  final String? imageUrl;
  final String caption;
  final String likes;
  final bool isVideo;
  final String? vimeoUrl;

  const PostCard({
    super.key,
    required this.username,
    required this.location,
    this.imageUrl,
    required this.caption,
    required this.likes,
    this.isVideo = false,
    this.vimeoUrl,
  });

  @override
  Widget build(BuildContext context) {
    // Helper to get only the ID numbers from the URL string
    String? vimeoId;
    if (vimeoUrl != null) {
      vimeoId = vimeoUrl!.split('/').last;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          dense: true,
          leading: const CircleAvatar(radius: 18, backgroundColor: Colors.blueGrey),
          title: Text(username, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(location),
          trailing: const Icon(Icons.more_horiz),
        ),

        // --- MEDIA SECTION ---
        Container(
          width: double.infinity,
          height: 400,
          color: Colors.black,
          child: isVideo && vimeoId != null
              ? VimeoVideoPlayer(
                  videoId: vimeoId, // CORRECT parameter for version 1.0.3
                )
              : (imageUrl != null
                  ? Image.asset(
                      imageUrl!, 
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => 
                        const Center(child: Text("Asset not found", style: TextStyle(color: Colors.white))),
                    )
                  : const Icon(Icons.image, size: 50, color: Colors.grey)),
        ),

        // Interaction Bar
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
          child: Row(
            children: [
              Icon(Icons.favorite_border, size: 28),
              SizedBox(width: 16),
              Icon(Icons.chat_bubble_outline, size: 26),
              SizedBox(width: 16),
              Icon(Icons.send_outlined, size: 26),
              Spacer(),
              Icon(Icons.bookmark_border, size: 28),
            ],
          ),
        ),

        // Caption Section
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$likes likes', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.black),
                  children: [
                    TextSpan(text: '$username ', style: const TextStyle(fontWeight: FontWeight.bold)),
                    TextSpan(text: caption),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }
}

class StoryItem extends StatelessWidget {
  final int index;
  const StoryItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(2.5),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Colors.yellow, Colors.orange, Colors.purple, Colors.pink],
              ),
            ),
            child: CircleAvatar(
              radius: 28,
              backgroundColor: Colors.grey[200],
              child: const Icon(Icons.person, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 4),
          Text("User_$index", style: const TextStyle(fontSize: 11)),
        ],
      ),
    );
  }
}