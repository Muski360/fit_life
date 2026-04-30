import 'package:fit_life/controller/atividade_controller.dart';
import 'package:fit_life/view/atividade_view.dart';
import 'package:fit_life/view/configuracao_view.dart';
import 'package:fit_life/view/dashboard_view.dart';
import 'package:fit_life/view/home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main(List<String> args) {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AtividadeController(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
          scaffoldBackgroundColor: Colors.green.shade50,
          useMaterial3: true,
        ),
        routes: {
          "/": (context) => HomeView(),
          "/atividades": (context) => AtividadeView(),
          "/dashboard": (context) => DashboardView(),
          "/configuracoes": (context) => ConfiguracaoView(),
        },
        initialRoute: "/",
      ),
    ),
  );
}