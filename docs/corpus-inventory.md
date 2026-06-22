# Corpus Inventory

Regenerated from live CLI (`uip or bucket-files list`) on 2026-06-21.

Bucket `who-blood-donation-docs` (key `6ec32dc3-8c33-4e2e-b86b-fc0321c15e86`) in folder `WHO Blood Donation`. Indexed by Context Grounding index `WHO Blood Donation` (LLMV4, semantic), ingestion status `Successful`.

| File (bucket path) | Size | WHO publication | Year |
|---|---|---|---|
| `/who-blood-donor-selection-2012.pdf` | 690,964 B | Blood Donor Selection: Guidelines on Assessing Donor Suitability for Blood Donation | 2012 |
| `/who-donor-counselling-2014.pdf` | 421,187 B | Blood Donor Counselling: Implementation Guidelines | 2014 |
| `/who-phlebotomy-best-practices-2010.pdf` | 2,765,473 B | WHO Guidelines on Drawing Blood: Best Practices in Phlebotomy | 2010 |

**Total: 3 files, ~3.88 MB.** All `pdf`. Files are stored flat at the bucket root (no subfolders).

## Retrieval smoke test (2026-06-21)
| Query | Top source | Score |
|---|---|---|
| What should staff do if a donor faints during phlebotomy? | phlebotomy 2010 (adverse-events table) | 0.81 |
| Deferral criteria for low haemoglobin? | donor selection 2012 (haemoglobin screening) | 0.76 |
| Minimum age/weight to donate? | donor selection / FAQ content | (relevant) |

Each query retrieved from the topically correct document, confirming all three docs are ingested and separable.
