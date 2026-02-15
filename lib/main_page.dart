import 'package:flutter/material.dart';
import 'package:flutterproj/PDP.dart';
import 'models/post.dart';
import 'models/user.dart';
import 'profile_page.dart';
import 'about_page.dart'; 
import 'favourites_page.dart';


class MainPage extends StatefulWidget {
  final User user;

  const MainPage({super.key, required this.user});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final List<Post> allPosts = [
    // Sunrise Heights CC posts
    Post(
      imagePath: 'images/cny2.jpg',
      caption: 'Chinese new year party at Sunrise Heights CC on the 15th',
      communityClub: 'Sunrise Heights CC',
      likes: 42,
      comments: [
        'Will be there! ',
        'Can\'t wait for the celebration!',
        'What time does it start?',
        'will the kids get free ongpaos lol',
      ],
      commentProfilePics: [
        'images/mad_pfps/1.png',
        'images/mad_pfps/3.png',
        'images/mad_pfps/5.png',
        'images/mad_pfps/2.png',
      ],
    ),
    Post(
      imagePath: 'images/yoga1.png',
      caption: 'Yoga classes every Saturday morning!',
      communityClub: 'Sunrise Heights CC',
      likes: 23,
      comments: [
        'looks tiring AF',
        'Is it free?',
      ],
      commentProfilePics: [
        'images/mad_pfps/4.png',
        'images/mad_pfps/1.png',
      ],
    ),
    
    // Harmony Gardens CC posts
    Post(
      imagePath: 'images/hdb1.jpg',
      caption: 'Block 143 is under renovation',
      communityClub: 'Harmony Gardens CC',
      likes: 18,
      comments: [
        'Finally! It\'s been long overdue',
        'How long will this take?',
        'Hope they fix the lift too. its stinky there',
      ],
      commentProfilePics: [
        'images/mad_pfps/4.png',
        'images/mad_pfps/6.png',
        'images/mad_pfps/2.png',
      ],
    ),
    Post(
      imagePath: 'images/Hscreening.png',
      caption: 'Free health screening this weekend',
      communityClub: 'Harmony Gardens CC',
      likes: 31,
      comments: [
        'Thanks for the info!',
      ],
      commentProfilePics: [
        'images/mad_pfps/5.png',
      ],
    ),
    
    // Unity Plaza CC posts
    Post(
      imagePath: 'images/hdbfriends1.jpg',
      caption: 'Community paper origami classes',
      communityClub: 'Unity Plaza CC',
      likes: 35,
      comments: [
        'My kids loved this!',
        'When is the next session?',
        'Great initiative for the community 👍',
        'this is great for the oldies lol',
        'The instructor was amazing',
      ],
      commentProfilePics: [
        'images/mad_pfps/3.png',
        'images/mad_pfps/1.png',
        'images/mad_pfps/5.png',
        'images/mad_pfps/6.png',
        'images/mad_pfps/4.png',
      ],
    ),
    Post(
      imagePath: 'images/Hawker.png',
      caption: 'Hawker center open again after cleaning',
      communityClub: 'Unity Plaza CC',
      likes: 45,
      comments: [
        'Finally!',
        'Time to get my chicken rice fix',
      ],
      commentProfilePics: [
        'images/mad_pfps/2.png',
        'images/mad_pfps/6.png',
      ],
    ),
    
    // Greenwood Estate CC posts
    Post(
      imagePath: 'images/hdbfriends2.jpg',
      caption: 'Community service',
      communityClub: 'Greenwood Estate CC',
      likes: 56,
      comments: [
        'Proud of our community!',
        'Thank you volunteers! ❤️',
        'How can I sign up for the next one?',
        'Amazing turnout!',
      ],
      commentProfilePics: [
        'images/mad_pfps/2.png',
        'images/mad_pfps/5.png',
        'images/mad_pfps/1.png',
        'images/mad_pfps/3.png',
      ],
    ),
    Post(
      imagePath: 'images/newyear1.jpg',
      caption: 'Bye 2025, hello 2026',
      communityClub: 'Greenwood Estate CC',
      likes: 89,
      comments: [
        'Happy New Year everyone! 🎊',
        'Wishing everyone a blessed 2026!',
        'Best year yet!',
        'New year, new opportunities!',
        'THANK GOD.',
        'Cheers to 2026! 🥂',
      ],
      commentProfilePics: [
        'images/mad_pfps/6.png',
        'images/mad_pfps/2.png',
        'images/mad_pfps/4.png',
        'images/mad_pfps/1.png',
        'images/mad_pfps/5.png',
        'images/mad_pfps/3.png',
      ],
    ),
    Post(
      imagePath: 'images/Playground.png',
      caption: 'New playground opening next week!',
      communityClub: 'Greenwood Estate CC',
      likes: 67,
      comments: [
        'Can\'t wait to bring the kids',
      ],
      commentProfilePics: [
        'images/mad_pfps/3.png',
      ],
    ),
  ];

