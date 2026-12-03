import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of 10 posts built with ListView.builder.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    required this.shares,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final int comments;
  final int shares;
  final String? imageAsset; // null = no image on this post
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    // Lab 1A posts (kept).
    Post(authorName: 'Mark Ivan', date: 'October 26', text: 'Hej!',
        likes: 100, comments: 12, shares: 3),
    Post(authorName: 'Kenneth Caponga', date: 'December 2', text: 'Life is good!',
        likes: 200, comments: 42, shares: 5,
        imageAsset: 'assets/images/post_image1.png'),
    // 8 new posts.
    Post(authorName: 'Ana Reyes', date: 'December 1',
        text: 'Finished my Flutter lab today!',
        likes: 85, comments: 9, shares: 2),
    Post(authorName: 'John Cruz', date: 'November 30',
        text: 'Sunset at Manila Bay.',
        likes: 340, comments: 28, shares: 14,
        imageAsset: 'assets/images/post_image2.png'),
    Post(authorName: 'Maria Santos', date: 'November 29',
        text: 'Coffee and code, the perfect combo.',
        likes: 120, comments: 15, shares: 1),
    Post(authorName: 'Paolo Lim', date: 'November 28',
        text: 'New laptop setup is ready.',
        likes: 210, comments: 31, shares: 6,
        imageAsset: 'assets/images/post_image3.png'),
    Post(authorName: 'Jessa Dela Cruz', date: 'November 27',
        text: 'Anyone up for study group tonight?',
        likes: 45, comments: 22, shares: 0),
    Post(authorName: 'Carlo Mendoza', date: 'November 26',
        text: 'Weekend road trip!',
        likes: 410, comments: 55, shares: 20,
        imageAsset: 'assets/images/post_image4.png'),
    Post(authorName: 'Bea Villanueva', date: 'November 25',
        text: 'Grateful for good friends.',
        likes: 175, comments: 18, shares: 4),
    Post(authorName: 'Ethan Tan', date: 'November 24',
        text: 'Finals week survival mode: on.',
        likes: 95, comments: 11, shares: 2,
        imageAsset: 'assets/images/post_image5.png'),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          imageAsset: post.imageAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}