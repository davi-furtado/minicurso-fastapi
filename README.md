<div align="center">

# FastAPI: construindo APIs REST com Python

_Minicurso prático, com a construção de uma API de tarefas._

<img src="docs/icons/python.svg" width="48" height="48" alt="Python" title="Python" />
<img src="docs/icons/fastapi.svg" width="48" height="48" alt="FastAPI" title="FastAPI" />

[![Licença MIT](docs/icons/licenca-mit.svg)](LICENSE)

🇧🇷 Português | [🇺🇸 English](en.md)

</div>

## Sobre

Este repositório contém os arquivos utilizados no minicurso de introdução ao **FastAPI**, ministrado por **Davi Reis Furtado** e **Gabriel de Almeida Dias**. O objetivo é introduzir os conceitos de **API REST**, **HTTP**, **JSON** e **FastAPI** de forma prática, construindo uma API de tarefas.

Foi dado na XIV Mostra do Conhecimento do IFF Bom Jesus do Itabapoana, em 2026.

![Documentação automática da API de tarefas, com os endpoints criados no minicurso](docs/capa.webp)

## Funcionalidades

- Slides da aula em `slides.pptx`.
- Exemplo de consumo de uma API pública.
- API de tarefas para completar durante a aula, com gabarito.
- Interface de terminal para testar a API.

## Instalação

```bash
git clone https://github.com/davi-furtado/minicurso-fastapi.git
cd minicurso-fastapi
```

### Ferramentas

- Python 3.15 ou superior
- Visual Studio Code

### Extensões para VS Code

- Python

### Bibliotecas Python

- `fastapi[standard]`

Crie um ambiente virtual com o `venv` e ative:

```bash
python -m venv .venv

# Windows
.venv\Scripts\activate

# Linux ou macOS
source .venv/bin/activate
```

Com o ambiente ativo, instale as bibliotecas com o `pip`:

```bash
pip install .
```

### Com Docker

