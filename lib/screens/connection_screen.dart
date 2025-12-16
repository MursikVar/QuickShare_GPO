// screens/connection_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/providers/connection_provider.dart';

class ConnectionScreen extends StatelessWidget {
  const ConnectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Используем Consumer с проверкой на null
    return Consumer<ConnectionProvider>(
      builder: (context, connectionProvider, child) {
        if (connectionProvider == false) {
          return Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        // Показываем соответствующий экран в зависимости от статуса
        return _buildScreenByStatus(context, connectionProvider.status);
      },
    );
  }

  Widget _buildScreenByStatus(BuildContext context, ConnectionStatus status) {
    switch (status) {
      case ConnectionStatus.initial:
        return _buildInitialScreen(context);
      case ConnectionStatus.connecting:
        return _buildConnectingScreen(context);
      case ConnectionStatus.failed:
        return _buildFailedScreen(context);
      default:
        return _buildInitialScreen(context);
    }
  }

  Widget _buildInitialScreen(BuildContext context) {
    final connectionProvider = Provider.of<ConnectionProvider>(context, listen: false);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Подключение'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            
            // Советы по подключению
            const Text(
              'Советы по подключению',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            _buildTip('1. Убедитесь, что на обоих устройствах открыто приложение QuickShare'),
            _buildTip('2. Убедитесь, что устройства находятся рядом'),
            _buildTip('3. Убедитесь, что Bluetooth и Wi-Fi включены'),
            
            const Spacer(),
            
            // Кнопки
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Начинаем процесс подключения
                      connectionProvider.startConnection();
                    },
                    child: const Text('Продолжить'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Назад'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConnectingScreen(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Подключение'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 32),
            const Text(
              'Подключение устройств...',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 32),
            const Text(
              'Поднесите устройства друг к другу задними крышками\nи дождитесь подключения',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            
            // Советы по подключению
            const Text(
              'Советы по подключению',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            _buildTip('1. Не отдаляйте устройства во время подключения'),
            _buildTip('2. Убедитесь, что устройства заряжены'),
          ],
        ),
      ),
    );
  }

  Widget _buildFailedScreen(BuildContext context) {
    final connectionProvider = Provider.of<ConnectionProvider>(context, listen: false);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Подключение'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            
            // Иконка ошибки
            const Center(
              child: Icon(
                Icons.error_outline,
                color: Colors.red,
                size: 64,
              ),
            ),
            const SizedBox(height: 32),
            
            // Сообщение об ошибке
            const Center(
              child: Text(
                'Не удалось подключиться!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            const Center(
              child: Text(
                'Убедитесь что на другом устройстве открыто приложение QuickShare,\nи повторите попытку',
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 32),
            
            // Советы по подключению
            const Text(
              'Советы по подключению',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            _buildTip('1. Убедитесь что на обоих устройствах открыто приложение QuickShare'),
            _buildTip('2. Перезагрузите приложение на обоих устройствах'),
            _buildTip('3. Убедитесь что устройства находятся достаточно близко'),
            
            const Spacer(),
            
            // Кнопки
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Пробуем снова
                      connectionProvider.retryConnection();
                    },
                    child: const Text('Попробовать снова'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // Возвращаемся на начальный экран
                      connectionProvider.resetConnection();
                    },
                    child: const Text('Вернуться назад'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTip(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.circle, size: 8),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text),
          ),
        ],
      ),
    );
  }
}