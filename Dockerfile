# Usa uma imagem do Python.
FROM python:3.12-slim

# Define o diretorio de trabalho dentro do conteiner.
WORKDIR /app

# Copia o arquivo de dependencias primeiro para aproveitar cache de build.
COPY requirements.txt .

# Instala as dependencias sem manter cache local do pip.
RUN pip install --no-cache-dir -r requirements.txt

# Copia o codigo da aplicacao para o conteiner.
COPY app.py .

# Informa a porta.
EXPOSE 5000

# Executa a aplicacao.
CMD ["python", "app.py"]
