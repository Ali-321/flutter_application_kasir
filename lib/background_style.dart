import 'package:flutter/material.dart';

class BackgroundStyle extends StatelessWidget {
  const BackgroundStyle({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Row(
        children: List.generate(10, (index) {
          return Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  right: BorderSide(color: Colors.blue.shade50, width: 15),
                ),
              ),
            ), 
          );
        }),
      ),
    );
  }
}
