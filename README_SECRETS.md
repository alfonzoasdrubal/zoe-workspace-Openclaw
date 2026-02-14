# Secrets & API Keys

Store all private tokens inside `secrets/.env` (chmod 600, directory chmod 700).

## Usage

- Format: `KEY=value` per line.
- Examples:
  - `GMAIL_TOKEN=...`
  - `OPENAI_API_KEY=...`
- Never commit or share this file.

## Tips

- When moving workspaces, copy `secrets/.env` separately.
- For scripts, source it via `set -a; . secrets/.env; set +a` or use a dotenv loader.
