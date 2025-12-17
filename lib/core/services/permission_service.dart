// core/services/permission_service.dart
import 'package:permission_handler/permission_handler.dart';

enum PermissionType {
  bluetooth,
  camera,
  storage,
  wifi,
  nfc,
  location, // Для Bluetooth на Android
}

class PermissionService {
  // Запрос конкретного разрешения
  Future<PermissionStatus> requestPermission(PermissionType type) async {
    Permission permission;
    
    switch (type) {
      case PermissionType.bluetooth:
        // Для Android 12+ нужны BLUETOOTH_CONNECT и BLUETOOTH_SCAN
        if (await Permission.bluetoothConnect.isRestricted) {
          await Permission.bluetoothConnect.request();
        }
        if (await Permission.bluetoothScan.isRestricted) {
          await Permission.bluetoothScan.request();
        }
        permission = Permission.bluetooth;
        break;
        
      case PermissionType.camera:
        permission = Permission.camera;
        break;
        
      case PermissionType.storage:
        // Для Android 13+ используем media для фото
        if (await Permission.mediaLibrary.isRestricted) {
          await Permission.mediaLibrary.request();
        }
        permission = Permission.storage;
        break;
        
      case PermissionType.wifi:
        permission = Permission.location; // На Android Wi-Fi требует location
        break;
        
      case PermissionType.nfc:
        // NFC обычно не требует runtime-разрешения на Android
        // На iOS нужно через NFCManager
        return PermissionStatus.granted;
        
      case PermissionType.location:
        permission = Permission.locationWhenInUse;
        break;
    }
    
    return await permission.request();
  }

  // Запрос всех необходимых разрешений
  Future<Map<PermissionType, PermissionStatus>> requestAllPermissions() async {
    final permissions = [
      PermissionType.bluetooth,
      PermissionType.camera,
      PermissionType.storage,
      PermissionType.location, // Для Bluetooth
    ];

    final results = <PermissionType, PermissionStatus>{};
    
    for (final permission in permissions) {
      final status = await requestPermission(permission);
      results[permission] = status;
    }
    
    return results;
  }
  

  // Проверка статуса разрешения
  Future<PermissionStatus> checkPermission(PermissionType type) async {
    switch (type) {
      case PermissionType.bluetooth:
        return await Permission.bluetooth.status;
      case PermissionType.camera:
        return await Permission.camera.status;
      case PermissionType.storage:
        return await Permission.storage.status;
      case PermissionType.wifi:
      case PermissionType.location:
        return await Permission.location.status;
      case PermissionType.nfc:
        return PermissionStatus.granted; // Всегда granted на Android
    }
  }

  // Проверка, все ли основные разрешения предоставлены
  Future<bool> areAllPermissionsGranted() async {
    final permissions = [
      PermissionType.bluetooth,
      PermissionType.camera,
      PermissionType.storage,
      PermissionType.location,
    ];

    for (final permission in permissions) {
      final status = await checkPermission(permission);
      if (!status.isGranted) {
        return false;
      }
    }
    
    return true;
  }

  // Открыть настройки приложения
  Future<void> openAppSettings() async {
    await openAppSettings();
  }
}