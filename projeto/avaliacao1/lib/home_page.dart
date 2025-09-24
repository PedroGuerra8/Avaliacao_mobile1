import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:avaliacao1/destino_widget.dart';
import 'package:avaliacao1/carrinho.dart';
import 'package:avaliacao1/checkout_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('S&M Hotel'),
        centerTitle: true,
        actions: [
          // Botão de Checkout
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CheckoutPage()),
              );
            },
          ),
          // Exibe o valor total do carrinho
          Consumer<Carrinho>(
            builder: (context, carrinho, child) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: Text(
                    'Total: R\$ ${carrinho.valorTotal}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: const [
          Destino('Angra dos Reis', 'assets/images/angra.jpg', 384, 70),
          Destino('Jericoacoara', 'assets/images/jeri.jpg', 571, 75),
          Destino('Arraial do Cabo', 'assets/images/arraial-do-cabo.jpg', 534, 65),
          Destino('Florianópolis', 'assets/images/flori.jpg', 348, 85),
          Destino('Madri', 'assets/images/madri.jpg', 401, 85),
          Destino('Paris', 'assets/images/paris.jpg', 546, 95),
          Destino('Orlando', 'assets/images/orlando.jpg', 616, 105),
          Destino('Las Vegas', 'assets/images/las-vegas.jpg', 504, 110),
          Destino('Roma', 'assets/images/roma.jpg', 478, 85),
          Destino('Chile', 'assets/images/chile.jpg', 446, 95),
        ],
      ),
    );
  }
}