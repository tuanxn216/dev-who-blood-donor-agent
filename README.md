# dev-who-blood-donor-agent

Proof-of-concept UiPath conversational agent that answers blood-donation questions, grounded in WHO guidelines. Built on UiPath staging (`internal_agents` / `Dev`).

- **Agent:** `DonorGuideAgent` (low-code, conversational, Claude Sonnet 4.5)
- **Knowledge base:** Context Grounding index over three WHO PDFs (donor selection, donor counselling, phlebotomy)
- **Status:** built, validated, uploaded to Studio Web; retrieval verified

Start with [CLAUDE.md](CLAUDE.md) — it carries the full state, environment IDs, and resume commands. Background and decisions are in [`docs/`](docs/). Reproduce the source corpus with `scripts/download-who-docs.sh`.
