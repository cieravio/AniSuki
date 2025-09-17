import 'package:flutter/material.dart';
import 'package:submission_1/list_page.dart';

class MainPage extends StatelessWidget {
  final List<String> genreList = const [
    'Shounen',
    'Shoujo',
    'Comedy',
    'Mystery',
  ];

  const MainPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AniSuki',
          style: TextStyle(fontFamily: 'Oxygen', fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.separated(
        itemCount: genreList.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ListPage(genre: genreList[index]),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(20),
                child: Container(
                  height: 250,
                  decoration: BoxDecoration(color: Colors.blueGrey),
                  child: Center(
                    child: Text(
                      genreList[index],
                      style: TextStyle(fontFamily: 'Staatliches', fontSize: 30),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
        separatorBuilder: (context, index) {
          return const Divider();
        },
      ),
    );
  }
}
