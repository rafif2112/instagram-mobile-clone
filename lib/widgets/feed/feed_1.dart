import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';

class FeedItem extends StatelessWidget {
  final String username;
  final String? location;
  final String profileImageUrl;
  final String postImageUrl;
  final int likeCount;
  final int commentCount;
  final String? caption;
  final List<String>? hashtags;
  final bool isLiked;

  const FeedItem({
    super.key,
    required this.username,
    this.location,
    required this.profileImageUrl,
    required this.postImageUrl,
    this.likeCount = 0,
    this.commentCount = 0,
    this.caption,
    this.hashtags,
    this.isLiked = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header (Profile, Username, Location)
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8.0,
            vertical: 8.0,
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(profileImageUrl),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      username,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    if (location != null)
                      Text(
                        location!,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                  ],
                ),
              ),
              const Icon(Icons.more_vert, color: Colors.white),
            ],
          ),
        ),

        // Post Image
        Container(
          width: double.infinity,
          height: 400,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(postImageUrl),
              fit: BoxFit.cover,
            ),
          ),
        ),

        // Action Buttons (Like, Comment, Share, Bookmark)
        Row(
          children: [
            IconButton(
              icon: Row(
                children: [
                  Icon(
                    isLiked ? Icons.favorite : Icons.favorite_border,
                    size: 28,
                    color: isLiked ? Colors.red : Colors.white,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formatCount(likeCount),
                    style: GoogleFonts.inter(fontSize: 14),
                  ),
                ],
              ),
              onPressed: () {
                // Aksi ketika ikon suka ditekan
              },
            ),
            IconButton(
              icon: Row(
                children: [
                  const Icon(Ionicons.chatbubble_outline, size: 28),
                  const SizedBox(width: 4),
                  Text(
                    _formatCount(commentCount),
                    style: GoogleFonts.inter(fontSize: 14),
                  ),
                ],
              ),
              onPressed: () {
                // Aksi ketika ikon komentar ditekan
              },
            ),
            IconButton(
              icon: const Icon(Icons.repeat, size: 28),
              onPressed: () {
                // Aksi ketika ikon repost ditekan
              },
            ),
            IconButton(
              icon: const Icon(Ionicons.paper_plane_outline, size: 28),
              onPressed: () {
                // Aksi ketika ikon kirim ditekan
              },
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.bookmark_border, size: 28),
              onPressed: () {
                // Aksi ketika ikon simpan ditekan
              },
            ),
          ],
        ),

        // Like Info and Caption
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Liked by info
              Row(
                children: [
                  Stack(
                    children: [
                      const SizedBox(width: 12),
                      CircleAvatar(
                        radius: 10,
                        backgroundImage: NetworkImage(profileImageUrl),
                      ),
                    ],
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                        children: [
                          const TextSpan(text: 'Liked by '),
                          const TextSpan(
                            text: 'andkstrr',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: ' and ${_formatCount(likeCount - 1)} others',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // Caption
              if (caption != null) ...[
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                    children: [
                      TextSpan(
                        text: '$username ',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      TextSpan(text: caption),
                    ],
                  ),
                ),
              ],

              // Hashtags
              if (hashtags != null && hashtags!.isNotEmpty) ...[
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.blue,
                    ),
                    children: hashtags!
                        .map((tag) => TextSpan(text: '#$tag '))
                        .toList(),
                  ),
                ),
              ],

              const SizedBox(height: 8),
            ],
          ),
        ),
      ],
    );
  }

  String _formatCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }
}