// core/services/permission_service_stub.dart
import 'dart:async';

// Заглушка для PermissionStatus
enum PermissionStatus {
  granted,
  denied,
  permanentlyDenied,
  restricted,
  limited,
  provisional,
}

// Заглушка для PermissionType
enum PermissionType {
  bluetooth,
  camera,
  storage,
  wifi,
  nfc,
  location,
}

class PermissionServiceStub {
  Future<PermissionStatus> requestPermission(PermissionType type) async {
    print('[ЗАГЛУШКА] Запрос разрешения: $type');
    
    // Имитируем задержку сети
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Всегда возвращаем "предоставлено" для тестирования
    return PermissionStatus.granted;
  }

  Future<Map<PermissionType, PermissionStatus>> requestAllPermissions() async {
    print('[ЗАГЛУШКА] Запрос всех разрешений');
    
    await Future.delayed(const Duration(seconds: 1));
    
    return {
      PermissionType.bluetooth: PermissionStatus.granted,
      PermissionType.camera: PermissionStatus.granted,
      PermissionType.storage: PermissionStatus.granted,
      PermissionType.wifi: PermissionStatus.granted,
      PermissionType.nfc: PermissionStatus.granted,
      PermissionType.location: PermissionStatus.granted,
    };
  }

  Future<bool> areAllPermissionsGranted() async {
    // Всегда возвращаем true для тестирования
    return true;
  }

  Future<PermissionStatus> checkPermission(PermissionType type) async {
    return PermissionStatus.granted;
  }

  Future<void> openAppSettings() async {
    print('[ЗАГЛУШКА] Открытие настроек приложения');
    // Имитируем открытие настроек
    await Future.delayed(const Duration(milliseconds: 300));
  }
}