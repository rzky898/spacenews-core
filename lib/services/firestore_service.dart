import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/article.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String? get _uid => FirebaseAuth.instance.currentUser?.uid;

  CollectionReference get _favorites => _firestore.collection('favorites');

  /// Setiap dokumen favorite di-id-kan sebagai "{uid}_{articleId}" supaya
  /// satu artikel hanya bisa difavoritkan sekali per user.
  String _favDocId(int articleId) => '${_uid}_$articleId';

  Future<bool> isFavorite(int articleId) async {
    if (_uid == null) return false;
    final doc = await _favorites.doc(_favDocId(articleId)).get();
    return doc.exists;
  }

  /// Menyimpan ID & judul artikel (sesuai ketentuan soal), ditambah
  /// beberapa field lain agar Detail Page bisa ditampilkan ulang dari
  /// halaman Favorite tanpa perlu fetch API lagi.
  Future<void> addFavorite(Article article) async {
    if (_uid == null) return;
    await _favorites.doc(_favDocId(article.id)).set({
      'userId': _uid,
      'articleId': article.id,
      'title': article.title,
      'imageUrl': article.imageUrl,
      'newsSite': article.newsSite,
      'summary': article.summary,
      'url': article.url,
      'publishedAt': article.publishedAt,
      'savedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeFavorite(int articleId) async {
    if (_uid == null) return;
    await _favorites.doc(_favDocId(articleId)).delete();
  }

  /// Stream real-time daftar favorite milik user yang sedang login.
  Stream<List<Map<String, dynamic>>> favoritesStream() {
    if (_uid == null) return const Stream.empty();
    return _favorites.where('userId', isEqualTo: _uid).snapshots().map((snap) {
      final docs =
          snap.docs.map((d) => d.data() as Map<String, dynamic>).toList();
      // Diurutkan di sisi client agar tidak perlu composite index Firestore.
      docs.sort((a, b) {
        final aTime = a['savedAt'];
        final bTime = b['savedAt'];
        if (aTime is! Timestamp || bTime is! Timestamp) return 0;
        return bTime.compareTo(aTime);
      });
      return docs;
    });
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> userProfileStream() {
    return _firestore.collection('users').doc(_uid).snapshots();
  }
}
