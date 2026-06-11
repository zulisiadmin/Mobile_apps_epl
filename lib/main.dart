import 'package:flutter/material.dart';

void main() {
  runApp(const EplTeamApp());
}

class EplTeamApp extends StatelessWidget {
  const EplTeamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EPL Teams',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF37003C)),
        useMaterial3: true,
      ),
      home: const TeamListPage(),
    );
  }
}

class FootballTeam {
  const FootballTeam({
    required this.name,
    required this.city,
    required this.nickname,
    required this.stadium,
    required this.description,
    required this.logoPath,
    required this.trophies,
  });

  final String name;
  final String city;
  final String nickname;
  final String stadium;
  final String description;
  final String logoPath;
  final List<String> trophies;
}

const List<FootballTeam> eplTeams = [
  FootballTeam(
    name: 'Arsenal',
    city: 'London',
    nickname: 'The Gunners',
    stadium: 'Emirates Stadium',
    description:
        'Arsenal dikenal dengan gaya bermain menyerang, akademi yang kuat, dan sejarah panjang di sepak bola Inggris.',
    logoPath: 'assets/logos/Arsenal.png',
    trophies: [
      'Premier League / Liga Inggris',
      'FA Cup',
      'EFL Cup',
      'FA Community Shield',
      'UEFA Cup Winners Cup',
    ],
  ),
  FootballTeam(
    name: 'Chelsea',
    city: 'London',
    nickname: 'The Blues',
    stadium: 'Stamford Bridge',
    description:
        'Chelsea adalah klub London yang sering bersaing di papan atas liga dan memiliki prestasi kuat di kompetisi Eropa.',
    logoPath: 'assets/logos/Chelsea_FC.png',
    trophies: [
      'Premier League / Liga Inggris',
      'FA Cup',
      'EFL Cup',
      'FA Community Shield',
      'UEFA Champions League',
      'UEFA Europa League',
      'FIFA Club World Cup',
    ],
  ),
  FootballTeam(
    name: 'Liverpool',
    city: 'Liverpool',
    nickname: 'The Reds',
    stadium: 'Anfield',
    description:
        'Liverpool memiliki basis pendukung besar, atmosfer Anfield yang terkenal, dan tradisi kuat di kompetisi domestik serta Eropa.',
    logoPath: 'assets/logos/Liverpool_FC.png',
    trophies: [
      'Premier League / Liga Inggris',
      'FA Cup',
      'EFL Cup',
      'FA Community Shield',
      'UEFA Champions League',
      'UEFA Europa League',
      'FIFA Club World Cup',
    ],
  ),
  FootballTeam(
    name: 'Manchester City',
    city: 'Manchester',
    nickname: 'The Citizens',
    stadium: 'Etihad Stadium',
    description:
        'Manchester City dikenal dengan permainan penguasaan bola, skuad kompetitif, dan dominasi kuat dalam beberapa musim terakhir.',
    logoPath: 'assets/logos/Manchester City.png',
    trophies: [
      'Premier League / Liga Inggris',
      'FA Cup',
      'EFL Cup',
      'FA Community Shield',
      'UEFA Champions League',
      'UEFA Super Cup',
      'FIFA Club World Cup',
    ],
  ),
  FootballTeam(
    name: 'Manchester United',
    city: 'Manchester',
    nickname: 'The Red Devils',
    stadium: 'Old Trafford',
    description:
        'Manchester United adalah salah satu klub paling populer di dunia dengan sejarah panjang dan banyak gelar besar.',
    logoPath: 'assets/logos/Manchester United.png',
    trophies: [
      'Premier League / Liga Inggris',
      'FA Cup',
      'EFL Cup',
      'FA Community Shield',
      'UEFA Champions League',
      'UEFA Europa League',
      'FIFA Club World Cup',
    ],
  ),
];

class TeamListPage extends StatelessWidget {
  const TeamListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Tim EPL')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: eplTeams.length,
        itemBuilder: (context, index) {
          final team = eplTeams[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: TeamLogo(team: team, size: 48),
              title: Text(team.name),
              subtitle: Text('${team.city} - ${team.nickname}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TeamDetailPage(team: team),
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

class TeamDetailPage extends StatelessWidget {
  const TeamDetailPage({super.key, required this.team});

  final FootballTeam team;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(team.name)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TrophyPage(team: team),
                  ),
                );
              },
              child: TeamLogo(team: team, size: 140),
            ),
            const SizedBox(height: 24),
            Text(
              team.name,
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              team.nickname,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            InfoRow(icon: Icons.location_city, label: 'Kota', value: team.city),
            InfoRow(icon: Icons.stadium, label: 'Stadion', value: team.stadium),
            const SizedBox(height: 20),
            Text(
              team.description,
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            FilledButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TrophyPage(team: team),
                  ),
                );
              },
              icon: const Icon(Icons.emoji_events),
              label: const Text('Lihat Trofi Klub'),
            ),
          ],
        ),
      ),
    );
  }
}

class TrophyPage extends StatelessWidget {
  const TrophyPage({super.key, required this.team});

  final FootballTeam team;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trofi Klub')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TeamLogo(team: team, size: 150),
            const SizedBox(height: 20),
            Text(
              team.name,
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Trofi yang pernah dimiliki',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: team.trophies.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.emoji_events),
                      title: Text(team.trophies[index]),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                icon: const Icon(Icons.home),
                label: const Text('Kembali ke Daftar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TeamLogo extends StatelessWidget {
  const TeamLogo({super.key, required this.team, required this.size});

  final FootballTeam team;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Container(
        width: size,
        height: size,
        color: Colors.white,
        padding: EdgeInsets.all(size * 0.12),
        child: Image.asset(team.logoPath, fit: BoxFit.contain),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  const InfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 22),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
