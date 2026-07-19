# Atividade Docker com Flask

Aplicacao web simples em Python com Flask, executada em um conteiner Docker.

## Rotas

- `GET /`: retorna uma mensagem em JSON informando que a aplicacao esta funcionando em um conteiner Docker.
- `GET /health`: retorna o status de saude da aplicacao.

## Como construir a imagem

```bash
docker build -t atividade-docker .
```

## Como executar o conteiner

```bash
docker run --name atividade-docker-container -p 5000:5000 atividade-docker
```

Depois de iniciar o conteiner, a aplicacao podera ser acessada em:

- `http://localhost:5000`
- `http://localhost:5000/health`

## Como parar e remover o conteiner

```bash
docker stop atividade-docker-container
docker rm atividade-docker-container
```

## Arquivos do projeto

- `app.py`: codigo da aplicacao Flask.
- `requirements.txt`: dependencias Python.
- `Dockerfile`: instrucoes para criar a imagem Docker.
- `.dockerignore`: arquivos ignorados durante o build da imagem.
- `relatorio.md`: relatorio academico da atividade.
