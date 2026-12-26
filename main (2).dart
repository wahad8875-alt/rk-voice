import 'package:flutter/material.dart';

void main() {
  runApp(const RKVoiceApp());
}

class RKVoiceApp extends StatelessWidget {
  const RKVoiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RK Voice',
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> rooms = ['Friends Room', 'Music Room', 'Urdu Chat Room'];

  void openRoom(String name) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RoomScreen(name: name)),
    );
  }

  Future<void> createRoom() async {
    String typed = '';
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Room ka naam'),
        content: TextField(
          autofocus: true,
          onChanged: (value) => typed = value,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, typed.trim()),
            child: const Text('Create'),
          ),
        ],
      ),
    );
    if (!mounted || name == null || name.isEmpty) return;
    setState(() => rooms.add(name));
    openRoom(name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RK Voice'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          for (final room in rooms)
            Card(
              child: ListTile(
                leading: const Icon(Icons.mic),
                title: Text(room),
                subtitle: const Text('12 Speaker Seats'),
                onTap: () => openRoom(room),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: createRoom,
        icon: const Icon(Icons.add),
        label: const Text('Create Room'),
      ),
    );
  }
}

class RoomScreen extends StatelessWidget {
  final String name;

  const RoomScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.deepPurple,
      ),
      body: GridView.count(
        crossAxisCount: 4,
        padding: const EdgeInsets.all(12),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        children: [
          for (int i = 1; i <= 12; i++)
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(child: Icon(Icons.mic)),
                const SizedBox(height: 4),
                Text('Seat $i'),
              ],
            ),
        ],
      ),
    );
  }
}
