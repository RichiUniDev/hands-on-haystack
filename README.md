# Hands-on Haystack

Wo die GUI aufhört, fängt Haystack an.

## 1 · Voraussetzungen

- [Docker Engine](https://docs.docker.com/engine/install/)
- [Docker Compose](https://docs.docker.com/compose/install/)
- [VS Code](https://code.visualstudio.com/)
- [VS Code Dev Containers Extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)

## 2 · Devcontainer öffnen

1. Repo klonen und in VS Code öffnen.
2. `STRG+SHIFT+P` → `Dev Containers: Reopen in Container`.
3. Beim ersten Start kopiert VS Code automatisch `.devcontainer/.env.example` nach `.devcontainer/.env` und baut die Container `workshop` und `falkordb`.
4. `notebook.ipynb` öffnen und Zellen von oben nach unten ausführen.

Die FalkorDB-Browser-UI ist unter http://localhost:3000 erreichbar.

## 3 · Auf lokale Inferenz umstellen

Standardmäßig zeigen `OLLAMA_CHAT_HOST` und `OLLAMA_EMBED_HOST` in `.devcontainer/.env` auf eine Remote-Ollama-Instanz. Für lokale CPU-Inferenz:

1. In `.devcontainer/devcontainer.json` den Ollama-Service aktivieren:
   ```jsonc
   "runServices": ["workshop", "falkordb", "ollama"],
   ```
2. In `.devcontainer/.env` beide Hosts auf den lokalen Container umstellen:
   ```env
   OLLAMA_CHAT_HOST=http://ollama:11434
   OLLAMA_EMBED_HOST=http://ollama:11434
   ```
3. Devcontainer rebuilden: `STRG+SHIFT+P` → `Dev Containers: Rebuild Container`.
4. Modelle einmalig in den Ollama-Container ziehen:
   ```bash
   docker exec hands-on-haystack-ollama ollama pull gemma4:e2b
   docker exec hands-on-haystack-ollama ollama pull embeddinggemma
   ```
