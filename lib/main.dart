import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

void main() {
  runApp(const BankApp());
}

class BankApp extends StatelessWidget {
  const BankApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF00C851), // Verde PicPay
        scaffoldBackgroundColor: const Color(0xFF1A1A1A), // Fundo escuro
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF000000),
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00C851),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
          ),
        ),
        cardTheme: CardTheme(
          color: const Color(0xFF2A2A2A),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
      home: const Dashboard(),
    );
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      appBar: AppBar(
        backgroundColor: const Color(0xFF000000),
        title: const Text(
          'Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontSize: 28.0,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildDashboardCard(
                  context,
                  'Contatos',
                  Icons.people_outline,
                  const Color(0xFF00C851),
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ListaContato()),
                  ),
                ),
                _buildDashboardCard(
                  context,
                  'Transferências',
                  Icons.swap_horiz,
                  const Color(0xFF00C851),
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ListaTransferencia(),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.3), width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: color),
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class ListaTransferencia extends StatefulWidget {
  final List<Transferencia> _transferencias = [];

  ListaTransferencia({super.key});

  @override
  State<StatefulWidget> createState() {
    return ListaTransferenciaState();
  }
}

class ListaTransferenciaState extends State<ListaTransferencia> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      appBar: AppBar(
        backgroundColor: const Color(0xFF000000),
        title: const Text(
          'Transferências',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24.0,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF00C851)),
      ),
      body: Container(
        color: const Color(0xFF1A1A1A),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: widget._transferencias.length,
          itemBuilder: (context, indice) {
            final transferencia = widget._transferencias[indice];
            return ItemTransferencia(transferencia);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final Future<Transferencia?> future = Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return FormularioTransferencia();
              },
            ),
          );
          future.then((transferenciaRecebida) {
            if (transferenciaRecebida != null) {
              setState(() {
                widget._transferencias.add(transferenciaRecebida);
              });
            }
          });
        },
        backgroundColor: const Color(0xFF00C851),
        child: const Icon(Icons.add, color: Colors.white, size: 30.0),
      ),
    );
  }
}

class ItemTransferencia extends StatelessWidget {
  final Transferencia _transferencia;

  const ItemTransferencia(this._transferencia, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF00C851).withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.monetization_on,
            size: 30.0,
            color: Color(0xFF00C851),
          ),
        ),
        title: Text(
          'R\$ ${_transferencia.valor.toStringAsFixed(2)}',
          style: const TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        subtitle: Text(
          'Conta: ${_transferencia.numeroConta}',
          style: const TextStyle(fontSize: 14.0, color: Colors.grey),
        ),
      ),
    );
  }
}

class Transferencia {
  final double valor;
  final int numeroConta;

  Transferencia(this.valor, this.numeroConta);

  @override
  String toString() {
    return 'Transferencia{valor: $valor, numeroConta: $numeroConta}';
  }
}

class FormularioTransferencia extends StatelessWidget {
  final TextEditingController _controladorCampoNumeroConta =
      TextEditingController();
  final TextEditingController _controladorCampoValor = TextEditingController();

  FormularioTransferencia({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      appBar: AppBar(
        backgroundColor: const Color(0xFF000000),
        title: const Text(
          'Nova Transferência',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24.0,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF00C851)),
      ),
      body: Container(
        color: const Color(0xFF1A1A1A),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Editor(
              controlador: _controladorCampoNumeroConta,
              rotulo: "Número da conta",
              dica: "0000",
              icone: const Icon(
                Icons.account_balance,
                color: Color(0xFF00C851),
              ),
            ),
            Editor(
              controlador: _controladorCampoValor,
              rotulo: "Valor",
              dica: "0.00",
              icone: const Icon(
                Icons.monetization_on,
                color: Color(0xFF00C851),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text(
                  'Confirmar Transferência',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                onPressed: () {
                  _criaTransferencia(
                    context,
                    _controladorCampoNumeroConta,
                    _controladorCampoValor,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _criaTransferencia(
    BuildContext context,
    _controladorCampoNumeroConta,
    _controladorCampoValor,
  ) {
    final int? numeroConta = int.tryParse(_controladorCampoNumeroConta.text);
    final double? valor = double.tryParse(_controladorCampoValor.text);
    if (numeroConta != null && valor != null) {
      final transferenciaCriada = Transferencia(valor, numeroConta);
      Navigator.pop(context, transferenciaCriada);
    }
  }
}

class Editor extends StatelessWidget {
  final TextEditingController? controlador;
  final String? rotulo;
  final String? dica;
  final Icon? icone;
  final TextInputType? tipoTeclado;
  final List<TextInputFormatter>? formatadores;

  const Editor({
    this.controlador,
    this.rotulo,
    this.dica,
    this.icone,
    this.tipoTeclado,
    this.formatadores,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: TextField(
        controller: controlador,
        style: const TextStyle(fontSize: 18.0, color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: icone,
          labelText: rotulo,
          hintText: dica,
          labelStyle: const TextStyle(color: Colors.grey),
          hintStyle: const TextStyle(color: Colors.grey),
          filled: true,
          fillColor: const Color(0xFF2A2A2A),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Color(0xFF00C851), width: 2),
          ),
        ),
        keyboardType: tipoTeclado ?? TextInputType.number,
        inputFormatters: formatadores,
      ),
    );
  }
}

class ListaContato extends StatefulWidget {
  final List<Contato> _contatos = [];

  ListaContato({super.key});

  @override
  State<StatefulWidget> createState() {
    return ListaContatoState();
  }
}

class ListaContatoState extends State<ListaContato> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      appBar: AppBar(
        backgroundColor: const Color(0xFF000000),
        title: const Text(
          'Contatos',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24.0,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF00C851)),
      ),
      body: Container(
        color: const Color(0xFF1A1A1A),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: widget._contatos.length,
          itemBuilder: (context, indice) {
            final contato = widget._contatos[indice];
            return ItemContato(contato);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final Future<Contato?> future = Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return FormularioContato();
              },
            ),
          );
          future.then((contatoRecebido) {
            if (contatoRecebido != null) {
              setState(() {
                widget._contatos.add(contatoRecebido);
              });
            }
          });
        },
        backgroundColor: const Color(0xFF00C851),
        child: const Icon(Icons.add, color: Colors.white, size: 30.0),
      ),
    );
  }
}

