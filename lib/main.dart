import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 14 Native',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const NativeFeaturesScreen(),
    );
  }
}

class NativeFeaturesScreen extends StatefulWidget {
  const NativeFeaturesScreen({super.key});

  @override
  State<NativeFeaturesScreen> createState() => _NativeFeaturesScreenState();
}

class _NativeFeaturesScreenState extends State<NativeFeaturesScreen> {

  static const platform = MethodChannel('com.example.lab14/date');

  String _nativeDate = 'Дата не отримана';
  File? _image;
  final ImagePicker _picker = ImagePicker();


  Future<void> _getNativeDate() async {
    String date;
    try {

      final String result = await platform.invokeMethod('getDate');
      date = 'Нативна дата: $result';
    } on PlatformException catch (e) {
      date = "Не вдалося отримати дату: '${e.message}'.";
    }

    setState(() {
      _nativeDate = date;
    });
  }


  Future<void> _takePhoto() async {
    try {
      final XFile? photo = await _picker.pickImage(source: ImageSource.camera);

      if (photo != null) {
        setState(() {
          _image = File(photo.path);
        });
      }
    } catch (e) {
      print("Помилка камери: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 14: Native Features')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Container(
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.deepOrange),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    const Text(
                      "Завдання: Отримати дату з Android",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _nativeDate,
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _getNativeDate,
                      child: const Text('Отримати дату (Native)'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),


              Container(
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    const Text(
                      "Завдання: Зробити фото",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),

                    _image != null
                        ? Image.file(_image!, height: 200)
                        : Container(
                      height: 200,
                      width: 200,
                      color: Colors.grey[300],
                      child: const Icon(Icons.camera_alt, size: 50, color: Colors.grey),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: _takePhoto,
                      icon: const Icon(Icons.camera),
                      label: const Text('Зробити фото'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}