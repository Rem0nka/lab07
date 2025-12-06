import 'package:flutter/material.dart';

class V0 extends StatefulWidget {
  @override
  State<V0> createState() => _V0State();
}

class _V0State extends State<V0> {
  double _width = 100.0;
  double _height = 100.0;
  double _radius = 0.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Text("Width: "),
            Text(_width.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        Slider(
          value: _width,
          min: 50,
          max: 300,
          onChanged: (v) => setState(() => _width = v),
        ),

        Row(
          children: [
            const Text("Height: "),
            Text(_height.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        Slider(
          value: _height,
          min: 50,
          max: 300,
          onChanged: (v) => setState(() => _height = v),
        ),

        Row(
          children: [
            const Text("Top-right radius: "),
            Text(_radius.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        Slider(
          value: _radius,
          min: 0,
          max: 150,
          onChanged: (v) => setState(() => _radius = v),
        ),

        Container(
          width: _width,
          height: _height,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(_radius),
            ),
          ),
        ),
      ],
    );
  }
}
