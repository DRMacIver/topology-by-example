# Unresolved-Rows Query Engine (`topology_by_example.rows`)

Fast, independence-aware query engine over the candidate rows of every canonical study (dense and
sparse) plus ad-hoc Rust SAT projection and exact projected `#SAT` model counting over arbitrary
sets of canonical properties.

The query engine is implemented in Rust (`rust/tbe-rows/`), exposed to Python via PyO3/maturin
(`topology_by_example._query`), and wrapped in [`topology_by_example.rows`](../src/topology_by_example/rows.py).
It maintains a versioned binary cache in `work/rows-index/snapshot.bin` keyed by a parallel
BLAKE3 fingerprint over `content/`, giving **~200 ms cold CLI responses** and **sub-millisecond
in-process queries**, with automatic invalidation whenever any canonical file changes.

> **For agents:** Always use `topology_by_example.rows` (CLI or Python API) for unresolved-row
> counts, property marginals, pairwise breakdowns, slicing, and gap analysis. **Never** compute
> unresolved counts by reading `manifest.json` (`candidate_count - witness_count` ignores
> independence and conditional resolutions) or by writing bespoke scripts over `content/`.

---

## Resolution Status Taxonomy (First-Class Independence)

Every ZFC-consistent candidate row belongs to **exactly one** of six mutually exclusive primary
resolution statuses:

| Status | Meaning |
| --- | --- |
| `zfc_witness` | Lean-verified ZFC witness (named space, operator recipe, or existential solution). |
| `independent` | Witnessed under a jointly consistent axiom context **and** refuted under a jointly consistent axiom context (both checked via `consistency_covered`). |
| `cond_witness_only` | Witnessed under $\ge 1$ consistent axiom context; no ZFC witness and no opposing conditional refutation. |
| `cond_refuted_only` | Refuted under $\ge 1$ consistent axiom context; no ZFC witness and no opposing conditional witness. |
| `pending` | None of the above, but resolved *pending other rows*: a space with this non-T₀ row exists if and only if a space with one of the T₀ rows in `pending_on` exists. |
| `unresolved` | None of the above. |

`pending` and `unresolved` together make up the `without_checked_resolution` of the study manifests.

### Pending rows

The equivalences come from the T₀ quotient (`src/topology_by_example/pending.py`). A non-T₀ row *r* is
pending when, for every T₀ row *q* that the quotient of a space with row *r* can have, every space with row *q*
has a blow-up (its product with an indiscrete space, or one point replaced by an indiscrete set) with row *r*.
Both directions are SAT queries over Lean-verified transfer theorems, so a new pending row always comes from a new
theorem. Usually there is one such *q*. An empty `pending_on` means that the transfer theorems leave no possible
quotient, so *r* cannot occur at all. T₀ rows are never pending, so there are no circular resolutions.

A theorem on the Kolmogorov quotient also serves the ten blow-ups (products with an indiscrete space, and the
blow-ups of one point): a blow-up of *X* has the same quotient as *X*. `OperatorEngine` derives these transfers
itself, so a property that the quotient determines needs one theorem, not eleven.

The same transfers remove T₀ hypotheses: if no T₀ space has some properties that the quotient preserves, no space
has them. `tools/mine_quotient_exclusions.py` suggests such combinations (`--write` updates
`src/topology_by_example/quotient_exclusions.txt`), and the profile theory uses each line only after deriving it
again from the current theorems. Rerun the tool after adding quotient transfers or implications for T₀ spaces.

A row with a conditional resolution keeps that status. Ad-hoc projections (`project`) do not look for pending rows
and report them as `unresolved`.

Links to researched open problems (`content/problems/`) are tracked as an **orthogonal** metadata
tag (`open_problem`), since a row linked to an open ZFC problem can also have a conditional witness.

### Named Status Presets (`--status` / `study.rows(...)`)

