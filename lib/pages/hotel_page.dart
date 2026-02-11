import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/room_servicer.dart';
import '../widgets/room_card.dart';

class HotelPage extends StatefulWidget {
  const HotelPage({super.key});

  @override
  State<HotelPage> createState() => _HotelPageState();
}

class _HotelPageState extends State<HotelPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<RoomService>().fetchRooms());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hotel - Le Nostre Stanze'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Consumer<RoomService>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(provider.errorMessage!),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.fetchRooms(),
                    child: const Text('Riprova'),
                  ),
                ],
              ),
            );
          }

          if (provider.rooms.isEmpty) {
            return const Center(child: Text('Nessuna stanza disponibile'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.rooms.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: RoomCard(room: provider.rooms[index]),
              );
            },
          );
        },
      ),
    );
  }
}
