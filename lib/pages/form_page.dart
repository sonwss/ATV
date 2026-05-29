import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/course.dart';
import 'dart:math';

class FormPage extends StatefulWidget {
  final Course? course;

  const FormPage({super.key, this.course});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final _siglaController = TextEditingController();
  final _cargaHorariaController = TextEditingController();

  bool get _isEditing => widget.course != null;

  @override
  void initState() {
    super.initState();
    // Se estiver editando, preenche os campos com os dados atuais
    if (_isEditing) {
      _nomeController.text = widget.course!.nome;
      _siglaController.text = widget.course!.sigla;
      _cargaHorariaController.text =
          widget.course!.cargaHoraria.toString();
    }
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _siglaController.dispose();
    _cargaHorariaController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final course = Course(
      id: _isEditing
          ? widget.course!.id
          : Random().nextInt(999999).toString(),
      nome: _nomeController.text.trim(),
      sigla: _siglaController.text.trim().toUpperCase(),
      cargaHoraria: int.parse(_cargaHorariaController.text.trim()),
    );

    // Retorna o objeto para a ListPage e exibe SnackBar
    Navigator.pop(context, course);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isEditing
            ? 'Curso alterado com sucesso!'
            : 'Curso cadastrado com sucesso!'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Curso' : 'Novo Curso'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nomeController,
                decoration: const InputDecoration(
                  labelText: 'Nome do curso *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.school),
                ),
                textCapitalization: TextCapitalization.words,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'O nome é obrigatório';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _siglaController,
                decoration: const InputDecoration(
                  labelText: 'Sigla *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.label),
                ),
                textCapitalization: TextCapitalization.characters,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(10),
                ],
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'A sigla é obrigatória';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _cargaHorariaController,
                decoration: const InputDecoration(
                  labelText: 'Carga horária (horas) *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.access_time),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'A carga horária é obrigatória';
                  }
                  if (int.tryParse(value) == null || int.parse(value) <= 0) {
                    return 'Informe um valor válido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: _save,
                  icon: const Icon(Icons.save),
                  label: Text(_isEditing ? 'Salvar alterações' : 'Cadastrar'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}