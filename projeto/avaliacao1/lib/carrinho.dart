import 'package:flutter/material.dart';

class Carrinho extends ChangeNotifier {
  int _valorTotalCarrinho = 0;

  int get valorTotal => _valorTotalCarrinho;

  void adicionarAoCarrinho(int valorDoDestino) {
    _valorTotalCarrinho += valorDoDestino;
    notifyListeners();
  }

  void limparCarrinho() {
    _valorTotalCarrinho = 0;
    notifyListeners();
  }
}