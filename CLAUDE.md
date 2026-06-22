# WHO Blood Donor Guideline Agent

## What this project is
A proof-of-concept conversational agent that answers blood-donation questions for blood-service staff and donors, grounded only in WHO guidance. It is a UiPath **low-code conversational agent** (`DonorGuideAgent`) backed by a **Context Grounding index** over three WHO PDFs. It runs on UiPath staging at `https://staging.uipath.com` (org `internal_agents`, tenant `Dev`). The agent is uploaded to Studio Web and answers via the built-in chat panel; an iframe/portal embed through the Conversation Service is the later delivery surface.

This build is the proof-of-pattern for a customer use case (a level-zero Q&A agent for an Epic EHR go-live). ServiceNow help-desk triage is parked as phase two.

## Current state (as of 2026-06-21)
- **Works:** Orchestrator folder, bucket, and Context Grounding index all exist. Index ingestion is `Successful`. Agent validates clean and is uploaded to Studio Web. Retrieval smoke-tested good (scores 0.76–0.81, correct source doc per topic).
- **Not yet done:** no live end-to-end agent run (`uip agent debug`) recorded; no evals written beyond the scaffold defaults; no iframe/portal embed; no `userRole` input attribute (role-awareness is prompt-only today).
- **Phase two (unbuilt):** ServiceNow ticket triage (classify / severity / dedup / KB resolution).

## Scope decisions already made
Do not relitigate these without checking `docs/architecture-decisions.md` first.
1. **Low-code conversational agent**, not coded. It is the recommended path for production conversational use cases.
2. **Q&A only for v1.** No ticket creation, no orchestration.
3. **Role-awareness lives in the system prompt** (behavioral), not as an input-schema field. Promote to a passed-in `userRole` attribute only if SSO-driven role context is needed.
4. **Semantic retrieval**, not DeepRAG, for chat latency.
5. **Three WHO docs** as the curated corpus (selection, counselling, phlebotomy).

## Key environment facts
| Item | Value |
|---|---|
| Environment | staging — `https://staging.uipath.com` |
| Org | `internal_agents` (`9f94ac09-88b2-4823-b0f5-5cdce58b821f`) |
| Tenant | `Dev` (`3ae4efc3-501b-4372-93b9-b2404dcc7c15`) |
| Orchestrator folder | `WHO Blood Donation` (key `671ee49e-6a9b-4762-b797-104533e328b4`) |
| Storage bucket | `who-blood-donation-docs` (key `6ec32dc3-8c33-4e2e-b86b-fc0321c15e86`) |
| Context Grounding index | `WHO Blood Donation` (id `111565b6-87d6-48e5-e811-08decb864b12`, LLMV4, semantic) |
| Solution | `WHOBloodDonorGuide` (SolutionId `90c6c0a0-c7e2-48f9-8a94-08decdd7b5b0`) |
| Agent | `DonorGuideAgent`, low-code conversational, `anthropic.claude-sonnet-4-5-20250929-v1:0` |
| Studio Web | `https://staging.uipath.com/internal_agents/studio_/designer/40c7af2c-4aca-4331-9d05-25abc67a75e9?solutionId=90c6c0a0-c7e2-48f9-8a94-08decdd7b5b0` |

The solution project lives in `WHOBloodDonorGuide/`. Source PDFs are git-ignored; reproduce with `scripts/download-who-docs.sh`.

## How to resume common tasks
```bash
# Auth (interactive; run yourself if not logged in)
uip login status --output json

# Inspect the index + ingestion status
uip context-grounding list --folder-path "WHO Blood Donation" --output json

# Test retrieval directly (no agent run needed)
uip context-grounding search --index-name "WHO Blood Donation" \
  --folder-path "WHO Blood Donation" --query "minimum age to donate blood" --limit 3 --output json

# Validate the agent after edits
uip agent refresh  "WHOBloodDonorGuide/DonorGuideAgent" --output json
uip agent validate "WHOBloodDonorGuide/DonorGuideAgent" --output json

# Re-upload to Studio Web (needs --force; wipes SW version history)
uip solution upload WHOBloodDonorGuide --force --output json

# Run the agent end-to-end (executes for real)
uip agent debug WHOBloodDonorGuide/DonorGuideAgent --inputs '{"messages":[{"role":"user","content":"What is the minimum age to donate?"}]}' --output json
```

## Open items
1. Run a live end-to-end test (`uip agent debug`) and confirm the chat → retrieve → grounded-answer loop.
2. Write a small eval set of real donor/staff questions with expected sources.
3. Decide on the demo delivery surface (Studio Web chat vs. iframe/portal embed via Conversation Service).
4. Decide whether to promote role-awareness to a passed-in `userRole` attribute.
