# Environment

## Platform
| Item | Value |
|---|---|
| Environment | staging |
| Base URL | `https://staging.uipath.com` |
| Organization | `internal_agents` — id `9f94ac09-88b2-4823-b0f5-5cdce58b821f` |
| Tenant | `Dev` — id `3ae4efc3-501b-4372-93b9-b2404dcc7c15` |
| Orchestrator folder | `WHO Blood Donation` — key `671ee49e-6a9b-4762-b797-104533e328b4` |
| Storage bucket | `who-blood-donation-docs` — key `6ec32dc3-8c33-4e2e-b86b-fc0321c15e86` |
| Context Grounding index | `WHO Blood Donation` — id `111565b6-87d6-48e5-e811-08decb864b12` |
| Solution | `WHOBloodDonorGuide` — SolutionId `90c6c0a0-c7e2-48f9-8a94-08decdd7b5b0` |
| Agent project id | `e58dfda7-eeef-43ae-9b92-d7d9ce9f4795` |
| Model | `anthropic.claude-sonnet-4-5-20250929-v1:0` |
| Studio Web designer | `https://staging.uipath.com/internal_agents/studio_/designer/40c7af2c-4aca-4331-9d05-25abc67a75e9?solutionId=90c6c0a0-c7e2-48f9-8a94-08decdd7b5b0` |

## Auth
```bash
uip login status --output json          # check
uip login --organization "internal_agents" --tenant "Dev" \
  --authority "https://staging.uipath.com/identity_" --output json   # staging login
```
Never commit `~/.uipath/.auth` or any token. Resource keys/ids above are safe to keep — they are needed to resume.

## Document sources (WHO IRIS, public)
| File | Title | IRIS handle |
|---|---|---|
| who-blood-donor-selection-2012.pdf | Blood Donor Selection: Guidelines on Assessing Donor Suitability for Blood Donation (2012) | 10665/76724 |
| who-donor-counselling-2014.pdf | Blood Donor Counselling: Implementation Guidelines (2014) | 10665/163001 |
| who-phlebotomy-best-practices-2010.pdf | WHO Guidelines on Drawing Blood: Best Practices in Phlebotomy (2010) | 10665/44294 |

## CLI quirks discovered this build
- `uip login status` may falsely report a refresh problem; trust a `Logged in` result.
- The interactive tenant picker cannot be driven non-interactively — always pass `--tenant`.
- Bucket file paths reject `&`, `+`, `%`, `?`. Keep filenames plain.
- `uip context-grounding create --help` is intercepted by the wrapper; the underlying binary at `~/.local/bin/uipath` accepts `--help` for discovering options.
- `uip context-grounding list` returns a top-level JSON array, not the usual `{Result,Code,Data}` envelope.
- `uip solution upload` refuses to overwrite an existing Studio Web solution without `--force` (which wipes SW version history).
- Destructive verbs (`buckets delete`, `solution delete`, `deploy uninstall`) require `--yes`.
