import 'package:flutter/material.dart';
import 'package:submission_1/detail_page.dart';
import 'package:submission_1/model/anime_details.dart';

class ListPage extends StatelessWidget {
  // final informationTextStyle = const TextStyle(fontFamily: 'Staatliches');
  final String genre;

  const ListPage({Key? key, required this.genre}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final animeList = animeDetailList
        .where((anime) => anime.genre == genre)
        .toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(genre, style: TextStyle(fontFamily: 'Staatliches')),
      ),
      body: ListView.builder(
        itemCount: animeList.length,
        itemBuilder: (context, index) {
          final AnimeDetails anime = animeList[index];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return DetailPage(anime: anime);
                  },
                ),
              );
            },
            child: Card(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(flex: 1, child: Image.asset(anime.imageAsset)),
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            anime.title,
                            style: const TextStyle(
                              fontFamily: 'Oxygen',
                              fontWeight: FontWeight.bold,
                              fontSize: 20.0,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(anime.release),
                          const SizedBox(height: 10),
                          Text(
                            anime.synopsis,
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        // itemCount: animeDetailList.length,
      ),
    );
  }
}
