//widget de navegação inferior

import 'package:flutter/material.dart';

Widget bottomBar(BuildContext context, int currentIndex) {
  List<String> rotas = ["/atividades", "/dashboard", "/configuracoes"];

  return BottomNavigationBar(
    backgroundColor: Colors.green.shade100,
    selectedItemColor: Colors.green.shade900,
    unselectedItemColor: Colors.black87,
    currentIndex: currentIndex,
    onTap: (index) {
      //Navegação entre as telas principais
      Navigator.pushReplacementNamed(context, rotas[index]);
    },
    items: [
      BottomNavigationBarItem(
        icon: Icon(Icons.directions_walk),
        label: "Exercícios",
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.dashboard_outlined),
        label: "Dashboard",
      ),
      BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Config."),
    ],
  );
}
