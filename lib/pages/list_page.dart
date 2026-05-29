import 'package:flutter/material.dart';
import '../models/course.dart';
import '../repositories/course_repository.dart';
import 'form_page.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  final CourseRepository _repository = CourseRepository();
  List<Course> _courses = [];

  @override
  void initState() {
    super.initState();
    _loadCourses();
  }

  // Carrega os cursos do repositório ao abrir a tela
  Future<void> _loadCourses() async {
    final courses = await _repository.load();
    setState(() {
      _courses = courses;
    });
  }

  // Remove um curso após confirmação
  Future<void> _deleteCourse(int index) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar remoção'),
        content: Text(
            'Deseja remover o curso "${_courses[index].nome}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Remover', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      setState(() {
        _courses.removeAt(index);
      });
      // Sincroniza a lista em memória com o armazenamento local
      await _repository.save(_courses);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Curso removido com sucesso!')),
        );
      }
    }
  }

  // Navega para o formulário de cadastro ou edição
  Future<void> _openForm({Course? course, int? index}) async {
    final result = await Navigator.push<Course>(
      context,
      MaterialPageRoute(
        builder: (_) => FormPage(course: course),
      ),
    );

    if (result != null) {
      setState(() {
        if (index != null) {
          _courses[index] = result; // edição
        } else {
          _courses.add(result); // cadastro
        }
      });
      // Sincroniza a lista em memória com o armazenamento local
      await _repository.save(_courses);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cursos'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: _courses.isEmpty
          ? const Center(
              child: Text(
                'Nenhum curso cadastrado.\nToque em + para adicionar.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: _courses.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final course = _courses[index];
                return Card(
                  elevation: 2,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.indigo,
                      child: Text(
                        course.sigla.length >= 2
                            ? course.sigla.substring(0, 2)
                            : course.sigla,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 12),
                      ),
                    ),
                    title: Text(course.nome,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                        'Sigla: ${course.sigla} | Carga horária: ${course.cargaHoraria}h'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.indigo),
                          onPressed: () =>
                              _openForm(course: course, index: index),
                          tooltip: 'Editar',
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteCourse(index),
                          tooltip: 'Remover',
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        tooltip: 'Novo curso',
        child: const Icon(Icons.add),
      ),
    );
  }
}