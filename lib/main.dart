import 'package:flutter/material.dart';

void main() {
  runApp(const DevFestLineup());
}

class DevFestLineup extends StatelessWidget {
  const DevFestLineup({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Devfest LineUp',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<HomePage> {
  final List<Talk> _talskFavorites = [];

  final List<Talk> talks = [
    Talk(
      'Título 1',
      'Palestrante 1',
      '10:00',
      'Palestra',
      TalkCategory.android,
    ),
    Talk('Título 2', 'Palestrante 2', '11:00', 'Palestra', TalkCategory.ios),
    Talk(
      'Título 3',
      'Palestrante 3',
      '12:00',
      'Palestra',
      TalkCategory.flutter,
    ),
    Talk('Título 4', 'Palestrante 4', '13:00', 'Palestra', TalkCategory.ios),
    Talk(
      'Título 5',
      'Palestrante 5',
      '14:00',
      'Palestra',
      TalkCategory.flutter,
    ),
    Talk(
      'Título 6',
      'Palestrante 6',
      '15:00',
      'Palestra',
      TalkCategory.android,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("DevFest Lineup")),
      body: ListView.builder(
        itemCount: talks.length,
        itemBuilder: (context, index) {
          final talk = talks[index];
          final isFavorite = _talskFavorites.contains(talk);
          return ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TalkPage(talk: talk)),
              );
            },
            title: Text(talk.title),
            subtitle: Text('${talk.speaker} - ${talk.time}'),
            leading: CircleAvatar(
              backgroundColor: Colors.indigo.shade100,
              child: Icon(
                _getCategoryIcon(talk.category),
                color: Colors.indigo,
              ),
            ),
            trailing: IconButton(
              onPressed: () {
                setState(() {
                  if (isFavorite) {
                    _talskFavorites.remove(talk);
                  } else {
                    _talskFavorites.add(talk);
                  }
                });
              },
              icon: isFavorite
                  ? const Icon(Icons.favorite, color: Colors.red)
                  : const Icon(Icons.favorite),
            ),
          );
        },
      ),
    );
  }
}

IconData _getCategoryIcon(TalkCategory category) {
  switch (category) {
    case TalkCategory.android:
      return Icons.android;
    case TalkCategory.ios:
      return Icons.apple;
    case TalkCategory.flutter:
      return Icons.flutter_dash;
  }
}

enum TalkCategory { android, ios, flutter }

class Talk {
  final String title;
  final String speaker;
  final String time;
  final String description;
  final TalkCategory category;

  Talk(this.title, this.speaker, this.time, this.description, this.category);
}

class TalkPage extends StatelessWidget {
  final Talk talk;
  const TalkPage({super.key, required this.talk});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detalhe da Talk')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              talk.title,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
