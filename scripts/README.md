# Scripts

## download-who-docs.sh
Reproduces the source corpus for the Context Grounding index. Downloads three public WHO IRIS PDFs into `../who-docs/` (git-ignored to keep the repo lean).

```bash
bash scripts/download-who-docs.sh
```

The index was built from these three files. To re-ingest after re-downloading:

```bash
# Re-upload to the bucket (paths must stay flat, no subfolders)
uip or bucket-files upload 6ec32dc3-8c33-4e2e-b86b-fc0321c15e86 "who-blood-donor-selection-2012.pdf" \
  --folder-path "WHO Blood Donation" --file ./who-docs/who-blood-donor-selection-2012.pdf --output json
# ...repeat for the other two...

# Re-trigger ingestion
uip context-grounding ingest --index-name "WHO Blood Donation" --folder-path "WHO Blood Donation" --output json
```
