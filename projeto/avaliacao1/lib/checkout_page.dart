import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:avaliacao1/carrinho.dart';

enum MetodoPagamento { cartao, pix }

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  MetodoPagamento? _metodoSelecionado = MetodoPagamento.cartao;
  double _valorFinal = 0;

  @override
  void initState() {
    super.initState();
    // Inicializa o valor final com o valor total do carrinho ao carregar a tela
    final carrinho = Provider.of<Carrinho>(context, listen: false);
    _valorFinal = carrinho.valorTotal.toDouble();
  }

  void _aplicarDesconto(MetodoPagamento? metodo) {
    setState(() {
      _metodoSelecionado = metodo;
      final carrinho = Provider.of<Carrinho>(context, listen: false);
      double valorOriginal = carrinho.valorTotal.toDouble();
      
      if (metodo == MetodoPagamento.pix) {
        _valorFinal = valorOriginal * 0.90; // Aplica 10% de desconto
      } else {
        _valorFinal = valorOriginal; // Remove o desconto
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final carrinho = Provider.of<Carrinho>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Resumo do Pedido',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              'Valor Total do Carrinho: R\$ ${carrinho.valorTotal}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),
            const Text(
              'Selecione o Método de Pagamento',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            // Opção de Pagamento: Cartão
            RadioListTile<MetodoPagamento>(
              title: const Text('Cartão de Crédito/Débito'),
              value: MetodoPagamento.cartao,
              groupValue: _metodoSelecionado,
              onChanged: _aplicarDesconto,
            ),
            // Opção de Pagamento: Pix (com desconto)
            RadioListTile<MetodoPagamento>(
              title: const Text('Pix (10% de desconto!)'),
              value: MetodoPagamento.pix,
              groupValue: _metodoSelecionado,
              onChanged: _aplicarDesconto,
            ),
            const SizedBox(height: 30),
            // Valor Final
            Text(
              'Valor a Pagar: R\$ ${_valorFinal.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Ação para finalizar a compra
                  // Por exemplo, mostrar um AlertDialog de sucesso e limpar o carrinho.
                },
                child: const Text('Finalizar Compra'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}