
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(MaterialApp(
      home: QuranIndex(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFFFF8ED),
      ),
    ));

class QuranIndex extends StatefulWidget {
  @override
  _QuranIndexState createState() => _QuranIndexState();
}

class _QuranIndexState extends State<QuranIndex> {
  List _surahs = [];

  Future<void> loadData() async {
    final String response =
        await rootBundle.loadString('qurandata/quran.json');
    final data = await json.decode(response);
    setState(() {
      _surahs = data;
    });
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "القرآن الكريم",
          style: TextStyle(
            fontSize: 29,
            fontFamily: 'Uthmanic',
          ),
        ),
        centerTitle: true,
        backgroundColor:
            const Color.fromARGB(255, 239, 242, 168),
      ),
      body: _surahs.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _surahs.length,
              itemBuilder: (context, index) {
                return Card(
                  color: const Color.fromARGB(255, 238, 239, 235)
                      .withOpacity(0.5),
                  margin: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.green[100],
                      child: Text(
                        "${_surahs[index]['id']}",
                        style: const TextStyle(
                            color: Colors.green),
                      ),
                    ),
                    title: Text(
                      _surahs[index]['name'],
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Uthmanic',
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              SurahPage(
                                  surah:
                                      _surahs[index]),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}

class SurahPage extends StatelessWidget {
  final Map surah;
  SurahPage({required this.surah});

  @override
  Widget build(BuildContext context) {
    List verses = surah['verses'];

    return Scaffold(
      backgroundColor:
          const Color.fromARGB(255, 244, 231, 209),
      appBar: AppBar(
        title: Text(
          surah['name'],
          style: const TextStyle(
            fontFamily: 'Uthmanic',
          ),
        ),
        centerTitle: true,
        backgroundColor:
            const Color.fromARGB(255, 239, 237, 156),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: verses.length,
          itemBuilder: (context, index) {
            return Column(
              children: [
                ListTile(
                  title: Text(
                    verses[index]['text'],
                    textDirection:
                        TextDirection.rtl,
                    textAlign:
                        TextAlign.right,
                    style: const TextStyle(
                      fontSize: 23,
                      height: 1.8,
                      color: Colors.black87,
                      fontFamily:
                          'Uthmanic',
                    ),
                  ),
                  subtitle: Text(
                    "(${index + 1})",
                    textAlign:
                        TextAlign.left,
                    style: TextStyle(
                        color:
                            Colors.green[900]),
                  ),
                ),
                const Divider(
                    color: Colors.black12),
              ],
            );
          },
        ),
      ),
    );
  }
}
