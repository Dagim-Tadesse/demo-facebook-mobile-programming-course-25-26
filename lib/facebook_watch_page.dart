import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import 'auth_service.dart';
import 'facebook_friends_page.dart';
import 'facebook_home_page.dart';
import 'sign_in_page.dart';

class FacebookWatchPage extends StatefulWidget {
  const FacebookWatchPage({super.key});

  @override
  State<FacebookWatchPage> createState() => _FacebookWatchPageState();
}

class _FacebookWatchPageState extends State<FacebookWatchPage> {
  final List<_VideoItem> _videos = const [
    _VideoItem(
      title: 'Vine classic - duck army',
      channel: 'Fun Clips',
      views: 1200000,
      videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
    ),
    _VideoItem(
      title: 'Grape stomp fall',
      channel: 'LOL TV',
      views: 980000,
      videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
    ),
    _VideoItem(
      title: 'Dramatic chipmunk remaster',
      channel: 'Retro Memes',
      views: 760000,
      videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4',
    ),
    _VideoItem(
      title: 'Water bottle flip',
      channel: 'Trick Shots',
      views: 540000,
      videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4',
    ),
    _VideoItem(
      title: 'Cat knocks glass',
      channel: 'Cat Central',
      views: 430000,
      videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/WeAreGoingOnBullrun.mp4',
    ),
    _VideoItem(
      title: 'Backyard slip n slide fail',
      channel: 'Fail Army',
      views: 390000,
      videoUrl:
          'https://sample-videos.com/video321/mp4/720/big_buck_bunny_720p_1mb.mp4',
    ),
    _VideoItem(
      title: 'Dancing kid loop',
      channel: 'Dance Hub',
      views: 350000,
      videoUrl: 'https://sample-videos.com/video321/mp4/720/sample-5s.mp4',
    ),
    _VideoItem(
      title: 'Unexpected parkour',
      channel: 'Random Fails',
      views: 320000,
      videoUrl: 'https://sample-videos.com/video321/mp4/720/sample-10s.mp4',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: _buildAppBar(context),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: _videos.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) => _VideoCard(item: _videos[index]),
      ),
      bottomNavigationBar: _buildBottomNav(currentIndex: 2),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      title: Row(
        children: [
          const Text(
            'facebook',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1877F2),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F2F5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search Facebook',
                  hintStyle: TextStyle(color: Color(0xFF65676B)),
                  prefixIcon: Icon(Icons.search, color: Color(0xFF65676B)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.chat, color: Color(0xFF1877F2)),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.notifications, color: Color(0xFF1877F2)),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.logout, color: Color(0xFF1877F2)),
          tooltip: 'Sign out',
          onPressed: () async {
            await AuthService().signOut();
            if (mounted) {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const SignInPage()),
              );
            }
          },
        ),
      ],
    );
  }

  Widget _buildBottomNav({required int currentIndex}) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1877F2),
        unselectedItemColor: const Color(0xFF65676B),
        currentIndex: currentIndex,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const FacebookHomePage()),
              );
              break;
            case 1:
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const FacebookFriendsPage()),
              );
              break;
            case 2:
              // Already on Watch
              break;
            default:
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Page coming soon')));
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Friends'),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle_outline),
            label: 'Watch',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: 'Marketplace',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
      ),
    );
  }
}

class _VideoItem {
  final String title;
  final String channel;
  final int views;
  final String videoUrl;

  const _VideoItem({
    required this.title,
    required this.channel,
    required this.views,
    required this.videoUrl,
  });
}

class _VideoCard extends StatefulWidget {
  final _VideoItem item;
  const _VideoCard({required this.item});

  @override
  State<_VideoCard> createState() => _VideoCardState();
}

class _VideoCardState extends State<_VideoCard> {
  late final VideoPlayerController _controller;
  late final Future<void> _initializeFuture;
  bool _isMuted = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.item.videoUrl),
    );
    _initializeFuture = _controller.initialize();
    _controller.setLooping(true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  FutureBuilder<void>(
                    future: _initializeFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        return VideoPlayer(_controller);
                      }
                      if (snapshot.hasError) {
                        return Container(
                          color: const Color(0xFFF0F2F5),
                          child: const Center(
                            child: Text('Unable to load video'),
                          ),
                        );
                      }
                      return Container(
                        color: const Color(0xFFF0F2F5),
                        child: const Center(child: CircularProgressIndicator()),
                      );
                    },
                  ),
                  Positioned(
                    bottom: 12,
                    right: 12,
                    child: Row(
                      children: [
                        _roundedButton(
                          icon: _controller.value.isPlaying
                              ? Icons.pause
                              : Icons.play_arrow,
                          onTap: () {
                            setState(() {
                              _controller.value.isPlaying
                                  ? _controller.pause()
                                  : _controller.play();
                            });
                          },
                        ),
                        const SizedBox(width: 8),
                        _roundedButton(
                          icon: _isMuted ? Icons.volume_off : Icons.volume_up,
                          onTap: () {
                            setState(() {
                              _isMuted = !_isMuted;
                              _controller.setVolume(_isMuted ? 0 : 1);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.item.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${widget.item.channel} • ${widget.item.views} views',
                  style: const TextStyle(color: Color(0xFF65676B)),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    _Action(icon: Icons.thumb_up_outlined, label: 'Like'),
                    _Action(icon: Icons.comment_outlined, label: 'Comment'),
                    _Action(icon: Icons.share, label: 'Share'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _roundedButton({required IconData icon, required VoidCallback onTap}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Material(
        color: Colors.black54,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 36,
            width: 36,
            child: Icon(icon, color: Colors.white, size: 20),
          ),
        ),
      ),
    );
  }
}

class _Action extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Action({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF65676B), size: 20),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF65676B),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
