// core/providers/connection_provider.dart
import 'package:flutter/foundation.dart';

enum ConnectionStatus {
  initial,
  connecting,
  failed,
  connected, // на будущее
}

class ConnectionProvider with ChangeNotifier {
  ConnectionStatus _status = ConnectionStatus.initial;
  
  ConnectionStatus get status => _status;
  
  Future<void> startConnection() async {
    // Меняем статус на "подключение"
    _status = ConnectionStatus.connecting;
    notifyListeners();
    
    // Имитация процесса подключения (3 секунды)
    await Future.delayed(const Duration(seconds: 7));
    
    // В данном случае всегда имитируем неудачное подключение
    // В будущем здесь будет реальная логика подключения
    _status = ConnectionStatus.failed;
    notifyListeners();
  }
  
  Future<void> retryConnection() async {
    _status = ConnectionStatus.connecting;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 2));
    
    // Снова имитируем неудачу
    _status = ConnectionStatus.failed;
    notifyListeners();
  }
  
  void resetConnection() {
    _status = ConnectionStatus.initial;
    notifyListeners();
  }
}