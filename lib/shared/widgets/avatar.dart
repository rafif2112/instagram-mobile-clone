import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

class Avatar extends StatelessWidget {
  const Avatar({super.key, this.noEdit = false, this.isMessage = false});

  final bool noEdit;
  final bool isMessage;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            if (isMessage)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Note..',
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
            if (isMessage) const SizedBox(height: 4),
            Container(
              width: 75,
              height: 75,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://avatars.githubusercontent.com/u/150683544?v=4',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            if (isMessage) const SizedBox(height: 4),
            if (isMessage)
              Text(
                'your note',
                style: TextStyle(color: Colors.grey[500], fontSize: 12),
              ),
          ],
        ),
        if (!noEdit)
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  width: 2,
                ),
              ),
              child: const Icon(
                Icons.add,
                color: Colors.black,
                fontWeight: FontWeight.bold,
                size: 16,
              ),
            ),
          ),
      ],
    );
  }
}

class AllAvatars extends StatelessWidget {
  const AllAvatars({super.key, this.isMessage = false});

  final bool isMessage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10.0),
      child: Column(
        children: [
          if (isMessage)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Hello World',
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
            ),
          if (isMessage) const SizedBox(height: 4),
          Container(
            width: 75,
            height: 75,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).scaffoldBackgroundColor,
            ),
            child: Container(
              margin: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage('assets/images/profile-default.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          if (isMessage) const SizedBox(height: 4),
          if (isMessage)
            const Text(
              'username',
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
        ],
      ),
    );
  }
}
