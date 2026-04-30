import 'package:fit_life/controller/atividade_controller.dart';
import 'package:fit_life/widgets/bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final atividadeController = Provider.of<AtividadeController>(context);

    return Scaffold(
      bottomNavigationBar: bottomBar(context, 0),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset("lib/images/Logo.png", height: 120),
                SizedBox(height: 22),
                Text(
                  "Olá, ${atividadeController.nomeUsuario}",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 34),
                Text(
                  "Seu corpo em movimento,\nsua vida em equilíbrio.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22),
                ),
                SizedBox(height: 22),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    "lib/images/HomeImage.jpg",
                    height: 210,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  "Preparado para mudar\nsua vida?",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22),
                ),
                SizedBox(height: 48),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.all(18),
                  ),
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, "/atividades");
                  },
                  child: Text("Começar agora!", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
