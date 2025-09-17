import 'package:flutter/material.dart';
import 'package:submission_1/model/anime_details.dart';

class DetailPage extends StatelessWidget {
  final AnimeDetails anime;

  const DetailPage({Key? key, required this.anime}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Synopsis', style: TextStyle(fontFamily: 'Staatliches')),
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: <Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Image.asset(anime.imageAsset),
                Container(
                  margin: const EdgeInsets.only(top: 16.0),
                  child: Text(
                    anime.title,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontFamily: 'Staatliches', fontSize: 30),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      Text(anime.genre, style: TextStyle(fontFamily: 'Oxygen')),
                      Text(
                        anime.release,
                        style: TextStyle(fontFamily: 'Oxygen'),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    anime.synopsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16.0, fontFamily: 'Oxygen'),
                  ),
                ),
              ],
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [const CompleteButton()],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CompleteButton extends StatefulWidget {
  const CompleteButton({Key? key}) : super(key: key);

  @override
  State<CompleteButton> createState() => _CompleteButtonState();
}

class _CompleteButtonState extends State<CompleteButton> {
  bool isComplete = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        setState(() {
          isComplete = !isComplete;
        });
      },
      icon: Icon(isComplete ? Icons.check_box : Icons.check_box_outlined),
      color: Colors.green,
      iconSize: 40,
    );
  }
}
