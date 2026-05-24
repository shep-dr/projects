# Ollama setup for MailPriority

This guide helps you install and configure Ollama locally so MailPriority can call a local LLM for better action-item generation.

1) Install Ollama

- macOS (Homebrew):

```bash
brew install ollama
```

See official docs: https://ollama.com/docs/get-started

2) Pull a model

Pick a model name (example: `llama2`, `mistral`, or whichever model you have available).

```bash
ollama pull llama2
```

3) Configure environment variables

MailPriority reads `OLAMA_URL` and `OLAMA_MODEL` from the environment. Add these to your shell profile (`~/.zprofile` or `~/.zshrc`):

```bash
export OLAMA_URL=http://127.0.0.1:11434
export OLAMA_MODEL=llama2
```

Reload your shell:

```bash
source ~/.zprofile
```

4) Install Python requirements (inside the project's venv)

```bash
source venv/bin/activate
pip install -r requirements.txt
```

5) Start the MailPriority backend

```bash
source venv/bin/activate
nohup python3 backend/app.py > /tmp/mailpriority-backend.log 2>&1 &
```

6) Test LLM integration

- Open the app and run Analyze. The backend will attempt to call your local Ollama endpoint and generate LLM-derived action items. If the LLM is not configured or fails, the app falls back to heuristic action items.

Troubleshooting

- If MailPriority shows no new action items, check `/tmp/mailpriority-backend.log` for LLM errors or failed HTTP requests.
- Ensure `requests` package is installed in the same Python environment running the backend.
