// core/models/permission_enums.dart
enum PermissionType {
  bluetooth,
  camera,
  storage,
  wifi,
  nfc,
  location,
}

enum PermissionStatus {
  granted,
  denied,
  permanentlyDenied,
  restricted,
  limited,
  provisional,
}