import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/song.dart';

class SongService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Song>> getSongs() {
    return _firestore.collection('songs').snapshots().map(
          (snapshot) {
        print('DOC COUNT: ${snapshot.docs.length}');

        return snapshot.docs.map((doc) {
          return Song.fromMap(doc.data());
        }).toList();
      },
    );
  }
}
