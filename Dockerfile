FROM python:3.10-slim
# Définir le répertoire de travail dans le conteneur
WORKDIR /app
# Copier les fichiers nécessaires
COPY requirements.txt requirements.txt
# Installer les dépendances
RUN pip install --no-cache-dir -r requirements.txt
# Copier le reste des fichiers
COPY . .
# Exposer le port sur lequel l'app Flask s'exécute
EXPOSE 5000
# Définir la commande de démarrage
CMD ["python", "app.py"]
