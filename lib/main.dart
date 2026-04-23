import 'package:flutter/material.dart';

void main() {
  runApp(const EventoApp());
}

class EventoApp extends StatelessWidget {
  const EventoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cadastro de Evento',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6A1B9A), // roxo mais forte
        ),
      ),
      home: const EventoScreen(),
    );
  }
}

enum TipoIngresso { padrao, vip, estudante }

class EventoScreen extends StatefulWidget {
  const EventoScreen({super.key});

  @override
  State<EventoScreen> createState() => _EventoScreenState();
}

class _EventoScreenState extends State<EventoScreen> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _quantidadeController = TextEditingController();

  TipoIngresso tipoSelecionado = TipoIngresso.padrao;

  bool palestra = false;
  bool workshop = false;
  bool networking = false;

  bool participarGrupo = false;

  double nivelInteresse = 5;

  bool mostrarResumo = false;
  String resumo = '';

  void confirmarInscricao() {
    String tipo = '';

    switch (tipoSelecionado) {
      case TipoIngresso.padrao:
        tipo = 'Padrão';
        break;
      case TipoIngresso.vip:
        tipo = 'VIP';
        break;
      case TipoIngresso.estudante:
        tipo = 'Estudante';
        break;
    }

    List<String> atividades = [];

    if (palestra) atividades.add('Palestras');
    if (workshop) atividades.add('Workshops');
    if (networking) atividades.add('Networking');

    setState(() {
      resumo =
'''
Nome: ${_nomeController.text}
Tipo de ingresso: $tipo
Atividades: ${atividades.isEmpty ? '' : activitiesToText(atividades)}
Participar em grupo: ${participarGrupo ? 'Sim' : 'Não'}
Quantidade de pessoas: ${participarGrupo ? _quantidadeController.text : ''}
Nível de interesse: ${nivelInteresse.toInt()}
''';
      mostrarResumo = true;
    });
  }

  String activitiesToText(List<String> atividades) {
    return atividades.join(', ');
  }

  void voltarFormulario() {
    setState(() {
      mostrarResumo = false;
    });
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _quantidadeController.dispose();
    super.dispose();
  }

  Widget buildHeader() {
    return const Row(
      children: [
        Icon(Icons.event, size: 32),
        SizedBox(width: 10),
        Text(
          'Cadastro de Evento',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: mostrarResumo
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildHeader(),
                    const SizedBox(height: 24),
                    const Text(
                      'Resumo da Inscrição',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      resumo,
                      style: const TextStyle(fontSize: 16, height: 1.4),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: voltarFormulario,
                        child: const Text('Voltar'),
                      ),
                    ),
                  ],
                )
              : SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// HEADER
                      buildHeader(),

                      const SizedBox(height: 30),

                      /// NOME
                      TextField(
                        controller: _nomeController,
                        decoration: const InputDecoration(
                          labelText: 'Nome completo',
                        ),
                      ),

                      const SizedBox(height: 25),

                      /// RADIO BUTTON
                      const Text(
                        'Tipo de ingresso',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      RadioListTile<TipoIngresso>(
                        title: const Text('Padrão'),
                        value: TipoIngresso.padrao,
                        groupValue: tipoSelecionado,
                        onChanged: (value) {
                          setState(() {
                            tipoSelecionado = value!;
                          });
                        },
                      ),

                      RadioListTile<TipoIngresso>(
                        title: const Text('VIP'),
                        value: TipoIngresso.vip,
                        groupValue: tipoSelecionado,
                        onChanged: (value) {
                          setState(() {
                            tipoSelecionado = value!;
                          });
                        },
                      ),

                      RadioListTile<TipoIngresso>(
                        title: const Text('Estudante'),
                        value: TipoIngresso.estudante,
                        groupValue: tipoSelecionado,
                        onChanged: (value) {
                          setState(() {
                            tipoSelecionado = value!;
                          });
                        },
                      ),

                      const SizedBox(height: 20),

                      /// CHECKBOX
                      const Text(
                        'Atividades de interesse',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      CheckboxListTile(
                        title: const Text('Palestras'),
                        value: palestra,
                        onChanged: (value) {
                          setState(() {
                            palestra = value ?? false;
                          });
                        },
                      ),

                      CheckboxListTile(
                        title: const Text('Workshops'),
                        value: workshop,
                        onChanged: (value) {
                          setState(() {
                            workshop = value ?? false;
                          });
                        },
                      ),

                      CheckboxListTile(
                        title: const Text('Networking'),
                        value: networking,
                        onChanged: (value) {
                          setState(() {
                            networking = value ?? false;
                          });
                        },
                      ),

                      const SizedBox(height: 20),

                      /// SWITCH
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Participar em grupo',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Switch(
                            value: participarGrupo,
                            onChanged: (value) {
                              setState(() {
                                participarGrupo = value;
                              });
                            },
                          ),
                        ],
                      ),

                      if (participarGrupo) ...[
                        const SizedBox(height: 10),
                        TextField(
                          controller: _quantidadeController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Quantidade de pessoas',
                          ),
                        ),
                      ],

                      const SizedBox(height: 25),

                      /// SLIDER
                      Text(
                        'Nível de interesse: ${nivelInteresse.toInt()}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),

                      Slider(
                        value: nivelInteresse,
                        min: 0,
                        max: 10,
                        divisions: 10,
                        label: nivelInteresse.toInt().toString(),
                        onChanged: (value) {
                          setState(() {
                            nivelInteresse = value;
                          });
                        },
                      ),

                      const SizedBox(height: 30),

                      /// BOTÃO
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: confirmarInscricao,
                          child: const Text('Confirmar inscrição'),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
