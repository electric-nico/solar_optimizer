# Environnement de conteneur Linux

Ce répertoire contient la configuration Linux uniquement. Il ne modifie ni
`.devcontainer/`, ni les fichiers `requirements_*.txt` à la racine, ni les
scripts partagés. Une seule image Linux est construite à partir de l'image du
`.devcontainer/Dockerfile` et installe les dépendances depuis les fichiers
`requirements_dev.txt` et `requirements_test.txt` à la racine. Home Assistant
et pytest sont lancés dans deux conteneurs distincts créés depuis cette même
image.

Installez Podman (recommandé sous Rocky Linux) ou Docker. Depuis la racine du
dépôt, démarrez le conteneur Home Assistant :

```bash
bash linux-test/run_dev_container.sh
```

Dans un autre terminal, lancez les tests dans un conteneur temporaire :

```bash
bash linux-test/run_tests.sh
```

Pour exécuter un sous-ensemble de tests, passez les arguments à pytest, par
exemple :

```bash
bash linux-test/run_tests.sh tests/test_battery.py
```

Podman est utilisé par défaut. Pour Docker, préfixez la commande avec
`CONTAINER_ENGINE=docker`. Le port Home Assistant est `9123` par défaut et
peut être modifié avec `LINUX_DEV_PORT`.

Le script de démarrage Linux crée le répertoire Python `user-site` avant de
lancer Home Assistant. Les fichiers de dépendances partagés à la racine restent
inchangés ; l'image sélectionne ainsi les versions compatibles avec le
Home Assistant déclaré dans `requirements_dev.txt`.
