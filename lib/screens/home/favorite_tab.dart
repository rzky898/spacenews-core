import 'package:flutter/material.dart';
import '../../models/article.dart';
import '../../services/firestore_service.dart';
import '../../widgets/news_card.dart';
import '../detail_screen.dart';

class FavoriteTab extends StatelessWidget {
  const FavoriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    final firestoreService = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text('Favorite')),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: firestoreService.favoritesStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final favorites = snapshot.data ?? [];
          if (favorites.isEmpty) {
            return const Center(child: Text('Belum ada berita favorite.'));
          }

          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final data = favorites[index];
              final article = Article(
                id: data['articleId'] ?? 0,
                title: data['title'] ?? '',
                url: data['url'] ?? '',
                imageUrl: data['imageUrl'] ?? '',
                newsSite: data['newsSite'] ?? '',
                summary: data['summary'] ?? '',
                publishedAt: data['publishedAt'] ?? '',
              );
              return NewsCard(
                article: article,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (_) => DetailScreen(article: article)),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
