import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:kenya_radio_app/screens/player_screen.dart';
import '../models/radio.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final AudioPlayer _audioPlayer = AudioPlayer();
  MyRadio? activeRadio;
  bool isLoading = false;
  final TextEditingController _searchController = TextEditingController();
  late TabController _tabController;
  List<MyRadio> _filteredRadios = [];

  final List<MyRadio> radios = [
    MyRadio(
      name: "Radio Citizen",
      tagline: "Swahili · News & Entertainment",
      url: "https://radiocitizen-atunwadigital.streamguys1.com/radiocitizen",
      image: "https://upload.wikimedia.org/wikipedia/en/5/56/Radio_Citizen_Kenya_logo.png",
      color: "#00897B",
      category: "Local",
    ),
    MyRadio(
      name: "Capital FM 98.4",
      tagline: "Nairobi · Hit Music",
      url: "https://atunwadigital.streamguys1.com/capitalfm",
      image: "https://upload.wikimedia.org/wikipedia/en/0/08/Capital_FM_Kenya.png",
      color: "#E53935",
      category: "Local",
    ),
    MyRadio(
      name: "Kiss 100 FM",
      tagline: "Urban · Top 40",
      url: "https://atunwadigital.streamguys1.com/kiss100fm",
      image: "https://upload.wikimedia.org/wikipedia/en/6/6e/Kiss_FM_Kenya_logo.png",
      color: "#8E24AA",
      category: "Local",
    ),
    MyRadio(
      name: "NRG Radio",
      tagline: "Urban Contemporary · 97.1 FM",
      url: "https://uksouth.streaming.broadcast.radio/nrg",
      image: "https://upload.wikimedia.org/wikipedia/en/3/3b/NRG_Radio_Kenya_logo.png",
      color: "#E91E63",
      category: "Local",
    ),
    MyRadio(
      name: "Homeboyz Radio",
      tagline: "Urban Hits · 91.5 FM",
      url: "https://radio-streams-fort.dstv.com/api/manifest/hbr/hbr.m3u8",
      image: "https://upload.wikimedia.org/wikipedia/en/0/0f/Homeboyz_Radio_logo.png",
      color: "#FB8C00",
      category: "Local",
    ),
    MyRadio(
      name: "Classic 105",
      tagline: "Good Times & Great Hits",
      url: "https://atunwadigital.streamguys1.com/classic105",
      image: "https://upload.wikimedia.org/wikipedia/en/9/9b/Classic_105_logo.png",
      color: "#F4511E",
      category: "Local",
    ),
    MyRadio(
      name: "Radio Jambo",
      tagline: "Swahili · 97.5 FM",
      url: "https://atunwadigital.streamguys1.com/radiojambo",
      image: "https://upload.wikimedia.org/wikipedia/en/7/74/Radio_Jambo_logo.png",
      color: "#1E88E5",
      category: "Local",
    ),
    MyRadio(
      name: "Nation FM",
      tagline: "Talk & Variety · 96.3 FM",
      url: "https://stream.zeno.fm/v61a4z6pb2zuv",
      image: "https://upload.wikimedia.org/wikipedia/en/4/4b/Nation_FM_Kenya_logo.png",
      color: "#43A047",
      category: "Local",
    ),
    MyRadio(
      name: "Family radio",
      tagline: "Welcome to Family Radio, where we keep Jesus on the Airwaves!",
      url: "https://uksoutha.streaming.broadcast.radio/familyradio",
      image: "https://www.familyradio.com/wp-content/uploads/2023/10/Family-Radio-Logo-Stack-Color-300x225.png",
      color: "#dce8dd",
      category: "International",
    ),
    MyRadio(
      name: "HOT96",
      tagline: "All time hits",
      url: "https://hot96-atunwadigital.streamguys1.com/hot96",
      image: "https://rms.co.ke/wp-content/uploads/2022/11/hot96-logo.png",
      color: "#ed6161",
      category: "Local",
    ),
    MyRadio(
      name: "Ghetto Radio",
      tagline: "Fyah Mum! Fyah Dad!",
      url: "https://stream.zeno.fm/eghcv7h647zuv.aac",
      image: "https://zeno.fm/assets/cover/ghetto-radio-89-5-1563273413.png",
      color: "#ecf01f",
      category: "Local",
    ),
    MyRadio(
      name: "Musyi FM",
      tagline: "Ithe Wa Mwene",
      url: "https://musyifm-atunwadigital.streamguys1.com/musyifm",
      image: "https://rms.co.ke/wp-content/uploads/2022/11/musyi-logo.png",
      color: "#ed9818",
      category: "Local",
    ),
    MyRadio(
      name: "Kameme Fm",
      tagline: "kayo ka muingi",
      url: "https://kamemefm-atunwadigital.streamguys1.com/kamemefm",
      image: "https://rms.co.ke/wp-content/uploads/2022/11/kameme-logo.png",
      color: "#ed348e",
      category: "Local",
    ),
    MyRadio(
      name: "KBC English Service",
      tagline: "Your National Radio Station & The Voice of the Nation",
      url: "https://stream.zeno.fm/c0myzdb71s8uv",
      image: "https://cdn-profiles.tunein.com/s10269/images/logog.png",
      color: "#faf7f9",
      category: "Local",
    ),

     MyRadio(
      name: "Kiss UK",
      tagline: "The Beat of the UK",
      url: "https://live-bauerkiss.sharp-stream.com/kissnational.aac?direct=true&aw_0_1st.skey=1602676850&aw_0_awz.listenerid=~LSID~&aw_0_1st.platform=~PLATFORM~&aw_0_1st.playerid=~PLAYER_ID~&aw_0_awz.appVers=~APPVERSION~&aw_0_1st.bauer_preroll=~REQUEST_PREROLL~&aw_0_1st.in_car=~IN_CAR~&lat=~LAT~&lon=~LONG~&aw_0_req.userConsentV2=~TCSTRING~&=&&___cb=677503593247772",
      image: "https://upload.wikimedia.org/wikipedia/en/3/3b/NRG_Radio_Kenya_logo.png",
      color: "#FE228E",
      category: "International",
    ),

    MyRadio(
      name: "Capital UK",
      tagline: "The UK's No.1 Hit Music Station",
      url: "https://media-ssl.musicradio.com/Capital",
      image: "https://static.mytuner.mobi/media/radios-80px/769/capital-united-kingdom.ba65ef9c.png",
      color: "#FE228E",
      category: "International",
    ),

    MyRadio(
      name: "BBC WORLD SERVICE",
      tagline: "The UK's No.1 Hit Music Station",
      url: "https://stream.live.vc.bbcmedia.co.uk/bbc_world_service?e=1698406105&h=9ec945915576febf2fce972aba32c7fe&s=1698391705",
      image: "https://upload.wikimedia.org/wikipedia/en/3/3b/NRG_Radio_Kenya_logo.png",
      color: "#FE228E",
      category: "International",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_filterRadios);
    _searchController.addListener(_filterRadios);
    _filterRadios(); // Initial filter

    _audioPlayer.playerStateStream.listen((playerState) {
      final isPlaying = playerState.playing;
      final processingState = playerState.processingState;
      if (mounted) {
        if (isPlaying) {
          if (isLoading) {
            setState(() {
              isLoading = false;
            });
          }
        } else if (processingState == ProcessingState.loading ||
            processingState == ProcessingState.buffering) {
          if (!isLoading) {
            setState(() {
              isLoading = true;
            });
          }
        } else {
          if (activeRadio != null) {
            _stopStation();
          }
        }
      }
    });
  }

  void _filterRadios() {
    final query = _searchController.text.toLowerCase();
    final tabIndex = _tabController.index;

    setState(() {
      _filteredRadios = radios.where((radio) {
        final categoryMatch = (tabIndex == 0) || // All
            (tabIndex == 1 && radio.category == 'Local') ||
            (tabIndex == 2 && radio.category == 'International');
        final searchMatch = radio.name.toLowerCase().contains(query);
        return categoryMatch && searchMatch;
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  Color _hexToColor(String hex) {
    try {
      final cleaned = hex.replaceAll('#', '');
      return Color(int.parse('FF$cleaned', radix: 16));
    } catch (_) {
      return Colors.grey;
    }
  }

  Future<void> _handleRadioTap(MyRadio radio) async {
    if (activeRadio?.url == radio.url) {
      Navigator.of(context).push(MaterialPageRoute(
        builder: (context) =>
            PlayerScreen(radio: radio, radios: radios, audioPlayer: _audioPlayer),
      ));
    } else {
      await _loadStation(radio);
      Navigator.of(context).push(MaterialPageRoute(
        builder: (context) =>
            PlayerScreen(radio: radio, radios: radios, audioPlayer: _audioPlayer),
      ));
    }
  }

  Future<void> _loadStation(MyRadio radio) async {
    setState(() {
      activeRadio = radio;
      isLoading = true;
    });
    try {
      await _audioPlayer.setUrl(radio.url);
      _audioPlayer.play();
    } catch (e) {
      debugPrint('Error loading audio source: $e');
      _stopStation();
    }
  }

  void _stopStation() {
    _audioPlayer.stop();
    setState(() {
      activeRadio = null;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          "Apollo Radio",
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
                        const Icon(
                          Icons.graphic_eq,
                          size: 14,
                          color: Colors.greenAccent,
                        ),
                      const SizedBox(width: 6),
                      Text(
                        isLoading
                            ? "Connecting to ${activeRadio!.name}..."
                            : "Now playing: ${activeRadio!.name}",
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: _stopStation,
                        child: const Icon(
                          Icons.stop_circle_outlined,
                          size: 18,
                          color: Colors.white38,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : null,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Search for a radio station...",
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon: const Icon(Icons.search, color: Colors.white54),
                filled: true,
                fillColor: Colors.grey[850],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          // Tabs
          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'All'),
              Tab(text: 'Local'),
              Tab(text: 'International'),
            ],
          ),
          // 📻 Station list
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // All Stations
                _buildRadioList(_filteredRadios),
                // Local Stations
                _buildRadioList(_filteredRadios),
                // International Stations
                _buildRadioList(_filteredRadios),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRadioList(List<MyRadio> radios) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      itemCount: radios.length,
      itemBuilder: (context, index) {
        final radio = radios[index];
        final isActive = activeRadio == radio;
        final isThisLoading = isActive && isLoading;
        final accentColor = _hexToColor(radio.color);

        return GestureDetector(
          onTap: () => _handleRadioTap(radio),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 160,
            margin: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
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
                      ),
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
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 16,
                    bottom: 16,
                    child: CircleAvatar(
                      radius: 26,
                      backgroundColor: isActive
                          ? accentColor
                          : Colors.white,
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
                              isActive ? Icons.stop : Icons.play_arrow,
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
    );
  }
}
