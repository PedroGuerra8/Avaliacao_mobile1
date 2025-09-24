import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:avaliacao1/carrinho.dart';

class Destino extends StatefulWidget {
  final String nome;
  final String img;
  final int valord;
  final int valorp;

  const Destino(this.nome, this.img, this.valord, this.valorp, {super.key});

  @override
  State<Destino> createState() => _DestinoState();
}

class _DestinoState extends State<Destino> {
  int nDiarias = 0;
  int nPessoas = 0;
  int valorDoDestino = 0;

  void adicionarDiaria() {
    setState(() {
      nDiarias++;
    });
  }

  void adicionarPessoa() {
    setState(() {
      nPessoas++;
    });
  }

  void calcularTotal() {
    // Calcula o valor total deste destino
    setState(() {
      valorDoDestino = (nDiarias * widget.valord) + (nPessoas * widget.valorp);
    });

    // Adiciona o valor ao carrinho usando o Provider
    Provider.of<Carrinho>(context, listen: false).adicionarAoCarrinho(valorDoDestino);
  }

  void limparCampos() {
    // Remove o valor anterior deste destino do carrinho
    Provider.of<Carrinho>(context, listen: false).adicionarAoCarrinho(-valorDoDestino);

    // Limpa os campos deste destino
    setState(() {
      nDiarias = 0;
      nPessoas = 0;
      valorDoDestino = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 250,
            color: Colors.grey,
            child: Image.asset(widget.img, fit: BoxFit.fill),
          ),
          const SizedBox(height: 10),
          Text(
            widget.nome,
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 5),
          Text(
            'R\$ ${widget.valord}/dia - R\$ ${widget.valorp}/pessoa',
            style: const TextStyle(fontSize: 18, color: Colors.red),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          const Text(
            '1 Quarto, banheiro, televisão, WiFi, ar-condicionado',
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Quantidade de dias: ', style: TextStyle(fontSize: 16)),
              Text('$nDiarias', style: const TextStyle(fontSize: 16)),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: adicionarDiaria,
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Quantidade de pessoas: ', style: TextStyle(fontSize: 16)),
              Text('$nPessoas', style: const TextStyle(fontSize: 16)),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: adicionarPessoa,
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            'Valor total R\$: $valorDoDestino',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: calcularTotal,
                child: const Text('Calcular'),
              ),
              ElevatedButton(
                onPressed: limparCampos,
                child: const Text('Limpar'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}