| Preset | Included primary statuses |
| --- | --- |
| `unresolved` (**default**) | `unresolved` only — strictly no ZFC, independent, conditional or pending resolution. |
| `zfc_open` | `unresolved \| cond_witness_only \| cond_refuted_only` — ZFC status unknown, **excluding** proved `independent` rows and `pending` ones. |
| `one_sided` | `cond_witness_only \| cond_refuted_only` — candidates for upgrading to independence or ZFC. |
| `pending` | `pending` only — rows equivalent to T₀ rows. |
| `unwitnessed` | `unresolved \| pending \| cond_refuted_only` — rows with no witness in any model yet. |
| `unrefuted` | `unresolved \| pending \| cond_witness_only` — rows with no refutation in any model yet. |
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
# 1. Full 6-way resolution counts (with independence) across all canonical studies
uv run python -m topology_by_example.rows summary
uv run python -m topology_by_example.rows summary --sparse-only --format md

# 2. Per-property fraction of unresolved rows where each property holds
uv run python -m topology_by_example.rows marginals polish-spaces --sort true_frac
uv run python -m topology_by_example.rows marginals compact-hausdorff --hide-forced --sort entropy

# 3. Pairwise property-assignment breakdown (TT/TF/FT/FF counts, fractions, MI, rare cells, theorem impact)
uv run python -m topology_by_example.rows pairs polish-spaces --sort impact --top 25
uv run python -m topology_by_example.rows pairs other-properties --sort min_cell --max-cell-count 5
uv run python -m topology_by_example.rows pairs compact-hausdorff --with scattered --top 0
uv run python -m topology_by_example.rows pairs polish-spaces --where "connected & ~compact" --only-missing-witness

# 4. Slicing, grouping, deduplicated gaps, greedy theorem covers, and readable row inspection
uv run python -m topology_by_example.rows group-by compact-hausdorff connected,separable
uv run python -m topology_by_example.rows splits polish-spaces --k 2 --metric forced
uv run python -m topology_by_example.rows gaps polish-spaces --max-size 3 --cover --auto
uv run python -m topology_by_example.rows implications other-properties --cover --show-aliases
uv run python -m topology_by_example.rows list homeomorphism-groups --diff --nearest --limit 20

# 5. Gap-lowering search: SAT-simplifying pockets, what-if checks, axiom impact, frontier, super-witnesses, generators
uv run python -m topology_by_example.rows pockets --all --exclude-open-problems --top 25
uv run python -m topology_by_example.rows pockets compact-hausdorff --show-aliases
uv run python -m topology_by_example.rows check compact-hausdorff "completely-normal & ~hereditarily-paracompact"
uv run python -m topology_by_example.rows check --all "completely-normal & ~hereditarily-paracompact"
uv run python -m topology_by_example.rows axioms compact-hausdorff
uv run python -m topology_by_example.rows neighbors non-hausdorff-domain-theory --max-dist 1
uv run python -m topology_by_example.rows witness-targets other-properties --diff --top 10
uv run python -m topology_by_example.rows generators weak-separation --status cond_witness_only --diff

# 6. Unified timeout-bounded Rust witness discovery, near-miss ranking, and recipe evaluation
uv run python -m topology_by_example.rows discover --all --status zfc_open --rounds 2 --timeout-ms 5000 [--apply]
uv run python -m topology_by_example.rows discover other-properties --status "unresolved | cond_refuted_only" --sweep-axioms --sweep-timeout-ms 15000 [--apply]
uv run python -m topology_by_example.rows near-misses --all --max-unknown 2 --per-study 8 --timeout-ms 5000 --top 30
uv run python -m topology_by_example.rows near-misses polish-spaces --max-unknown 1 --include-constructions
uv run python -m topology_by_example.rows near-misses --all --status zfc_open --max-unknown 1 --include-binary --binary-seed-limit 250 --per-study 10
uv run python -m topology_by_example.rows near-misses compact-hausdorff --status cond_refuted_only --max-unknown 1 --sweep-axioms --include-constructions
uv run python -m topology_by_example.rows transfer-gaps --all --max-unknown 1 --binary-seed-limit 200 --top 25
uv run python -m topology_by_example.rows eval other-properties "product(circle-two-origins, compact-uncountable-star)"

