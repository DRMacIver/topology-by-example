# Parcel 0: triage of the ledger

Read-only apart from your two output files. No git commands, no Lean builds.

Read `notes/sat-sampling/batch-1/research.md`, `notes/sat-sampling/ledger.jsonl` (one JSON object per
line; `kind` is `theorem`, `space` or `open`) and, as needed, the results files and their `.check.md`
under `notes/sat-sampling/results/` (the ledger `id` is `<results file stem>#<index in its JSON list>`).

Produce `notes/sat-sampling/batch-1/triage.yaml` and a readable `triage.md` summary.

**Spaces** (113 entries). For each, decide which it is and record:

- `recorded: <space-id>` — a space in `content/spaces/` (find the id; check with
  `uv run python -m topology_by_example.remaining <space-id>`), with `missing:` the ledger literals
  our theorems do not already derive for it (compare against the derived row: a literal is missing
  if `remaining` shows the property unsettled; if the derived value *contradicts* the ledger, flag
  it loudly under `conflicts:`);
- `construction: "<expr>"` — an operator expression over recorded spaces in the syntax of
  `remaining --construction` (operators are the files of `content/operators/`: product, sum,
  closed-extension, open-extension, wedge, one-point-compactification, uniform-cone, ...; check the
  expression evaluates), with `missing:` the ledger literals the evaluation leaves unsettled and
  `conflicts:` as above. If a needed argument space is not recorded (e.g. a discrete space of size
  2^c), say which;
- `new: "<short name>"` — a genuinely new construction, with a one-line description and the results
  file section that defines it. Entries that are the same space reached twice get the same name.

**Theorems** (93 entries). Group duplicates and corollaries: a list of distinct statements, each
with the ledger ids it covers, a proposed record id in the style of `content/theorems/` file names,
`hypotheses` and `conclusion` literals in the schema of `content/README.md` ("Theorems"), and
`existing:` the id of a `content/theorems/` record that already states it or implies it, if you find
one (grep; many classical facts may be recorded under another name). Mark corollaries (`follows_from`)
that need no record of their own because recorded implications already chain to them.

**Summary** (`triage.md`): counts; the list of missing (operator, property) pairs across all
constructions, most frequent first (these are the transfer theorems to add); the list of recorded
spaces with their missing values; the list of new constructions; every conflict.

Write the YAML as you go (it is long). Final message: a ten-line summary. End `triage.md` with:
"This note was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it."
