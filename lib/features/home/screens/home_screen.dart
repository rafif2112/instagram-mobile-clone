import 'package:clone_instagram/shared/widgets/avatar.dart';
import 'package:clone_instagram/features/home/widgets/story_item.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:clone_instagram/features/feed/widgets/feed_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        scrolledUnderElevation: 0.0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.add_outlined, size: 28),
          onPressed: () {},
        ),
        title: Image.asset('assets/images/Instagram-logo.png', height: 32),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, size: 28),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // STORY
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Row(
                  children: [
                    Column(
                      children: [
                        const Avatar(),
                        const SizedBox(height: 5),
                        Text(
                          'Your Story',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 15),
                    ...List.generate(
                      10,
                      (index) => const StoryItem(isStoryExist: true),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // CONTENT FEED - Menggunakan komponen FeedItem
            const FeedItem(
              username: 'rafiff.21',
              location: 'Gedung Sate Bandung',
              profileImageUrl:
                  'https://avatars.githubusercontent.com/u/150683544?v=4',
              postImageUrl:
                  'https://imgs.search.brave.com/do4ugsCLgl5rZL96xLbveuCf6XkkSsi_Lbn0lQsOaro/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly90aHVt/YnMuZHJlYW1zdGlt/ZS5jb20vYi92aWV3/LWdlZHVuZy1zYXRl/LW9sZC1oaXN0b3Jp/Y2FsLWJ1aWxkaW5n/LWFydC1kZWNvLXN0/eWxlLW5vd2FkYXlz/LWJlY29tZS1nb3Zl/cm5vci1vZmZpY2Ut/aWNvbi1sYW5kbWFy/ay0xNzkzNjEyNTIu/anBn',
              likeCount: 1200,
              commentCount: 256,
              caption: '🔥',
              hashtags: ['gedungsate', 'bandung'],
              isLiked: true,
            ),

            const FeedItem(
              username: 'rafiff.21',
              location: 'Tugu Kujang Bogor',
              profileImageUrl:
                  'https://avatars.githubusercontent.com/u/150683544?v=4',
              postImageUrl:
                  'https://imgs.search.brave.com/aS6KkYh2gGXarE1g6pHigPx0rt1Hr2g46ir4bzvf_Uk/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9pLnBp/bmltZy5jb20vb3Jp/Z2luYWxzL2Y3Lzc2/LzNmL2Y3NzYzZjA3/MDg2ODc3NDk1MjRj/Yzg3ODhjNjBlMzZi/LmpwZw',
              likeCount: 1200,
              commentCount: 256,
              caption: '🔥',
              hashtags: ['tugukujangbogor'],
              isLiked: true,
            ),
          ],
        ),
      ),
    );
  }
}
