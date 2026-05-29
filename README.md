# Cadastro de Cursos — Flutter CRUD

## Tema
Aplicação Flutter para gerenciamento de cursos, com persistência local usando SharedPreferences.

## Classe de negócio: `Course`

A classe `Course` representa um curso com os campos:

| Campo          | Tipo     | Descrição                  |
|----------------|----------|----------------------------|
| `id`           | String   | Identificador único        |
| `nome`         | String   | Nome completo do curso     |
| `sigla`        | String   | Sigla do curso (ex: ADS)   |
| `cargaHoraria` | int      | Total de horas do curso    |

### Métodos de serialização

- **`toJson()`** — converte o objeto `Course` em um `Map<String, dynamic>`, que pode ser serializado para String JSON.
- **`fromJson()`** — construtor que recria um objeto `Course` a partir de um `Map`, usado ao carregar os dados salvos.

## Estrutura do projeto

```
lib/
  models/
    course.dart           # Classe Course com toJson/fromJson
  repositories/
    course_repository.dart # Lógica de persistência com SharedPreferences
  pages/
    list_page.dart        # Tela inicial de listagem
    form_page.dart        # Formulário de cadastro e edição
  main.dart               # Ponto de entrada
```

## Como a lista em memória é sincronizada com o armazenamento local

A cada operação do CRUD, a lista em memória (`_courses`) é atualizada primeiro via `setState`, e em seguida o método `_repository.save(_courses)` é chamado para gravar a lista completa no SharedPreferences em formato JSON. Isso garante que memória e armazenamento local estejam sempre em sincronia:

- **Cadastro** → item adicionado em `_courses` → `save()` chamado
- **Edição** → item substituído em `_courses` → `save()` chamado  
- **Remoção** → item removido de `_courses` → `save()` chamado

Ao abrir o app, o método `_loadCourses()` é chamado no `initState` da `ListPage`, carregando os dados do SharedPreferences de volta para a memória.

## Fluxo do CRUD

1. O app abre na `ListPage`, que carrega os cursos salvos automaticamente.
2. O usuário toca em **+** para cadastrar um novo curso via `FormPage`.
3. O formulário valida os campos obrigatórios antes de salvar.
4. Para **editar**, toca no ícone de lápis — o formulário é aberto com os dados preenchidos.
5. Para **remover**, toca no ícone de lixeira — uma confirmação é exibida antes de apagar.
6. Mensagens de feedback são exibidas via `SnackBar` após cada operação.

## Dependências

- `shared_preferences: ^2.2.2` — persistência local no dispositivo