<div align="center">

# FastAPI: building REST APIs with Python

_A hands-on workshop where we build a task API._

<img src="docs/icons/python.svg" width="48" height="48" alt="Python" title="Python" />
<img src="docs/icons/fastapi.svg" width="48" height="48" alt="FastAPI" title="FastAPI" />

[![License MIT](docs/icons/license-mit.svg)](LICENSE)

[🇧🇷 Português](README.md) | 🇺🇸 English

</div>

## About

Files used in an introductory **FastAPI** workshop taught by **Davi Reis Furtado** and **Gabriel de Almeida Dias**. The goal is to introduce **REST APIs**, **HTTP**, **JSON** and **FastAPI** in a practical way, by building a task API. All the material is in Portuguese.

It was taught at the 14th Mostra do Conhecimento at IFF Bom Jesus do Itabapoana, in 2026.

![Automatic documentation of the task API, with the endpoints created in the workshop](docs/capa.webp)

## Features

- Class slides in `slides.pptx`.
- Example of consuming a public API.
- Task API to complete during the class, with an answer key.
- Terminal interface to test the API.

## Installation

```bash
git clone https://github.com/davi-furtado/minicurso-fastapi.git
cd minicurso-fastapi
```

### Tools

- Python 3.15 or later
- Visual Studio Code, with the Python extension

### Python libraries

Create a virtual environment with `venv` and activate it:

```bash
python -m venv .venv

# Windows
.venv\Scripts\activate

# Linux or macOS
source .venv/bin/activate
```

With the environment active, install the libraries with `pip`:

```bash
pip install .
```

### With Docker

Instead of the steps above, with [Docker](https://docs.docker.com/get-started/get-docker/) installed, run this in the project folder:

```bash
docker build -t minicurso-fastapi .
docker run --rm -p 8000:8000 minicurso-fastapi
```

This starts the finished version (`gabarito/main.py`) at `http://localhost:8000/docs`. To run yours, in `main.py`:

```bash
docker run --rm -p 8000:8000 -v "${PWD}:/app" -w /app minicurso-fastapi fastapi dev main.py --host 0.0.0.0
```

## Usage

1. Follow the content with the slides and write your API in `main.py`.
2. Run the API with `fastapi dev main.py` and open `http://localhost:8000/docs`.
3. In another terminal, run `python tarefas.py` to use the API.
4. Compare it with the finished version, in `gabarito/main.py`.

## Workshop content

1. What an API is: client, server, request, response and JSON
2. Consuming an external API
3. Getting to know FastAPI
4. CORS and communication with the frontend
5. Creating the first API
6. Route parameters
7. Task CRUD
8. Storing the tasks in JSON
9. HTTP status codes and error handling
10. Automatic documentation, with Swagger UI and ReDoc
11. Testing the API

The full content, with code, is in the [Portuguese README](README.md#conteúdo-do-minicurso).

## Development

The code is formatted with [Ruff](https://docs.astral.sh/ruff/).

### Structure

Generated with [PyleTree](https://github.com/davi-furtado/pyletree) (`pyletree -git -d -n -i "docs/icons/*"`); the comments were added by hand:

```text
minicurso-fastapi/
├── docs/
│   ├── icons/      # images of this README and their links
│   └── capa.webp
├── gabarito/
│   ├── __init__.py
│   └── main.py     # complete API built during the workshop
├── .dockerignore
├── .editorconfig
├── .gitattributes
├── .gitignore
├── Dockerfile      # Docker image
├── en.md
├── exemplo.py      # example of consuming an external API
├── LICENSE
├── main.py         # starting point of the API
├── pyproject.toml  # Python version and project dependencies
├── README.md       # this README in Portuguese
├── slides.pptx     # class slides
├── tarefas.json    # file that stores the tasks
└── tarefas.py      # terminal interface to consume the task API
```

## Release history

There are no published releases yet. Every change is in the [commit history](https://github.com/davi-furtado/minicurso-fastapi/commits/main).

## Contributing

Found a bug or have an idea? Open an [issue](https://github.com/davi-furtado/minicurso-fastapi/issues). To send a change:

1. [Fork](https://github.com/davi-furtado/minicurso-fastapi/fork) the repository.
2. Create a branch: `git checkout -b my-change`.
3. Commit your change: `git commit -m "Describe the change"`.
4. Push the branch: `git push origin my-change`.
5. Open a pull request.

## Authors

- [Davi Reis Furtado](https://github.com/davi-furtado)
- Gabriel de Almeida Dias

## License

Distributed under the MIT license. See the [LICENSE](LICENSE) file.
