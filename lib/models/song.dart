class Song {
  final String songName;
  final String artistName;
  final String albumArtImagePath;
  final String audioPath;

  Song({
    required this.songName,
    required this.artistName,
    required this.albumArtImagePath,
    required this.audioPath,
  });

  factory Song.fromMap(Map<String, dynamic> data) {
    return Song(
      songName: data['songName'] ?? '',
      artistName: data['artistName'] ?? '',
      albumArtImagePath: data['albumArtImagePath'] ?? '',
      audioPath: data['audioPath'] ?? '',
    );
  }
}