class ItemContato extends StatelessWidget {
  final Contato _contato;

  const ItemContato(this._contato, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF00C851).withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.person, size: 30.0, color: Color(0xFF00C851)),
        ),
        title: Text(
          _contato.nome,
          style: const TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              _contato.telefone,
              style: const TextStyle(fontSize: 14.0, color: Colors.grey),
            ),
            Text(
              _contato.email,
              style: const TextStyle(fontSize: 14.0, color: Colors.grey),
            ),
            Text(
              _contato.cpf,
              style: const TextStyle(fontSize: 14.0, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

class Contato {
  final String nome;
  final String endereco;
  final String telefone;
  final String email;
  final String cpf;
  Contato(this.nome, this.endereco, this.telefone, this.email, this.cpf);

  @override
  String toString() {
    return 'Contato{nome: $nome, endereco: $endereco, telefone: $telefone, email: $email, cpf: $cpf}';
  }
}

class FormularioContato extends StatelessWidget {
  final TextEditingController _controladorCampoNome = TextEditingController();
  final TextEditingController _controladorCampoEndereco =
      TextEditingController();
  final TextEditingController _controladorCampoTelefone =
      TextEditingController();
  final TextEditingController _controladorCampoEmail = TextEditingController();
  final TextEditingController _controladorCampoCpf = TextEditingController();

  final MaskTextInputFormatter _cpfFormatter = MaskTextInputFormatter(
    mask: '###.###.###-##',
    filter: {'#': RegExp(r'[0-9]')},
  );

  final MaskTextInputFormatter _telefoneFormatter = MaskTextInputFormatter(
    mask: '(##) #####-####',
    filter: {'#': RegExp(r'[0-9]')},
  );

  FormularioContato({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      appBar: AppBar(
        backgroundColor: const Color(0xFF000000),
        title: const Text(
          'Novo Contato',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24.0,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF00C851)),
      ),
      body: Container(
        color: const Color(0xFF1A1A1A),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Editor(
                controlador: _controladorCampoNome,
                rotulo: "Nome",
                dica: "Digite seu nome",
                icone: const Icon(Icons.person, color: Color(0xFF00C851)),
                tipoTeclado: TextInputType.text,
              ),
              Editor(
                controlador: _controladorCampoEndereco,
                rotulo: "Endereço",
                dica: "Digite seu endereço",
                icone: const Icon(Icons.location_on, color: Color(0xFF00C851)),
                tipoTeclado: TextInputType.text,
              ),
              Editor(
                controlador: _controladorCampoTelefone,
                rotulo: "Telefone",
                dica: "(16) 99999-9999",
                icone: const Icon(Icons.phone, color: Color(0xFF00C851)),
                tipoTeclado: TextInputType.phone,
                formatadores: [_telefoneFormatter],
              ),
              Editor(
                controlador: _controladorCampoEmail,
                rotulo: "Email",
                dica: "Digite seu email",
                icone: const Icon(Icons.email, color: Color(0xFF00C851)),
                tipoTeclado: TextInputType.emailAddress,
              ),
              Editor(
                controlador: _controladorCampoCpf,
                rotulo: "CPF",
                dica: "450.116.608-85",
                icone: const Icon(Icons.badge, color: Color(0xFF00C851)),
                tipoTeclado: TextInputType.number,
                formatadores: [_cpfFormatter],
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  child: const Text(
                    'Salvar Contato',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  onPressed: () {
                    _criarContato(
                      context,
                      _controladorCampoNome,
                      _controladorCampoEndereco,
                      _controladorCampoTelefone,
                      _controladorCampoEmail,
                      _controladorCampoCpf,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _criarContato(
  BuildContext context,
  _controladorCampoNome,
  _controladorCampoEndereco,
  _controladorCampoTelefone,
  _controladorCampoEmail,
  _controladorCampoCpf,
) {
  final String nome = _controladorCampoNome.text;
  final String endereco = _controladorCampoEndereco.text;
  final String telefone = _controladorCampoTelefone.text;
  final String email = _controladorCampoEmail.text;
  final String cpf = _controladorCampoCpf.text;

  if (nome.isNotEmpty &&
      endereco.isNotEmpty &&
      telefone.isNotEmpty &&
      email.isNotEmpty &&
      cpf.isNotEmpty) {
    final contatoCriado = Contato(nome, endereco, telefone, email, cpf);
    Navigator.pop(context, contatoCriado);
  }
}