# 7. Ad-hoc property sets (Rust SAT projection or exact projected #SAT count)
uv run python -m topology_by_example.rows project --properties t0,t1,t2,regular,normal,compact,connected
uv run python -m topology_by_example.rows project --properties t0,t1,t2,compact,connected,metrizable --count-only
```

### Notable Ergonomic Flags
- `marginals --hide-forced` / `--show-forced`: omit constant properties while summarizing forced constants positive-first in the header (`--show-forced` prints the full untruncated list).
- `pairs --with p1,p2`, `--sort min_cell`, `--max-cell-count N`: filter to pairs touching listed properties, or rank by smallest non-zero non-inherited cell (near-2-clauses); `--top 0` disables truncation.
- `gaps` / `implications`: deduplicate equivalent combinations hitting the exact same row set by default (`--no-dedup` for raw clauses, `--show-aliases` to print equivalent aliases); `--cover` orders by greedy set-cover with `marg` and `cum%`; `--auto` bumps size automatically when empty.
- `list`: shows human-readable `true_props` by default; `--diff` shows only varying literals and prints **newly forced** literals relative to the `--status` baseline when `--where` is used (`--show-forced` for all); `--bits` adds the raw binary pattern; `--nearest [STATUS]` reports Hamming distance, flipped properties, and nearest witness recipe.
- `pockets [<study> | --all]`: finds small 1- and 2-literal pockets whose elimination simplifies the remaining SAT theory (reporting `+vars` newly forced variables, `+2cl` newly zeroed pair cells, `d1` distance-1 ZFC neighbor counts, `open` open-problem counts, and witness safety); supports `--exclude-open-problems`, `--max-size 1|2`, `--max-rows N`, `--sort score|rows|forced|clauses|d1|safe`, and `--show-aliases`.
- `check <study> <expr>` / `check --all <expr>`: what-if impact oracle reporting exact status counts (including `open_pr`), unresolved fraction, `zfc_safe`/`all_witnesses_safe`, and concrete ZFC/conditional counterexample recipes. Ambient study properties evaluate as `true`, so `check --all` matches studies where every referenced property lies in `properties ∪ ambient` (and at least one is non-ambient).
- `axioms <study>`: exact per-axiom-context breakdown (`wit`, `wit_only`, `wit_ind`, `wit_excl`, `ref`, `ref_only`, `ref_ind`, `ref_excl`) with zero double-counting.
- `neighbors <study>`: Hamming-distance histogram to witnesses plus aggregated single-property flips (`F->T` / `T->F`) with concrete witness recipes.
- `witness-targets <study>`: ranks unresolved rows by how many minimal unwitnessed gaps a single space realizing that row closes (with greedy cover by default; `--no-cover` for raw ranking).
- `generators <study>`: bitwise `AND` (product-like, default) or `OR` irreducibility and greedy unlock cover relative to a base witness pool (`--base-status zfc_witness`).
- `discover [<study> | --all]`: `rayon`-parallel, strictly timeout-bounded (`--timeout-ms`, default 5000) Rust witness discovery across all eligible named spaces, existing study witnesses, Lean unary operators (with depth-1 seed expansion), study-diversity-prioritized binary operators, and goal-directed backward search. Use `--status zfc_open` to also upgrade `cond_witness_only` / `cond_refuted_only` rows to ZFC witnesses, `--axioms a1,a2` for a single conditional context, `--sweep-axioms` (bounded by `--sweep-timeout-ms`, default 15000) to sweep all consistency-covered axiom contexts automatically, and `--apply` to verify every hit via `sparse_studies` and write valid witnesses to `witnesses.json` (or `conditional_recipes` when conditional).
- `near-misses [<study> | --all]`: pre-bitpacked, `rayon`-parallel, timeout-bounded (`--timeout-ms`, default 5000) Rust scan for 0-contradiction partial matches (`--max-unknown`, `--include-constructions`, `--include-binary`, `--binary-seed-limit`, `--binary-operators` including `all`, `--axioms`, `--sweep-axioms`, `--group-by-operator`, `--per-study`), evaluating each base space, deduplicated Lean unary construction, and pair, in both orders, of a study-diverse binary shortlist (`product`/`sum` by default) once before bitmask scanning and aggregating by `(recipe, minimal_missing_facts, requires)` and by `(operator, minimal_missing_facts, requires)` (`transfer_gaps`, over every unary construction that matches and, for each binary operator, one recipe for each set of known facts). A match is only not refuted by what is known, and its missing facts may be false. Under `--axioms` or `--sweep-axioms`, `requires` names axioms that suffice for the match and of which none can be left out (the weakest that work: `b=c` rather than `ch`), and a match whose axioms were not worked out in time is left out and reported as a timeout. The shortlist holds 200 seeds by default (`--binary-seed-limit 0` for all); the output gives its size and the number available. Pairs take at most three quarters of the time limit, so the rows are always compared with the candidates found, and a binary recipe is listed only when no named space or unary construction has the same known facts. When the missing fact is the row's only unknown (`raw_unknown_count == 1`), reports `flip` (`flip_status`: the status of the row where that property has the opposite truth value) and prioritizes dual-open / conditional-upgrade lemmas; when a multi-unknown space collapses to 1 missing fact via a one-way implication, labels `flip` as `2 unk` / `3 unk`.
- `transfer-gaps [<study> | --all]`: the same as `near-misses --max-unknown 1 --include-constructions --include-binary --binary-operators all --group-by-operator`. It ranks the facts still unknown for the recipes of each operator by the number of target rows they would give, with dual-open counts and sample recipes. These are open cases, not laws: a general law that gives the fact may be false, or may be in the library already with a hypothesis that is not known for the arguments.
- `eval <study> <recipe>`: evaluates any construction recipe in Rust (~50 µs), reports study status/unknowns/ambient failures, shows Hamming distance and exact property flips to the nearest row in the selected target set, and for incomplete recipes with 1–4 unknowns lists the completions that are not refuted, with their study statuses (`--format json` gives all $2^k$).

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

# 5. Partitioning, deduplicated covers, what-if checks, and frontier analysis
sub.best_splits(k=2, metric="forced")
sub.minimal_gaps(max_size=3, witness_status="witnessed", dedup=True, cover=True, auto_size=True)
sub.candidate_implications(max_premises=2, cover=True)
sub.project_onto(["connected", "homogeneous", "rigid"])
sub.neighbors(ref_status="zfc_witness", max_dist=1)
sub.witness_targets(max_gap_size=3, cover=True)
sub.generators(base_status="zfc_witness", op="and", cover=True)
sub.pockets(max_size=2, max_rows=15, sort="score")
eng.pockets_all(exclude_open_problems=True, top=25)
eng.study("compact-hausdorff").axioms()
eng.check_all("completely-normal & ~hereditarily-paracompact")

# 6. Unified timeout-bounded Rust discovery, near-misses, and recipe eval
from topology_by_example.rows import open_query_engine
qe = open_query_engine()
hits = sub.discover(qe, rounds=2, timeout_ms=5000)
obligs = sub.near_misses(qe, max_unknown=2, timeout_ms=5000)
check = eng.study("other-properties").eval_recipe(qe, "product(real-line, circle)")

# 7. Ad-hoc property set via Rust SAT / #SAT
custom = eng.project(["t0", "t1", "t2", "compact", "connected"], ambient=["t0"])
exact = eng.count_projected(["t0", "t1", "t2", "compact", "connected"])
```

For in-memory `Content` objects (e.g., tests or staged overlays), use `RowEngine.from_content(c)`.

---

This guide was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
