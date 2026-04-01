import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../models/radio.dart';

class PlayerScreen extends StatefulWidget {
  final MyRadio radio;
  final List<MyRadio> radios;
  final AudioPlayer audioPlayer;

  const PlayerScreen({
    super.key,
    required this.radio,
    required this.radios,
    required this.audioPlayer,
  });

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late MyRadio _currentRadio;
  bool _isLoading = false;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _currentRadio = widget.radio;

    // Listen to player state changes to update the UI
    widget.audioPlayer.playerStateStream.listen((playerState) {
      if (!mounted) return;
      final isPlaying = playerState.playing;
      final processingState = playerState.processingState;

      setState(() {
        _isPlaying = isPlaying;
        if (isPlaying) {
          _isLoading = false;
        } else if (processingState == ProcessingState.loading ||
            processingState == ProcessingState.buffering) {
          _isLoading = true;
        } else {
          _isLoading = false;
        }
      });
    });
  }

  Future<void> _playStation(MyRadio radio) async {
    setState(() {
      _currentRadio = radio;
      _isLoading = true;
    });
    try {
      await widget.audioPlayer.setUrl(radio.url);
      widget.audioPlayer.play();
    } catch (e) {
      debugPrint('Error loading audio source: $e');
      // Handle error in UI if needed
    }
  }

  void _playNext() {
    final currentIndex = widget.radios.indexWhere((r) => r.url == _currentRadio.url);
    final nextIndex = (currentIndex + 1) % widget.radios.length;
    _playStation(widget.radios[nextIndex]);
  }

  void _playPrevious() {
    final currentIndex = widget.radios.indexWhere((r) => r.url == _currentRadio.url);
    final prevIndex = (currentIndex - 1 + widget.radios.length) % widget.radios.length;
    _playStation(widget.radios[prevIndex]);
  }

  Color _hexToColor(String hex) {
    try {
      final cleaned = hex.replaceAll('#', '');
      return Color(int.parse('FF$cleaned', radix: 16));
    } catch (_) {
      return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final accentColor = _hexToColor(_currentRadio.color);
    final double imageSize = MediaQuery.of(context).size.width * 0.20;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_down_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(_currentRadio.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  _currentRadio.image,
                  width: imageSize,
                  height: imageSize,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: imageSize,
                    height: imageSize,
                    color: accentColor.withOpacity(0.3),
                    child: Center(
                      child: Text(
                        _currentRadio.name[0],
                        style: TextStyle(
                          color: accentColor,
                          fontSize: 50,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Text(
                _currentRadio.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                _currentRadio.tagline,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 60),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.skip_previous_rounded, size: 40, color: Colors.white70),
                    onPressed: _playPrevious,
                  ),
                  const SizedBox(width: 32),
                  SizedBox(
                    width: 80,
                    height: 80,
                    child: Center(
                      child: _isLoading
                          ? CircularProgressIndicator(color: accentColor)
                          : IconButton(
                              icon: Icon(
                                _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                                size: 60,
                                color: accentColor,
                              ),
                              onPressed: () {
                                if (_isPlaying) {
                                  widget.audioPlayer.pause();
                                } else {
                                  widget.audioPlayer.play();
                                }
                              },
                            ),
                    ),
                  ),
                  const SizedBox(width: 32),
                  IconButton(
                    icon: const Icon(Icons.skip_next_rounded, size: 40, color: Colors.white70),
                    onPressed: _playNext,
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