  List<Post> filteredPosts = [];
  final TextEditingController searchController = TextEditingController();
  String selectedCommunityFilter = 'All CCs';
  
  int _selectedIndex = 1; 

  final List<String> communityFilters = [
    'All CCs',
    'Sunrise Heights CC',
    'Harmony Gardens CC',
    'Unity Plaza CC',
    'Greenwood Estate CC',
  ];

  @override
  void initState() {
    super.initState();
    filteredPosts = allPosts;
    searchController.addListener(_filterPosts);
  }

  @override
  void dispose() {
    searchController.removeListener(_filterPosts);
    searchController.dispose();
    super.dispose();
  }

  void _filterPosts() {
    String query = searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty && selectedCommunityFilter == 'All CCs') {
        filteredPosts = List.from(allPosts);
      } else {
        filteredPosts = allPosts.where((post) {
          bool matchesSearch = query.isEmpty || post.caption.toLowerCase().contains(query);
          bool matchesCC = selectedCommunityFilter == 'All CCs' || post.communityClub == selectedCommunityFilter;
          return matchesSearch && matchesCC;
        }).toList();
      }
    });
  }

  void _updatePost(Post updatedPost) {
    final index = allPosts.indexWhere((post) => 
      post.imagePath == updatedPost.imagePath && 
      post.caption == updatedPost.caption
    );
    
    if (index != -1) {
      allPosts[index] = updatedPost;
      _filterPosts(); 
    }
  }








//soconfusing
void _onItemTapped(int index) {
  setState(() {
    _selectedIndex = index;
  });
  
  switch (index) {
    case 0: // profile
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProfilePage(user: widget.user),
        ),
      ).then((_) {
        setState(() {
          _selectedIndex = 1; // backtohome
        });
      });
      break;
      
    case 1: // Home default!!
      break;
      
    case 2: // about
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const AboutPage(),
        ),
      ).then((_) {
        setState(() {
          _selectedIndex = 1; // gobackhome
        });
      });
      break;
      
    case 3: // faves
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FavoritesPage(
            allPosts: allPosts,
            user: widget.user,
            onUpdatePost: _updatePost,
          ),
        ),
      ).then((_) {
        setState(() {
          _selectedIndex = 1; // back2home
        });
      });
      break;
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProfilePage(user: widget.user),
                        ),
                      ).then((_) {
                        setState(() {
                          _selectedIndex = 1;
                        });
                      });
                    },
                    child: CircleAvatar(
                      radius: 24,
                      backgroundImage: AssetImage(widget.user.profilePic),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome ${widget.user.name}!',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          'Recent updates',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 3,
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: TextField(
                        controller: searchController,
                        decoration: const InputDecoration(
                          hintText: 'Search posts...',
                          prefixIcon: Icon(Icons.search, size: 20),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // CC filter dropdown
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.purple[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.purple[200]!),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.location_city, color: Colors.purple, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedCommunityFilter,
                          isExpanded: true,
                          items: communityFilters.map((String filter) {
                            return DropdownMenuItem<String>(
                              value: filter,
                              child: Text(
                                filter,
                                style: const TextStyle(fontSize: 14),
                              ),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              setState(() {
                                selectedCommunityFilter = newValue;
                                _filterPosts();
                              });
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            if (searchController.text.isNotEmpty || selectedCommunityFilter != 'All CCs')
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Text(
                      '${filteredPosts.length} result${filteredPosts.length != 1 ? 's' : ''} found',
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 8),

            Expanded(
              child: filteredPosts.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 64,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No posts found',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Try a different filter or search term',
                            style: TextStyle(
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.all(16),
                      children: filteredPosts.map((post) => _postCard(context, post)).toList(),
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            activeIcon: Icon(Icons.info),
            label: 'About',
          ),
          BottomNavigationBarItem(
  icon: Icon(Icons.star_border),
  activeIcon: Icon(Icons.star),
  label: 'Favorites',
),
        ],
      ),
    );
  }

  Widget _postCard(BuildContext context, Post post) {
    return GestureDetector(
      onTap: () async {
        final updatedPost = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PostDetailPage(post: post, user: widget.user),
          ),
        );
        
        if (updatedPost != null && mounted) {
          _updatePost(updatedPost as Post);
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
                        width: double.infinity,
                        color: Colors.grey[300],
                        child: const Icon(Icons.broken_image, size: 50),
                      );
                    },
                  ),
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
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              child: Row(
                children: [
                  const Icon(Icons.favorite, color: Colors.purple),
                  const SizedBox(width: 4),
                  Text('${post.likes}'),
                  const SizedBox(width: 16),
                  const Icon(Icons.comment, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text('${post.comments.length}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

