import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StoryScreen extends StatefulWidget {
  const StoryScreen({
    super.key,
    this.storyDuration = const Duration(seconds: 5),
  });

  final Duration storyDuration;

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progressController;

  @override
  void initState() {
    super.initState();
    _progressController =
        AnimationController(vsync: this, duration: widget.storyDuration)
          ..addListener(() {
            if (mounted) {
              setState(() {});
            }
          })
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed && mounted) {
              Navigator.of(context).maybePop();
            }
          })
          ..forward();
  }

  void _pauseStory() {
    if (_progressController.isAnimating) {
      _progressController.stop();
    }
  }

  void _resumeStory() {
    if (_progressController.status != AnimationStatus.completed &&
        !_progressController.isAnimating) {
      _progressController.forward();
    }
  }

  void _endStory() {
    if (_progressController.isAnimating) {
      _progressController.stop();
      Navigator.of(context).maybePop();
    }
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapCancel: _resumeStory,
                    onLongPress: _pauseStory,
                    onLongPressUp: _resumeStory,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(10),
                        image: const DecorationImage(
                          image: NetworkImage(
                            'https://imgs.search.brave.com/lLaXG_vrePkU7yzZu30Jhz45Nnzevzp-tROrQYZQavw/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9ha2Nk/bi5kZXRpay5uZXQu/aWQvdmlzdWFsLzIw/MjUvMTEvMjgvYW5p/dGEtZGFuLXN1YW1p/LTE3NjQyOTg2Mjcw/NjIuanBlZz93PTcw/MCZxPTkw',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                      // child: Center(
                      //   child: Text(
                      //     'Story Content Here',
                      //     style: GoogleFonts.inter(
                      //       fontSize: 24,
                      //       color: Colors.white,
                      //     ),
                      //   ),
                      // ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    right: 16,
                    child: Column(
                      children: [
                        LinearProgressIndicator(
                          value: _progressController.value,
                          backgroundColor: Colors.white24,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.grey.shade800,
                              backgroundImage: const AssetImage(
                                'assets/images/profile-default.jpg',
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              'Username',
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '  •  2h',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(
                                Icons.close,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15.0,
                vertical: 20,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Focus(
                      onFocusChange: (hasFocus) {
                        if (hasFocus) {
                          _pauseStory();
                        } else {
                          _resumeStory();
                        }
                      },
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: 'Send Message',
                          hintStyle: GoogleFonts.inter(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: CircleAvatar(
                              backgroundColor: Colors.grey.shade700,
                              child: const Icon(
                                Icons.camera_alt,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(color: Colors.grey.shade800),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(color: Colors.grey.shade600),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.favorite_border,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.send, color: Colors.white, size: 30),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