Em vez dos passos acima, com o [Docker](https://docs.docker.com/get-started/get-docker/) instalado, rode na pasta do projeto:

```bash
docker build -t minicurso-fastapi .
docker run --rm -p 8000:8000 minicurso-fastapi
```

Sobe a versão pronta (`gabarito/main.py`) em `http://localhost:8000/docs`. Para rodar a sua, em `main.py`:

```bash
docker run --rm -p 8000:8000 -v "${PWD}:/app" -w /app minicurso-fastapi fastapi dev main.py --host 0.0.0.0
```

## Como usar

1. Acompanhe o conteúdo abaixo com os slides e escreva sua API em `main.py`.
2. Execute a API com `fastapi dev main.py` e abra `http://localhost:8000/docs`.
3. Em outro terminal, rode `python tarefas.py` para usar a API.
4. Compare com a versão pronta, em `gabarito/main.py`.

## Conteúdo do minicurso

### 1. O que é uma API

- O que é uma API
- Como aplicações se comunicam
- Cliente e servidor
- Requisição e resposta
- Endpoints
- URLs
- HTTP
- JSON
- Métodos HTTP

Uma API permite que diferentes sistemas se comuniquem através de regras e formatos definidos.

Um exemplo simples de requisição:

```http
GET /tarefas
```

E uma possível resposta:

```json
[
  {
    "id": 1,
    "titulo": "Estudar FastAPI",
    "concluida": false
  }
]
```

### 2. Consumindo uma API externa

Antes de criar nossa própria API, vamos consumir uma API já existente.

Neste exemplo será utilizada a **BrasilAPI**, consultando informações da tabela FIPE.

Arquivo:

```text
exemplo.py
```

Com esse exemplo podemos observar conceitos importantes:

- Fazer uma requisição HTTP
- Utilizar o método `GET`
- Enviar uma requisição para uma URL
- Receber uma resposta
- Verificar o status HTTP
- Converter uma resposta JSON para Python

Depois de consumir uma API externa, vamos fazer o contrário: **criar nossa própria API utilizando FastAPI**.

### 3. Conhecendo o FastAPI

- O que é FastAPI
- Python e FastAPI
- Criação de uma aplicação
- Servidor de desenvolvimento
- Uvicorn
- Rotas

Uma aplicação mínima:

```python
from fastapi import FastAPI

app = FastAPI()
```

Uma rota:

```python
@app.get("/")
def inicio():
    return {"mensagem": "API funcionando!"}
```

Para executar a aplicação:

```bash
fastapi dev main.py
```

### 4. CORS e comunicação com o frontend

Quando uma API é consumida por uma aplicação web, o navegador possui regras de segurança para requisições entre origens diferentes.

Por exemplo, imagine:

```text
Frontend
localhost:5173
      │
      │ GET /tarefas
      ▼
API
localhost:8000
```

Apesar de estarem no mesmo computador, `localhost:5173` e `localhost:8000` são origens diferentes porque utilizam portas diferentes.

O **CORS (Cross-Origin Resource Sharing)** permite configurar quais origens podem realizar requisições para a API através do navegador.

No FastAPI podemos utilizar o `CORSMiddleware`:

```python
from fastapi.middleware.cors import CORSMiddleware

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)
```

#### `allow_origins`

```python
allow_origins=["*"]
```

O `*` permite requisições vindas de qualquer origem.

Para uma aplicação real, podemos restringir as origens permitidas:

```python
allow_origins=[
    "http://localhost:5173"
]
```

#### `allow_methods`

```python
allow_methods=["*"]
```

Permite todos os métodos HTTP, como:

- `GET`
- `POST`
- `PATCH`
- `DELETE`

#### `allow_headers`

```python
allow_headers=["*"]
```

Permite diferentes cabeçalhos HTTP enviados pelo cliente.

#### `allow_credentials`

```python
allow_credentials=True
```

Permite o uso de credenciais em requisições cross-origin, como cookies.

> **Importante:** CORS não é autenticação. Ele controla quais origens podem realizar requisições através do navegador. Não impede que alguém faça uma requisição diretamente utilizando ferramentas como `curl`, Python ou Postman.

No minicurso, utilizaremos `allow_origins=["*"]` para facilitar os testes. Em aplicações reais, é recomendado definir explicitamente as origens permitidas.

### 5. Criando nossa primeira API

Durante o minicurso será construída uma API de tarefas.

As tarefas serão armazenadas em um arquivo JSON:

```text
tarefas.json
```

Inicialmente podemos criar uma lista vazia:

```python
tarefas = []
```

Depois criaremos nosso primeiro endpoint:

```python
@app.get("/tarefas")
def listar_tarefas():
    return carregar_tarefas()
```

A rota poderá ser acessada através de:

```http
GET /tarefas
```

Se não houver tarefas, a API pode retornar uma lista vazia:

```json
[]
```

Nesse caso, continuamos utilizando `200 OK`, pois a requisição foi processada corretamente e a coleção simplesmente não possui itens.

### 6. Parâmetros de rota

Também podemos receber informações diretamente pela URL.

Exemplo:

```http
GET /tarefas/1
```

No FastAPI:

```python
@app.get("/tarefas/{id}")
def buscar_tarefa(id: int):
    ...
```

O FastAPI utiliza a anotação `int` para entender que o parâmetro `id` deve ser um número inteiro.

### 7. CRUD de tarefas

Depois dos conceitos iniciais, vamos implementar as principais operações da API.

#### Listar tarefas

```http
GET /tarefas
```

```python
@app.get("/tarefas")
def listar_tarefas():
    return carregar_tarefas()
```

#### Buscar uma tarefa

```http
GET /tarefas/{id}
```

```python
@app.get("/tarefas/{id}")
def buscar_tarefa(id: int):
    ...
```

Se a tarefa não existir, retornaremos:

```http
404 Not Found
```

#### Criar uma tarefa

```http
POST /tarefas
```

```python
@app.post("/tarefas", status_code=201)
def criar_tarefa(titulo: str, concluida: bool = False):
    ...
```

Exemplo:

```text
titulo = "Estudar FastAPI"
concluida = false
```

O servidor criará um ID para a nova tarefa e salvará os dados no arquivo `tarefas.json`.

#### Atualizar uma tarefa

```http
PATCH /tarefas/{id}
```

O `PATCH` será utilizado para atualizar parcialmente uma tarefa.

Podemos, por exemplo, alterar somente o status:

```text
PATCH /tarefas/1
```

Ou somente o título.

O endpoint utilizado no projeto será:

```python
@app.patch("/tarefas/{id}")
def atualizar_tarefa(
    id: int,
    titulo: str | None = None,
    concluida: bool | None = None
):
    ...
```

#### Excluir uma tarefa

```http
DELETE /tarefas/{id}
```

```python
@app.delete("/tarefas/{id}", status_code=204)
def excluir_tarefa(id: int):
    ...
```

### 8. Armazenamento das tarefas

Para manter o projeto simples, as tarefas serão armazenadas em um arquivo JSON.

Arquivo:

```text
tarefas.json
```

Para carregar as tarefas:

```python
from json import load

def carregar_tarefas():
    try:
        with open("../tarefas.json", "r") as arquivo:
            return load(arquivo)
    except FileNotFoundError:
        return []
```

Para salvar:

```python
from json import dump

def salvar_tarefas(tarefas):
    with open("../tarefas.json", "w") as arquivo:
        dump(tarefas, arquivo, indent=2, ensure_ascii=False)
```

Assim, as tarefas continuam disponíveis mesmo depois que o servidor for reiniciado.

### 9. Status HTTP e tratamento de erros

Durante a implementação do CRUD serão apresentados alguns dos principais códigos de status HTTP.

- `200` — OK
- `201` — Created
- `204` — No Content
- `404` — Not Found

Para informar que uma tarefa não foi encontrada, utilizaremos `HTTPException`:

```python
from fastapi import HTTPException
```

Exemplo:

```python
raise HTTPException(
    status_code=404,
    detail="Tarefa não encontrada"
)
```

### 10. Documentação automática

Uma das principais características do FastAPI é a geração automática da documentação da API.

Depois de executar o servidor, podemos acessar:

```text
/docs
```

A interface **Swagger UI** permite visualizar e testar os endpoints diretamente pelo navegador.

Também temos:

```text
/redoc
```

que disponibiliza uma segunda interface de documentação.

### 11. Testando a API

Durante o minicurso, os endpoints poderão ser testados através da documentação automática do FastAPI.

Também será disponibilizado o arquivo:

```text
tarefas.py
```

Ele contém uma pequena interface de terminal que consome a API.

Com ele será possível:

- Listar tarefas
- Criar tarefas
- Buscar tarefas
- Atualizar tarefas
- Excluir tarefas

Para executar:

```bash
python tarefas.py
```

A API precisa estar executando em outro terminal.

### 12. O que aprendemos

Ao final do minicurso, teremos visto:

- O que é uma API
- Cliente e servidor
- HTTP
- JSON
- Endpoints
- Métodos HTTP
- Como consumir uma API
- FastAPI
- Rotas
- Parâmetros de rota
- CORS
- CRUD
- `GET`
- `POST`
- `PATCH`
- `DELETE`
- Status HTTP
- Tratamento de erros
- Swagger
- ReDoc
- Armazenamento em JSON

## Próximos passos

Depois de aprender os fundamentos, uma API pode evoluir para projetos maiores utilizando recursos como:

- Banco de dados
- SQLAlchemy
- PostgreSQL
- Autenticação
- JWT
- Docker
- Deploy

Esses assuntos ficam fora do escopo deste minicurso.

## Desenvolvimento

O código é formatado com o [Ruff](https://docs.astral.sh/ruff/).

### Estrutura

Gerada com o [PyleTree](https://github.com/davi-furtado/pyletree) (`pyletree -git -d -n -i "docs/icons/*"`); os comentários foram acrescentados à mão:

```text
minicurso-fastapi/
├── docs/
│   ├── icons/      # imagens deste README e os links delas
│   └── capa.webp
├── gabarito/
│   ├── __init__.py
│   └── main.py     # API completa desenvolvida durante o minicurso
├── .dockerignore
├── .editorconfig
├── .gitattributes
├── .gitignore
├── Dockerfile      # imagem Docker
├── en.md           # este README em inglês
├── exemplo.py      # exemplo de consumo de uma API externa
├── LICENSE
├── main.py         # arquivo para iniciar o desenvolvimento da API
├── pyproject.toml  # versão do Python e dependências do projeto
├── README.md
├── slides.pptx     # slides da aula
├── tarefas.json    # arquivo de armazenamento das tarefas
└── tarefas.py      # interface de terminal para consumir a API de tarefas
```

## Histórico de versões

Ainda não há versões publicadas. Todas as mudanças estão no [histórico de commits](https://github.com/davi-furtado/minicurso-fastapi/commits/main).

## Como contribuir

Encontrou um erro ou tem uma ideia? Abra uma [issue](https://github.com/davi-furtado/minicurso-fastapi/issues). Para enviar uma mudança:

1. Faça um [fork](https://github.com/davi-furtado/minicurso-fastapi/fork) do repositório.
2. Crie um branch: `git checkout -b minha-mudanca`.
3. Faça o commit: `git commit -m "Descreva a mudança"`.
4. Envie o branch: `git push origin minha-mudanca`.
5. Abra um pull request.

## Autores

- [Davi Reis Furtado](https://github.com/davi-furtado)
- Gabriel de Almeida Dias

## Licença

Distribuído sob a licença MIT. Veja o arquivo [LICENSE](LICENSE).
