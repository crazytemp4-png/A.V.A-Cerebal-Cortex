# AVA Architecture

- `main.py`: application entry point
- `core/`: task management and shared services
- `ai/`: NLP/AI integrations
- `voice/`: speech input/output
- `automation/`: scheduled and event-driven jobs
- `plugins/`: optional extensions
- `scripts/`: install, update, backup, restore
- `config/`: local configuration
- `data/`: local application data
- `tests/`: tests

Design principle: autonomous where useful, but destructive/security-sensitive actions require explicit user control.
