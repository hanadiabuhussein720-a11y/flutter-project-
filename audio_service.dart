import 'package:audioplayers/audioplayers.dart';

class AudioService {
  static final AudioPlayer _player = AudioPlayer();
  static Future<void> playCorrect() async {
    await _player.play(AssetSource('sounds/sou1.mp3'));
  }
}
