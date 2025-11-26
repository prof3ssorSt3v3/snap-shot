import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:camerapics/pages/homepage.dart';
import 'package:camerapics/pages/photopage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final cameras = await availableCameras();
  final firstCamera = cameras.isNotEmpty ? cameras.first : null;

  runApp(MyApp(camera: firstCamera));
}

class MyApp extends StatelessWidget {
  MyApp({super.key, required this.camera});
  CameraDescription? camera;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      initialRoute: '/home',
      routes: <String, WidgetBuilder>{
        '/home': (context) => HomePage(),
        // '/photo': (context) => PhotoPage(camera: camera),
      },
      onGenerateRoute: (settings) {
        //when you want to dynamically build a route with a parameter that
        //might be different with each navigation attempt
        if (settings.name == '/photo') {
          final camera = this.camera;
          return MaterialPageRoute<Uri?>(
            builder: (context) => PhotoPage(camera: camera),
            settings: settings,
          );
        }
        return null;
      },
    );
  }
}
