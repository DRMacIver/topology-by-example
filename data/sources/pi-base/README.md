# Source layer: pi-Base (pinned snapshot)

This directory holds a **pinned snapshot of the pi-Base data repository**
(<https://github.com/pi-base/data>, the data behind
<https://topology.pi-base.org>). It is converted into a few YAML files that diff
well. Its bibliography entry is `pi-base` (kind `pi-base`) in
[`../index.yaml`](../index.yaml). The commit, commit date, import date and record
counts are in [`snapshot.yaml`](snapshot.yaml).

## How it differs from the book layers

- **Kind.** The book layer (`steen-seebach-2e`, kind `charts`) is a
  transcription of printed charts. This layer is a database of spaces,
  properties, theorems and asserted traits, each with its proof text. It is
  loaded by `topology_by_example.pibase`, not by the chart loader.
- **Text.** The books are copyrighted and never copied verbatim. pi-Base is
  licensed under CC BY 4.0, so this layer reproduces its text (definitions,
  descriptions, proofs) in full, with attribution (see [`NOTICE.md`](NOTICE.md)).
  That text is the evidence we cite.
- **Status.** Like the book layers, it is a source of *claims with
  provenance*, not facts. It records what pi-Base says at one commit,
  mistakes included, and is never edited by hand. Corrections live in our own
  layers (for example the crosswalk's `upstream_corrections`) or are reported
  upstream.
- **Deduced values.** Upstream stores only asserted traits; the site deduces
  the rest. `topology_by_example.pibase.deduce` reimplements upstream's
  deduction engine (forward chaining over the theorems with contrapositives).

## Files

| File | Contents |
| --- | --- |
| `snapshot.yaml` | repository, commit, commit date, import date, licence, record counts, import notes |
| `properties.yaml` | one record per property: `uid, name, aliases?, refs?, extra?, front_matter_comments?, description` |
| `spaces.yaml` | one record per space: `uid, name, aliases?, counterexamples_id?, ambiguous_construction?, refs?, extra?, front_matter_comments?, description` |
| `theorems.yaml` | one record per theorem: `uid, if, then, refs?, extra?, front_matter_comments?, proof` |
| `traits.yaml` | one record per asserted trait: `space, property, value, refs?, extra?, front_matter_comments?, proof` |
| `LICENSE.md`, `CITATION.cff` | copied verbatim from the repository |
| `NOTICE.md` | attribution and statement of changes (hand-written) |
| `README.md` | this file (hand-written) |

All files except `NOTICE.md` and `README.md` are **generated**.

**Conversion rules** (`tools/import_pibase.py`):
- Records are sorted by id.
- Front matter is parsed with YAML's base loader, so every value stays the
  text written upstream; for example `zb: 0389.54004` stays a string.
- Only typed fields are converted: trait `value`, formula atoms and
  `ambiguous_construction` to booleans, and `counterexamples_id` to an int
  (`null` stays null).
- Formulas keep upstream's form: `{and: [...]}`, `{or: [...]}`, or a single-key
  atom `{P000016: true}`.
- Front-matter fields the importer does not model go under `extra`.
- Front-matter lines carrying YAML comments go verbatim under
  `front_matter_comments`. This captures `# additional_axioms: CH` on S147 and
  S148, and the `# deprecatedBy:` lists on T112, T141 and T154.
- Markdown bodies are verbatim, apart from trimming leading and trailing
  whitespace (as upstream's compiler does).

## Refreshing to a newer commit

```sh
git -C work/pi-base/data pull          # or clone https://github.com/pi-base/data there
uv run tools/import_pibase.py          # rewrites this layer from the checked-out commit
uv run python -m topology_by_example.check --source pi-base
uv run python -m topology_by_example.compare_pibase --write-disagreements   # after reviewing the diff
uv run pytest
```

The clone is treated as untrusted data: the importer only reads files and runs
`git log` to learn the commit. Review the diff of this directory, then of
`data/crosswalks/steen-seebach--pi-base/`. The crosswalk validator flags new
or changed `counterexamples_id`s and removed ids, and the pinned
disagreements show every changed comparison. `uv run tools/import_pibase.py
--check --import-date <date in snapshot.yaml>` verifies that the layer is exactly
what the importer produces from the clone (the data-integrity tests run this
when the clone is at the recorded commit).

## Errata

- **S000123 and S000124, Roy's lattice space and subspace.** Both entries
  identify their spaces with Steen and Seebach's Examples 126 and 127. In the
  description of S000123 the purported neighbourhood of a point on line
  $2n-1$ uses the condition $|m-n|\leq1$. For $n\geq3$ it misses the point
  itself. The carrier also includes line zero, whereas the cited book uses
  positive lines and a neighbourhood on line one meets exactly lines one
  and two. The displayed ideal-point neighbourhoods omit their centre.
  S000124 refers to S000123 for its topology. The two cross-identifications
  follow the explicitly cited book examples. The positive-level construction
  is also given by Tzannes (1994), p. 556.

- **S000105, P000016, compactness of Helly space.** The proof bounds the
  uniform distance from a nonmonotone function to every nondecreasing
  function. This establishes closedness for uniform convergence. For the
  product topology used in the definition, take $s<t$ with $f(s)>f(t)$.
  The cylinder $\{g:g(s)>c>g(t)\}$, for $f(t)<c<f(s)$, is an open
  neighbourhood of $f$ disjoint from Helly space. The asserted compactness
  follows from this product-topology argument.

- **S000137, P000015, perfect normality.** The pinned negative assertion cites
  the book’s General Reference Chart for Example 143. In the stated finite-support
  subspace, the principal evaluations and the sets of vectors with support size
  at most $n$ are closed discrete sets covering the space. Every subset is thus
  F-sigma and G-delta. Together with normality, this proves perfect normality.
  The imported assertion is preserved.

## Upstream contributions

pi-Base's AI policy (CONTRIBUTING.md) requires PRs to disclose AI use, and
closes unedited AI output without review. Reports or fixes we send upstream must
therefore be reviewed and submitted by the project owner personally.
