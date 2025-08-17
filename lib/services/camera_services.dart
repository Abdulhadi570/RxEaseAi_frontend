// services/camera_service.dart
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraService {
  static CameraController? _controller;
  static List<CameraDescription>? _cameras;
  static bool _isInitialized = false;

  // Initialize camera
  static Future<void> initialize() async {
    if (_isInitialized) return;

    // Request camera permission
    final status = await Permission.camera.request();
    if (status != PermissionStatus.granted) {
      throw Exception('Camera permission not granted');
    }

    // Get available cameras
    _cameras = await availableCameras();
    if (_cameras == null || _cameras!.isEmpty) {
      throw Exception('No cameras available');
    }

    // Initialize camera controller
    _controller = CameraController(
      _cameras![0], // Use first camera (usually back camera)
      ResolutionPreset.high,
      enableAudio: false,
    );

    await _controller!.initialize();
    _isInitialized = true;
  }

  // Get camera controller
  static CameraController? get controller => _controller;

  // Get available cameras
  static List<CameraDescription>? get cameras => _cameras;

  // Check if camera is initialized
  static bool get isInitialized => _isInitialized;

  // Take a photo
  static Future<XFile?> takePhoto() async {
    if (!_isInitialized || _controller == null) {
      await initialize();
    }

    try {
      final image = await _controller!.takePicture();
      return image;
    } catch (e) {
      throw Exception('Failed to take photo: $e');
    }
  }

  // Switch camera
  static Future<void> switchCamera() async {
    if (_cameras == null || _cameras!.length < 2) {
      throw Exception('No other camera available');
    }

    final currentCameraIndex = _cameras!.indexWhere(
      (camera) => camera.name == _controller!.description.name,
    );

    final nextCameraIndex = (currentCameraIndex + 1) % _cameras!.length;
    final nextCamera = _cameras![nextCameraIndex];

    await _controller!.dispose();
    _controller = CameraController(
      nextCamera,
      ResolutionPreset.high,
      enableAudio: false,
    );

    await _controller!.initialize();
  }

  // Toggle flash
  static Future<void> toggleFlash() async {
    if (!_isInitialized || _controller == null) return;

    try {
      if (_controller!.value.flashMode == FlashMode.off) {
        await _controller!.setFlashMode(FlashMode.torch);
      } else {
        await _controller!.setFlashMode(FlashMode.off);
      }
    } catch (e) {
      throw Exception('Failed to toggle flash: $e');
    }
  }

  // Pick image from gallery
  static Future<File?> pickImageFromGallery() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        return File(image.path);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to pick image from gallery: $e');
    }
  }

  // Pick image from camera
  static Future<File?> pickImageFromCamera() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        return File(image.path);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to pick image from camera: $e');
    }
  }

  // Dispose camera
  static Future<void> dispose() async {
    if (_controller != null) {
      await _controller!.dispose();
      _controller = null;
    }
    _isInitialized = false;
  }

  // Check camera permissions
  static Future<bool> checkPermissions() async {
    final cameraStatus = await Permission.camera.status;
    final storageStatus = await Permission.storage.status;

    return cameraStatus == PermissionStatus.granted && 
           storageStatus == PermissionStatus.granted;
  }

  // Request camera permissions
  static Future<bool> requestPermissions() async {
    final cameraStatus = await Permission.camera.request();
    final storageStatus = await Permission.storage.request();

    return cameraStatus == PermissionStatus.granted && 
           storageStatus == PermissionStatus.granted;
  }

  // Get camera resolution
  static ResolutionPreset getResolution() {
    return ResolutionPreset.high;
  }

  // Set camera resolution
  static Future<void> setResolution(ResolutionPreset resolution) async {
    if (!_isInitialized || _controller == null) return;

    try {
      // Note: setResolutionPreset is not available in this version
      // The resolution is set during initialization
    } catch (e) {
      throw Exception('Failed to set resolution: $e');
    }
  }

  // Get camera info
  static Map<String, dynamic> getCameraInfo() {
    if (!_isInitialized || _controller == null) {
      return {};
    }

    return {
      'name': _controller!.description.name,
      'lensDirection': _controller!.description.lensDirection.toString(),
      'resolution': 'high',
      'flashMode': _controller!.value.flashMode.toString(),
      'isInitialized': _controller!.value.isInitialized,
      'isRecording': _controller!.value.isRecordingVideo,
    };
  }
}