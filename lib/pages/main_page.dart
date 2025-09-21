import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'wp_page.dart';
import 'contacts.dart';

class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final List<String> _pageTitles = [
    "Utama",
    "Pengumuman",
    "Aktiviti",
    "Hubungi Kami",
  ];

  final List<String> _pageEndpoints = [
    "https://1stpumases.is-great.net/wp-json/wp/v2/posts?tags=25&_embed",
    "https://1stpumases.is-great.net/wp-json/wp/v2/posts?tags=24&_embed",
    "https://1stpumases.is-great.net/wp-json/wp/v2/posts?tags=26&_embed",
    "https://1stpumases.is-great.net/wp-json/wp/v2/posts?tags=4&_embed",
  ];

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      WPPage(title: _pageTitles[0], apiEndpoint: _pageEndpoints[0]),
      WPPage(title: _pageTitles[1], apiEndpoint: _pageEndpoints[1]),
      WPPage(
        title: _pageTitles[2],
        apiEndpoint: _pageEndpoints[2],
        showFullText: true, // Aktiviti full text
      ),
      HubungiKamiPage(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        title: Text(
          'Dakwat Mobile',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 1.2,
            color: Colors.white,
          ),
        ),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Utama"),
          BottomNavigationBarItem(icon: Icon(Icons.announcement), label: "Pengumuman"),
          BottomNavigationBarItem(icon: Icon(Icons.event), label: "Aktiviti"),
          BottomNavigationBarItem(icon: Icon(Icons.contact_mail), label: "Hubungi Kami"),
        ],
      ),
    );
  }
}
