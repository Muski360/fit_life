//widget do cabeçalho usado nas telas principais

import 'package:flutter/material.dart';

Widget cabecalho(String titulo) {
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("lib/images/Logo.png", height: 58),
          SizedBox(width: 10),
          Flexible(
            child: Text(
              titulo,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 34, fontWeight: FontWeight.w400),
            ),
          ),
        ],
      ),
      SizedBox(height: 18),
      Divider(thickness: 1.4, color: Colors.black54),
    ],
  );
}
