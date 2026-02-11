import 'package:flutter/foundation.dart';
import '../models/room.dart';
import 'api_service.dart';

class RoomService with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Room> _rooms = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Room> get rooms => _rooms;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchRooms() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final data = await _apiService.getRooms();
      _rooms = data.map((json) => Room.fromJson(json)).toList();
    } catch (e) {
      _errorMessage = 'Errore nel caricamento delle stanze: $e';
      debugPrint(_errorMessage);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<Room> get availableRooms => _rooms.where((r) => r.disponibile).toList();

  List<Room> getRoomsByType(String tipologia) {
    return _rooms.where((r) => r.tipologia == tipologia).toList();
  }
}
