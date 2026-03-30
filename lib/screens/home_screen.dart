import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../models/radio.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  MyRadio? activeRadio;
  WebViewController? _webController;
  bool isLoading = false;

  final List<MyRadio> radios = [
    MyRadio(
      name: "Radio Citizen",
      tagline: "Swahili · News & Entertainment",
      url: "https://citizentv.co.ke/radio/",
      image: "https://upload.wikimedia.org/wikipedia/en/5/56/Radio_Citizen_Kenya_logo.png",
      color: "#00897B",
    ),
    MyRadio(
      name: "Capital FM 98.4",
      tagline: "Nairobi · Hit Music",
      url: "https://www.capitalfm.co.ke/listenlive/",
      image: "https://upload.wikimedia.org/wikipedia/en/0/08/Capital_FM_Kenya.png",
      color: "#E53935",
    ),
    MyRadio(
      name: "Kiss 100 FM",
      tagline: "Urban · Top 40",
      url: "https://kiss100.co.ke/",
      image: "https://upload.wikimedia.org/wikipedia/en/6/6e/Kiss_FM_Kenya_logo.png",
      color: "#8E24AA",
    ),
    MyRadio(
      name: "NRG Radio",
      tagline: "Urban Contemporary · 97.1 FM",
      url: "https://nrg.radio/",
      image: "https://upload.wikimedia.org/wikipedia/en/3/3b/NRG_Radio_Kenya_logo.png",
      color: "#E91E63",
    ),
    MyRadio(
      name: "Homeboyz Radio",
      tagline: "Urban Hits · 91.5 FM",
      url: "https://www.hbr.co.ke/",
      image: "https://upload.wikimedia.org/wikipedia/en/0/0f/Homeboyz_Radio_logo.png",
      color: "#FB8C00",
    ),
    MyRadio(
      name: "Classic 105",
      tagline: "Good Times & Great Hits",
      url: "https://classic105.com/",
      image: "https://upload.wikimedia.org/wikipedia/en/9/9b/Classic_105_logo.png",
      color: "#F4511E",
    ),
    MyRadio(
      name: "Radio Jambo",
      tagline: "Swahili · 97.5 FM",
      url: "https://radiojambo.co.ke/",
      image: "https://upload.wikimedia.org/wikipedia/en/7/74/Radio_Jambo_logo.png",
      color: "#1E88E5",
    ),
    MyRadio(
      name: "Nation FM",
      tagline: "Talk & Variety · 96.3 FM",
      url: "https://nation.africa/kenya/radio",
      image: "https://upload.wikimedia.org/wikipedia/en/4/4b/Nation_FM_Kenya_logo.png",
      color: "#43A047",
    ),
  ];

  Color _hexToColor(String hex) {
    try {
      final cleaned = hex.replaceAll('#', '');
      return Color(int.parse('FF$cleaned', radix: 16));
    } catch (_) {
      return Colors.grey;
    }
  }

  void _loadStation(MyRadio radio) {
    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => setState(() => isLoading = true),
          onPageFinished: (_) => setState(() => isLoading = false),
          onWebResourceError: (error) {
            setState(() => isLoading = false);
            debugPrint('WebView error: ${error.description}');
          },
        ),
      )
      ..loadRequest(Uri.parse(radio.url));

    setState(() {
      activeRadio = radio;
      _webController = controller;
      isLoading = true;
    });
  }

  void _stopStation() {
    _webController?.loadRequest(Uri.parse('about:blank'));
    setState(() {
      activeRadio = null;
      _webController = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          "Kenya Radio 🎧",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        bottom: activeRadio != null
            ? PreferredSize(
                preferredSize: const Size.fromHeight(28),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (isLoading)
                        const SizedBox(
                          width: 12,
                          height: 12,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white54,
                          ),
                        )
                      else
                        const Icon(Icons.graphic_eq,
                            size: 14, color: Colors.greenAccent),
                      const SizedBox(width: 6),
                      Text(
                        isLoading
                            ? "Connecting to ${activeRadio!.name}..."
                            : "Now playing: ${activeRadio!.name}",
                        style: const TextStyle(
                            color: Colors.white54, fontSize: 12),
                      ),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: _stopStation,
                        child: const Icon(Icons.stop_circle_outlined,
                            size: 18, color: Colors.white38),
                      ),
                    ],
                  ),
                ),
              )
            : null,
      ),
      body: Column(
        children: [
          // 🌐 Hidden WebView — only exists when a station is active
          if (_webController != null)
            SizedBox(
              height: 0,
              child: WebViewWidget(controller: _webController!),
            ),

          // 📻 Station list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 24),
              itemCount: radios.length,
              itemBuilder: (context, index) {
                final radio = radios[index];
                final isActive = activeRadio == radio;
                final isThisLoading = isActive && isLoading;
                final accentColor = _hexToColor(radio.color);

                return GestureDetector(
                  onTap: () =>
                      isActive ? _stopStation() : _loadStation(radio),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 160,
                    margin: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: isActive
                          ? Border.all(color: accentColor, width: 2.5)
                          : null,
                      boxShadow: isActive
                          ? [
                              BoxShadow(
                                color: accentColor.withOpacity(0.4),
                                blurRadius: 16,
                                spreadRadius: 2,
                              )
                            ]
                          : [],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            radio.image,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: accentColor.withOpacity(0.3),
                              child: Center(
                                child: Text(
                                  radio.name[0],
                                  style: TextStyle(
                                    color: accentColor,
                                    fontSize: 64,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.centerRight,
                                end: Alignment.centerLeft,
                                colors: [
                                  Colors.black.withOpacity(0.2),
                                  Colors.black.withOpacity(0.75),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            left: 16,
                            bottom: 16,
                            right: 80,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  radio.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  radio.tagline,
                                  style: const TextStyle(
                                      color: Colors.white70, fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            right: 16,
                            bottom: 16,
                            child: CircleAvatar(
                              radius: 26,
                              backgroundColor:
                                  isActive ? accentColor : Colors.white,
                              child: isThisLoading
                                  ? SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        color: isActive
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                    )
                                  : Icon(
                                      isActive
                                          ? Icons.stop
                                          : Icons.play_arrow,
                                      color: isActive
                                          ? Colors.white
                                          : Colors.black,
                                      size: 30,
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}