# Unresolved-Rows Query Engine (`topology_by_example.rows`)

Fast, independence-aware query engine over the candidate rows of every canonical study (dense and
sparse) plus ad-hoc Rust SAT projection and exact projected `#SAT` model counting over arbitrary
sets of canonical properties.

The query engine is implemented in Rust (`rust/tbe-rows/`), exposed to Python via PyO3/maturin
(`topology_by_example._rows_rs`), and wrapped in [`topology_by_example.rows`](../src/topology_by_example/rows.py).
It maintains a versioned binary cache in `work/rows-index/snapshot.bin` keyed by a parallel
BLAKE3 fingerprint over `content/`, giving **~200 ms cold CLI responses** and **sub-millisecond
in-process queries**, with automatic invalidation whenever any canonical file changes.

> **For agents:** Always use `topology_by_example.rows` (CLI or Python API) for unresolved-row
> counts, property marginals, pairwise breakdowns, slicing, and gap analysis. **Never** compute
> unresolved counts by reading `manifest.json` (`candidate_count - witness_count` ignores
> independence and conditional resolutions) or by writing bespoke scripts over `content/`.

---

## Resolution Status Taxonomy (First-Class Independence)

Every ZFC-consistent candidate row belongs to **exactly one** of five mutually exclusive primary
resolution statuses:

| Status | Meaning |
| --- | --- |
| `zfc_witness` | Lean-verified ZFC witness (named space, operator recipe, or existential solution). |
| `independent` | Witnessed under a jointly consistent axiom context **and** refuted under a jointly consistent axiom context (both checked via `consistency_covered`). |
| `cond_witness_only` | Witnessed under $\ge 1$ consistent axiom context; no ZFC witness and no opposing conditional refutation. |
| `cond_refuted_only` | Refuted under $\ge 1$ consistent axiom context; no ZFC witness and no opposing conditional witness. |
| `unresolved` | No ZFC witness, no conditional witness, and no conditional refutation (`without_checked_resolution`). |

Links to researched open problems (`content/problems/`) are tracked as an **orthogonal** metadata
tag (`open_problem`), since a row linked to an open ZFC problem can also have a conditional witness.

### Named Status Presets (`--status` / `study.rows(...)`)

| Preset | Included primary statuses |
| --- | --- |
| `unresolved` (**default**) | `unresolved` only — strictly no ZFC, independent, or conditional resolution. |
| `zfc_open` | `unresolved \| cond_witness_only \| cond_refuted_only` — ZFC status unknown, **excluding** proved `independent` rows. |
| `one_sided` | `cond_witness_only \| cond_refuted_only` — candidates for upgrading to independence or ZFC. |
| `unwitnessed` | `unresolved \| cond_refuted_only` — rows with no witness in any model yet. |
| `unrefuted` | `unresolved \| cond_witness_only` — rows with no refutation in any model yet. |
| `witnessed` | `zfc_witness \| independent \| cond_witness_only` — all rows witnessed in ZFC or a consistent extension. |
| `resolved` | Everything except `unresolved` (`checked_resolved`). |
| `candidates` | All ZFC-consistent rows. |
| `open_problem` | Rows matched by an open problem in `content/problems/`. |

Boolean combinations of presets are also accepted, e.g. `--status "unresolved | cond_refuted_only"`.

---

## CLI Usage (`uv run python -m topology_by_example.rows`)

All subcommands support `--format table|json|csv|md`, `--status <preset|expr>` (default
`unresolved`), `--where <bool-expr>`, `--refresh`, and `--no-cache`.

```sh
# 1. Full 5-way resolution counts (with independence) across all canonical studies
uv run python -m topology_by_example.rows summary
uv run python -m topology_by_example.rows summary --sparse-only --format md

# 2. Per-property fraction of unresolved rows where each property holds
uv run python -m topology_by_example.rows marginals polish-spaces --sort true_frac
uv run python -m topology_by_example.rows marginals compact-hausdorff --status zfc_open

# 3. Pairwise property-assignment breakdown (TT/TF/FT/FF counts, fractions, MI, theorem impact)
uv run python -m topology_by_example.rows pairs polish-spaces --sort impact --top 25
uv run python -m topology_by_example.rows pairs polish-spaces --where "connected & ~compact" --only-missing-witness

# 4. Slicing, grouping, and search guidance
uv run python -m topology_by_example.rows group-by compact-hausdorff connected,separable
uv run python -m topology_by_example.rows splits polish-spaces --k 2 --metric forced
uv run python -m topology_by_example.rows gaps homeomorphism-groups --max-size 3
uv run python -m topology_by_example.rows implications polish-spaces --max-premises 2
uv run python -m topology_by_example.rows list compact-hausdorff --status independent --limit 20

# 5. Ad-hoc property sets (Rust SAT projection or exact projected #SAT count)
uv run python -m topology_by_example.rows project --properties t0,t1,t2,regular,normal,compact,connected
uv run python -m topology_by_example.rows project --properties t0,t1,t2,compact,connected,metrizable --count-only
```

### Filter DSL (`--where` / `rowset.where(...)`)

Operators (highest to lowest precedence):
- Negation: `~`, `!`, `not`
- Conjunction: `&`, `&&`, `,`, `and`
- Exclusive-or: `^`, `xor`
- Disjunction: `|`, `||`, `or`
- Implication / equivalence: `->` / `=>`, `<->` / `<=>`
- Grouping: `(...)`

Atoms:
- Property IDs: `connected`, `~metrizable`, `first-countable`
- Statuses: `status:unresolved`, `status:independent`, `status:zfc_open`
- Axioms: `axiom:ch`, `axiom:~ch`, `witness_axiom:diamond`, `refute_axiom:pfa`
- Open problems: `open_problem`, `problem:nyikos-problem-1`
- Constants: `true`, `false`, `*`

---

## Python API (`topology_by_example.rows`)

```python
from topology_by_example.rows import open_engine

eng = open_engine()  # uses work/rows-index/snapshot.bin; auto-rebuilds if content/ changed

# 1. Counts for all studies (always showing independence)
for s in eng.summaries():
    print(s["id"], s["candidates"], s["zfc_witness"], s["independent"], s["unresolved"])

# 2. Fluent slicing over a study's unresolved rows
u = eng.study("polish-spaces").unresolved()
sub = u.where("connected & ~compact & ~finite")

# 3. Per-property fractions & forced properties
for m in sub.marginals(sort="true_frac"):
    print(f"{m['property']:30s} {m['true_count']:4d}/{m['total']} ({m['true_frac']:.1%})")
print("Forced:", sub.forced_literals())

# 4. Pairwise breakdown & theorem impact
for p in sub.pairs(sort="impact", top=15):
    print(p["prop_a"], p["prop_b"], p["tt"], p["tf"], p["ft"], p["ff"], p["max_missing_witness_count"])

# 5. Partitioning, gaps, and ad-hoc projections
sub.best_splits(k=2, metric="forced")
sub.minimal_gaps(max_size=3, witness_status="witnessed")
sub.candidate_implications(max_premises=2)
sub.project_onto(["connected", "homogeneous", "rigid"])

# 6. Ad-hoc property set via Rust SAT / #SAT
custom = eng.project(["t0", "t1", "t2", "compact", "connected"], ambient=["t0"])
exact = eng.count_projected(["t0", "t1", "t2", "compact", "connected"])
```

For in-memory `Content` objects (e.g., tests or staged overlays), use `RowEngine.from_content(c)`.

---

This guide was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
