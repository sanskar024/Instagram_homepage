import 'package:flutter/material.dart';
class Reels extends StatelessWidget {
  const Reels({super.key});

  @override  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("this is not implemented yet"),
              ),
            );
          },
          child: const Text(""),
        ),
      )
    );
  }


}