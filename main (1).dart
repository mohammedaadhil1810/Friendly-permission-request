import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

void main() => runApp(const PermissionDemoApp());

class PermissionDemoApp extends StatelessWidget {
  const PermissionDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Friendly permission request',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const PhotoScreen(),
    );
  }
}

class PhotoScreen extends StatefulWidget {
  const PhotoScreen({super.key});

  @override
  State<PhotoScreen> createState() => _PhotoScreenState();
}

class _PhotoScreenState extends State<PhotoScreen> {
  final _picker = ImagePicker();
  String? _photoPath;
  String? _message;

  // The permission is requested only here, when the user taps the photo button.
  Future<void> _onPhotoButtonTapped() async {
    final status = await Permission.camera.status;

    if (status.isGranted) {
      await _takePhoto();
      return;
    }
    if (status.isPermanentlyDenied) {
      await _showSettingsDialog();
      return;
    }

    // Explain why before the system prompt appears.
    final proceed = await _showRationale();
    if (!proceed) {
      _setMessage('No problem. You can add a photo any time you want.');
      return;
    }

    final result = await Permission.camera.request();
    if (!mounted) return;

    if (result.isGranted) {
      await _takePhoto();
    } else if (result.isPermanentlyDenied) {
      await _showSettingsDialog();
    } else {
      _setMessage('Camera access was denied. Tap the button again if you want to allow it.');
    }
  }

  Future<bool> _showRationale() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Camera needed'),
        content: const Text(
          'We use the camera only to take the photo you asked for. Nothing is saved without you.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Not now'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  Future<void> _showSettingsDialog() async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Camera is turned off'),
        content: const Text(
          'To take a photo, allow the camera for this app in Settings. You can switch it on there in a few taps.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Later'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              openAppSettings();
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  Future<void> _takePhoto() async {
    final file = await _picker.pickImage(source: ImageSource.camera);
    if (!mounted) return;
    setState(() {
      _photoPath = file?.path;
      _message = file == null ? 'No photo was taken.' : null;
    });
  }

  void _setMessage(String text) {
    setState(() => _message = text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add a photo')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Center(
                  child: _photoPath == null
                      ? const Icon(Icons.photo_camera_outlined, size: 120)
                      : Image.asset(_photoPath!),
                ),
              ),
              if (_message != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(_message!, textAlign: TextAlign.center),
                ),
              FilledButton.icon(
                onPressed: _onPhotoButtonTapped,
                icon: const Icon(Icons.camera_alt),
                label: const Text('Take a photo'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
