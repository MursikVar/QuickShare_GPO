// screens/permission_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/providers/permission_provider.dart';

class PermissionScreen extends StatelessWidget {
  const PermissionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Разрешения'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<PermissionProvider>(
          builder: (context, permissionProvider, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                const Text(
                  'Для работы приложения необходимы следующие разрешения:',
                  style: TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 32),
                
                _buildPermissionItem(
                  icon: Icons.bluetooth,
                  title: 'Bluetooth',
                  description: 'Для поиска и подключения к устройствам',
                  status: permissionProvider.getPermissionStatus('bluetooth'),
                ),
                
                _buildPermissionItem(
                  icon: Icons.location_on,
                  title: 'Местоположение',
                  description: 'Требуется для работы Bluetooth на Android',
                  status: permissionProvider.getPermissionStatus('location'),
                ),
                
                _buildPermissionItem(
                  icon: Icons.camera_alt,
                  title: 'Камера',
                  description: 'Для сканирования QR-кодов',
                  status: permissionProvider.getPermissionStatus('camera'),
                ),
                
                _buildPermissionItem(
                  icon: Icons.folder,
                  title: 'Файлы',
                  description: 'Для обмена фотографиями и документами',
                  status: permissionProvider.getPermissionStatus('storage'),
                ),
                
                const Spacer(),
                
                if (permissionProvider.isCheckingPermissions)
                  const Center(child: CircularProgressIndicator()),
                
                ElevatedButton(
                  onPressed: permissionProvider.isCheckingPermissions
                      ? null
                      : () async {
                          await permissionProvider.requestAllPermissions();
                          
                          if (permissionProvider.allPermissionsGranted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Все разрешения предоставлены!'),
                                backgroundColor: Colors.green,
                              ),
                            );
                            
                            await Future.delayed(const Duration(seconds: 1));
                            Navigator.pop(context);
                          }
                        },
                  child: const Text('Запросить разрешения'),
                ),
                
                const SizedBox(height: 16),
                
                TextButton(
                  onPressed: () => permissionProvider.openAppSettings(),
                  child: const Text('Открыть настройки вручную'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildPermissionItem({
    required IconData icon,
    required String title,
    required String description,
    required String? status,
  }) {
    Color statusColor = Colors.grey;
    String statusText = 'Не запрошено';
    
    if (status != null) {
      switch (status) {
        case 'granted':
          statusColor = Colors.green;
          statusText = 'Предоставлено';
          break;
        case 'denied':
          statusColor = Colors.orange;
          statusText = 'Отклонено';
          break;
        case 'permanentlyDenied':
          statusColor = Colors.red;
          statusText = 'Отклонено навсегда';
          break;
        case 'restricted':
        case 'limited':
        case 'provisional':
          statusColor = Colors.blue;
          statusText = 'Ограничено';
          break;
        case 'not_requested':
          statusColor = Colors.grey;
          statusText = 'Не запрошено';
          break;
        default:
          statusColor = Colors.grey;
          statusText = 'Неизвестно';
      }
    }
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 32, color: Colors.blue),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(description, style: TextStyle(color: Colors.grey.shade600)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: statusColor),
            ),
            child: Text(
              statusText,
              style: TextStyle(color: statusColor, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}