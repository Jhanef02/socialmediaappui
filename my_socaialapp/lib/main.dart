import 'package:flutter/material.dart';
import 'post_model.dart';
import 'post_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();

  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Roblox Social',
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00A2FF),
          brightness: Brightness.light,
          surface: Colors.white,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF2F4F5),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00A2FF),
          brightness: Brightness.dark,
          surface: const Color(0xFF393B3D),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF1B1D1F), // Deeper Dark
      ),
      themeMode: _themeMode,
      home: const MyHomePage(title: 'DISCOVER'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Post> posts = [
    Post(
      username: 'Jandel',
      userImageUrl: 'https://tse4.mm.bing.net/th/id/OIP.l1HKXyaUVz-NQoykU8wUgQHaHa?rs=1&pid=ImgDetMain&o=7&rm=3',
      postImageUrl: 'https://tse2.mm.bing.net/th/id/OIP.CLGth7CkNuVb8-ZT9FdRcQHaEK?rs=1&pid=ImgDetMain&o=7&rm=3',
      caption: 'Check the New Game! #Roblox',
      timestamp: 'Today',
      postType: PostType.image,
    ),
    Post(
      username: 'Sammy',
      userImageUrl: 'https://fwmedia.fandomwire.com/wp-content/uploads/2025/11/20070744/SpyderSammy.jpg',
      postImageUrl: 'https://i.ytimg.com/vi/ba_Jrf_Hlqg/maxresdefault.jpg',
      caption: 'New Brainrots! 🏁',
      timestamp: '2m ago',
      postType: PostType.image,
    ),
    Post(
      username: 'Newfissy',
      userImageUrl: 'https://static.wikia.nocookie.net/roblox/images/3/36/NewFissy.png/revision/latest?cb=20220320103806',
      postImageUrl: 'https://media.karousell.com/media/photos/products/2026/2/18/adopt_me_pets__bundle_1771394415_1983a2c3_progressive.jpg',
      caption: 'Another day, another egg cracked 🥚✨',
      timestamp: '1m ago',
      postType: PostType.image,
    ),
    Post(
      username: 'Badimo',
      userImageUrl: 'https://tse2.mm.bing.net/th/id/OIP.kB7tS_f62Zm5C9fObxRp2gHaEK?rs=1&pid=ImgDetMain&o=7&rm=3',
      postImageUrl: 'https://static.wikia.nocookie.net/0fac0986-9a07-43fb-8847-ab81c2e84cd7/scale-to-width/755',
      caption: 'No prison can hold us when we’re united 🔓',
      timestamp: '1hr ago',
      postType: PostType.image,
    ),

  ];

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Unique Floating App Bar
          SliverAppBar(
            floating: true,
            expandedHeight: 70,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            leading: const Icon(Icons.grid_view_rounded, color: Color(0xFF00A2FF)),
            title: Text(widget.title, style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2)),
            actions: [
              IconButton(
                icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
                onPressed: () => MyApp.of(context).changeTheme(isDarkMode ? ThemeMode.light : ThemeMode.dark),
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: CircleAvatar(backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=me')),
              )
            ],
          ),

          // UNIQUE: Horizontal Friends Story Row
          SliverToBoxAdapter(
            child: SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFF00A2FF), width: 2),
                          ),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(posts[index].userImageUrl),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(posts[index].username, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),

          // Main Feed
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) => PostWidget(post: posts[index]),
              childCount: posts.length,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF00A2FF),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("POST", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        onPressed: () {},
      ),
    );
  }
}