import 'dart:io';

import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Uri> imageUris = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: .center,
              spacing: 10,
              children: buildKids(context),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> buildKids(context) {
    List<Widget> kids = [Text('Home page')];
    for (int i = 0; i < imageUris.length; i++) {
      var img = Image.file(
        File(imageUris[i].toString()),
        width: 200,
      );
      kids.add(img);
    }
    kids.add(
      OutlinedButton(
        onPressed: () async {
          Uri? response = await Navigator.pushNamed(context, '/photo', arguments: {});
          // Navigator.pop() needs to return null or a Uri from /photo
          if (response == null) return;
          setState(() {
            imageUris.add(response);
          });
        },
        child: Text('Take a Picture'),
      ),
    );
    return kids;
  }
}
