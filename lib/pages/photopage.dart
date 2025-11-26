import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class PhotoPage extends StatefulWidget {
  PhotoPage({super.key, this.camera});

  CameraDescription? camera;

  @override
  State<PhotoPage> createState() => _PhotoPageState();
}

class _PhotoPageState extends State<PhotoPage> {
  CameraController? _controller;
  Future<void>? _initFuture;
  bool taking = false;

  @override
  void initState() {
    super.initState();
    if (widget.camera == null) return;
    _controller = CameraController(widget.camera!, ResolutionPreset.high);
    _initFuture = _controller!.initialize();
  }

  @override
  void dispose() {
    if (_controller != null) {
      _controller!.dispose();
    }
    super.dispose();
  }

  Future<void> _takePicture(BuildContext context) async {
    if (taking) return;
    if (_initFuture == null || _controller == null) return;
    setState(() => taking = true);
    try {
      //wait for camera controller to be initialized
      await _initFuture;
      //try to take a photo
      XFile shot = await _controller!.takePicture();
      if (!mounted) return;
      //pop back from photo taking screen
      Uri uri = Uri.parse(shot.path);
      Navigator.pop<Uri>(context, uri);
    } catch (e) {
      debugPrint(e.toString());
      setState(() => taking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: FutureBuilder(
          future: _initFuture,
          builder: (context, snapshot) {
            //
            if (snapshot.connectionState == ConnectionState.done && _controller != null) {
              return Stack(
                children: [
                  Positioned.fill(child: CameraPreview(_controller!)),
                  Positioned(
                    bottom: 40,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: FloatingActionButton.large(
                        onPressed: () {
                          _takePicture(context);
                        },
                        child: taking
                            ? CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation(Colors.white),
                              )
                            : Icon(Icons.camera),
                      ),
                    ),
                  ),
                ],
              );
            } else {
              return const Center(
                child: Text('NO PHOTO FOR YOU'),
              );
              //return const Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
}


// Center(
//           child: Text('Home page'),
//           //button to take a picture
//           //plus Camera Preview
//           //both inside a dialog
//         ),