import 'package:flutter/material.dart';
import 'models/post.dart';
import 'models/user.dart';
import 'PDP.dart';

class FavoritesPage extends StatelessWidget {
  final List<Post> allPosts;
  final User user;
  final Function(Post) onUpdatePost;

  const FavoritesPage({
    super.key,
    required this.allPosts,
    required this.user,
    required this.onUpdatePost,
  });

  @override
  Widget build(BuildContext context) {
    final favoritedPosts = allPosts.where((post) => post.isFavorited).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
      ),
      body: favoritedPosts.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bookmark_border, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No favorites yet',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap the bookmark icon on posts to save them here',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favoritedPosts.length,
              itemBuilder: (context, index) {
                final post = favoritedPosts[index];
                return GestureDetector(
                  onTap: () async {
                    final updatedPost = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PostDetailPage(post: post, user: user),
                      ),
                    );
                    if (updatedPost != null) {
                      onUpdatePost(updatedPost as Post);
                    }
                  },
                  child: Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12),
                              ),
                              child: Image.asset(
                                post.imagePath,
                                height: 180,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    height: 180,
                                    color: Colors.grey[300],
                                    child: const Icon(Icons.broken_image, size: 50),
                                  );
                                },
                              ),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Icon(Icons.bookmark, color:  Color.fromARGB(255, 255, 208, 22), size: 28),
                            ),
                            Positioned(
                              bottom: 12,
                              left: 12,
                              right: 12,
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.5),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      post.caption,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        const Icon(Icons.location_city, color: Colors.white, size: 14),
                                        const SizedBox(width: 4),
                                        Text(
                                          post.communityClub,
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              const Icon(Icons.favorite, color: Colors.purple, size: 20),
                              const SizedBox(width: 4),
                              Text('${post.likes}'),
                              const SizedBox(width: 16),
                              const Icon(Icons.comment, color: Colors.grey, size: 20),
                              const SizedBox(width: 4),
                              Text('${post.comments.length}'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}