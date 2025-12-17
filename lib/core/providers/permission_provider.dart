// core/providers/permission_provider.dart
import 'package:flutter/foundation.dart';

class PermissionProvider with ChangeNotifier {
  // Приватные переменные
  bool _isCheckingPermissions = false;
  bool _allPermissionsGranted = false;
  Map<String, String> _permissionStatus = {};
  
  // Геттеры
  bool get isCheckingPermissions => _isCheckingPermissions;
  bool get allPermissionsGranted => _allPermissionsGranted;
  Map<String, String> get permissionStatus => _permissionStatus;
  
  // Метод для получения статуса разрешения
  String? getPermissionStatus(String permission) {
    return _permissionStatus[permission];
  }

  // Запрос всех разрешений
  Future<void> requestAllPermissions() async {
    _isCheckingPermissions = true;
    notifyListeners();

    try {
      // Имитация задержки при запросе разрешений
      await Future.delayed(const Duration(seconds: 2));
      
      // Устанавливаем все разрешения как предоставленные (для тестирования)
      _permissionStatus = {
        'bluetooth': 'granted',
        'location': 'granted',
        'camera': 'granted',
        'storage': 'granted',
        'wifi': 'granted',
        'nfc': 'granted',
      };
      
      _allPermissionsGranted = true;
      
      print('Разрешения обновлены: $_permissionStatus');
      print('Все разрешения предоставлены: $_allPermissionsGranted');
      
    } catch (e) {
      print('Ошибка при запросе разрешений: $e');
      // В случае ошибки можно установить статусы как отклоненные
      _permissionStatus = {
        'bluetooth': 'denied',
        'location': 'denied',
        'camera': 'denied',
        'storage': 'denied',
        'wifi': 'denied',
        'nfc': 'denied',
      };
      _allPermissionsGranted = false;
    } finally {
      _isCheckingPermissions = false;
      notifyListeners();
    }
  }

  // Проверка всех разрешений (без запроса)
  Future<void> checkPermissions() async {
    _isCheckingPermissions = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Проверяем, все ли разрешения предоставлены
      final allGranted = _permissionStatus.values.every((status) => status == 'granted');
      _allPermissionsGranted = allGranted;
      
    } catch (e) {
      print('Ошибка при проверке разрешений: $e');
    } finally {
      _isCheckingPermissions = false;
      notifyListeners();
    }
  }

  // Проверка конкретного разрешения
  Future<String> checkPermission(String permission) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _permissionStatus[permission] ?? 'not_requested';
  }

  // Открыть настройки приложения (заглушка)
  Future<void> openAppSettings() async {
    print('[ЗАГЛУШКА] Открытие настроек приложения');
    await Future.delayed(const Duration(milliseconds: 300));
  }

  // Сброс статусов разрешений
  void resetPermissions() {
    _permissionStatus = {};
    _allPermissionsGranted = false;
    notifyListeners();
  }

  // Установить конкретный статус разрешения (для тестирования)
  void setPermissionStatus(String permission, String status) {
    _permissionStatus[permission] = status;
    
    // Пересчитываем общий статус
    final allGranted = _permissionStatus.values.every((status) => status == 'granted');
    _allPermissionsGranted = allGranted;
    
    notifyListeners();
  }
}