import 'package:flutter/material.dart';

class FacebookHome extends StatefulWidget {
  const FacebookHome({super.key});

  @override
 FacebookHomeState createState() => FacebookHomeState();
}

class FacebookHomeState extends State<FacebookHome> {
  int _selectedIndex = 0;

  // Dummy data for posts
  final List<Map<String, dynamic>> _posts = [
    {
      'name': 'Abel Getachew',
      'profileImage': 'A',
      'time': '2 hrs',
      'content': 'This is the real facebook',
      'likes': '989K',
      'comments': '1.2K',
      'shares': '345',
      'isLiked': true,
    },
    {
      'name': 'Abdulaziz Mohammedsani',
      'profileImage': 'A',
      'time': '5 hrs',
      'content': 'Research shows that: If you read hard enough you can fail any exam you want \n\n since i am a selfish man who wont even share his code, i say that is true',
      'imageUrl': 'https://images.unsplash.com/photo-1551650975-87deedd944c3?w=400',
      'likes': '2.4K',
      'comments': '456',
      'shares': '89',
      'isLiked': false,
    },
    {
      'name': 'Tech +(ET)',
      'profileImage': 'T',
      'time': '1 day',
      'content': 'Meta announces new AI features for Facebook and Instagram. The future is here!',
      'likes': '1M+',
      'comments': '987',
      'shares': '1.2K',
      'isLiked': true,
    },
  ];

  final List<Map<String, dynamic>> _stories = [
    {'name': 'Add Story', 'image': '+', 'isAdd': true},
    {'name': 'Mark', 'image': 'M', 'color': Colors.blue},
    {'name': 'Sarah', 'image': 'S', 'color': Colors.pink},
    {'name': 'John', 'image': 'J', 'color': Colors.green},
    {'name': 'Emma', 'image': 'E', 'color': Colors.orange},
    {'name': 'Alex', 'image': 'A', 'color': Colors.purple},
  ];


  final List<BottomNavigationBarItem> _bottomNavItems = const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: 'Home',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.people),
      label: 'Friends',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.add_box_outlined),
      label: 'Post',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.notifications),
      label: 'Notifications',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.menu),
      label: 'Menu',
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  Widget _buildStoryCircle(Map<String, dynamic> story) {
    // Use a fixed-size container to prevent overflow
    return SizedBox(
      width: 100, // Give it a consistent width
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, // Center the content vertically
        children: [
          Container(
            width: 70, // Slightly smaller to fit text comfortably
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: story['isAdd'] == true
                  ? Border.all(color: Colors.grey[300]!, width: 2)
                  : Border.all(color: const Color(0xFF1877F2), width: 3),
            ),
            child: CircleAvatar(
              backgroundColor: story['isAdd'] == true
                  ? Colors.grey[100]
                  : story['color'] ?? Colors.blueGrey,
              child: story['isAdd'] == true
                  ? const Icon(Icons.add, color: Color(0xFF1877F2), size: 30)
                  : Text(
                story['image'],
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            story['name'],
            style: const TextStyle(fontSize: 12),
            overflow: TextOverflow.ellipsis, // Prevents long names from wrapping and overflowing
          ),
        ],
      ),
    );
  }


  Widget _buildPost(Map<String, dynamic> post) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.blue[800],
                  child: Text(
                    post['profileImage'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '${post['time']} • 🌍',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_horiz),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              post['content'],
              style: const TextStyle(fontSize: 15),
            ),
            if (post.containsKey('imageUrl'))
              Container(
                margin: const EdgeInsets.only(top: 12),
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: NetworkImage(post['imageUrl']),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Color(0xFF1877F2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                          Icons.thumb_up, size: 12, color: Colors.white),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${post['likes']}',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      '${post['comments']} comments',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      '${post['shares']} shares',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ),
            const Divider(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildPostButton(
                  Icons.thumb_up,
                  post['isLiked'] ? 'Liked' : 'Like',
                  post['isLiked'] ? const Color(0xFF1877F2) : Colors.grey[600]!,
                      () {
                    setState(() {
                      post['isLiked'] = !post['isLiked'];
                      if (post['isLiked']) {
                        post['likes'] = '${int.parse(
                            post['likes'].toString().replaceAll('K', '000')) +
                            1}';
                      }
                    });
                  },
                ),
                _buildPostButton(
                    Icons.comment, 'Comment', Colors.grey[600]!, () {}),
                _buildPostButton(
                    Icons.share, 'Share', Colors.grey[600]!, () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostButton(IconData icon, String text, Color color,
      VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 6),
            Text(
              text,
              style: TextStyle(color: color, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'facebook',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1877F2),
            letterSpacing: -1,
          ),
        ),
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey[200],
              ),
              child: const Icon(Icons.search, size: 24),
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey[200],
              ),
              child: const Icon(Icons.message, size: 24),
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Create Post Card
            Card(
              margin: const EdgeInsets.all(8),
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: Color(0xFF1877F2),
                          child: Icon(Icons.person, color: Colors.white),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: InkWell(
                            onTap: () {},
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey[300]!),
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Text(
                                "What's on your mind?",
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildActionButton(Icons.videocam, 'Live', Colors.red),
                        _buildActionButton(
                            Icons.photo_library, 'Photo', Colors.green),
                        _buildActionButton(
                            Icons.video_call, 'Room', Colors.purple),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Stories Section
            SizedBox(
              height: 130,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Text(
                      'Stories',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _stories.length,
                      itemBuilder: (context, index) {
                        return _buildStoryCircle(_stories[index]);
                      },
                    ),
                  ),
                ],
              ),
            ),


            // Posts
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _posts.length,
              itemBuilder: (context, index) {
                return _buildPost(_posts[index]);
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: _bottomNavItems,
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF1877F2),
        unselectedItemColor: Colors.grey[600],
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String text, Color color) {
    return InkWell(
      onTap: () {},
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: Colors.grey[700],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

}