# Finding and replaying consequences

From the repository root with the pinned Lean library built, run

```sh
uv run tools/theory_pipeline.py update
```

Start with `work/theory/summary.md` locally, or download
the `theory-discovery` artifact from Checks. The summary ranks shared missing
facts and prints sufficient conditions that Lean has checked. For instance,
a single compact, separable, perfectly normal, locally connected T₀ space failing
local path connectedness would answer six catalogue questions. The generated
theorem proves the conjunction of their actual Lean statements under those
hypotheses. The existence of such a space is a separate question.

## Request a proof

```sh
uv run tools/theory_pipeline.py prove --from dyadic,radial --want metrizable
uv run tools/theory_pipeline.py prove --solution TBE-OP-5490 --want '~connected'
uv run tools/theory_pipeline.py prove --recipe appert-space --want '~abelian-homeomorphism-group'
uv run tools/theory_pipeline.py prove --recipe 'sum(real-line,real-line)' --want separable
```

Both lists of properties accept comma-separated IDs. Prefix a negative literal
with `~`. The first mode gives an implication on an arbitrary carrier. The
second opens one proved existential and repackages the same carrier. The third
and fourth evaluate an actual space or construction and prove both its profile
and existence. Only recipes accept explicit set-theoretic hypotheses, one
`--assume` per axiom. The proof keeps those hypotheses as binders.

The latest requested proof lives under `work/theory/request/proofs/`.
Use `--output DIR` on either command for an independent workspace. For example,
to recheck a generated file run

```sh
(cd lean && lake env lean -DwarningAsError=true ../work/theory/proofs/Consequences.lean)
```

## Using maps and cardinal inequalities

These examples use the same proof search as the automatic scan.

```sh
uv run tools/theory_pipeline.py prove --from t2,cardinality-less-than-c --want totally-path-disconnected
uv run tools/theory_pipeline.py prove --from functionally-hausdorff,cardinality-less-than-c --want totally-disconnected
uv run tools/theory_pipeline.py prove --from first-countable,cardinality-at-most-c --want weight-at-most-c
uv run tools/theory_pipeline.py prove --from hereditarily-separable --want countable-extent
```

In the first example a path between distinct points would supply a closed
embedding of the unit interval. In the second, a nontrivial connected subset
would supply a continuous surjection onto the interval. The same cardinal
obstruction works in opposite directions. The maps are proved in
[MapConsequences](../lean/TopologyByExample/Theorems/MapConsequences.lean).
For a large closed discrete subset the generator opens the existential and
uses its subtype as the domain. Its cardinal bound and its discrete topology
stay attached to that witness.

The cardinal search follows inequalities through intermediate invariants
without requiring a property ID at each step. It keeps the separation
hypotheses along a path. For a given start and end it discards paths whose
hypotheses include every hypothesis of a path already found. It also
specializes bounds by maxima, powers of two and iterated powers of two at
ℵ₀ and the continuum where the conclusion has a property ID. For example,
the third query uses `weight_le_max_card_character`. The fourth follows
extent ≤ spread ≤ hereditary density and converts the resulting bound
using [the countable extent equivalence](../lean/TopologyByExample/Cardinals/CountableExtent.lean).

The recognized theorem shapes are deliberately limited. An unfamiliar
binder requires an explicit adapter. For a new map, register the witness,
the fixed endpoint facts and the transport law in
[relational.py](../src/topology_by_example/relational.py). A map obtained
only for nonempty targets needs an empty-case proof for each conclusion.

## Reading an update

* `rules.json` lists candidate rules, proof templates, imports, earlier SAT
  entailment, skipped signatures and checked facts about named spaces. The
  latter come from exact matches to generated catalogue propositions, with
  the sign determined by a proof or disproof. Independence, unspecified
  directions and missing assumptions cannot seed unconditional deductions.
* `report.json` separates `impact` relative to the current canonical theory
  from `since_last` relative to the previous successful scan in this workspace.
  `excluded` lists inconsistent assignments, `matches` lists single carriers
  meeting full profiles and `cell_matches` records deductions about particular
  spaces. A sparse goal includes its ambient hypotheses and every bit of an
  unwitnessed candidate. Some have separate conditional treatments.
  Catalogue profiles in `FrontierMined` and `CompactProfiles` are read
  from their own modules. A catalogue profile and the same pattern in a
  study can therefore appear as two goals. A sufficient condition for a
  consistency question does not establish consistency.
* `proofs` and `named_proofs` in the report point to files, declaration names
  and SHA-256 digests. A shared exclusion theorem suffices whenever the
  forbidden assignment is a subset of the goal. Each existential profile
  asserts its conclusions together on one witness. The `unreconstructed`
  section lists leads beyond the proof search. Check for diagnostics and a
  non-null certificate before relying on any individual result.
* `obligations` ranks pairs of one source and one missing signed property by
  how many compatible goals they would cover. Two existential sources may
  denote different spaces even if their known properties agree. A missing
  property can be false. For an existential source, the proposed strengthening
  asks whether *some* witness also has the extra property.
* `add_solution` gives arguments for `tools/gen_study_bundles.py --add-solution`
  when the canonical rules alone support the proof. See the
  [study guide](agents/sparse-studies.md) for regeneration and verification.
  Discovery never writes to the publication layer, creates solution records
  or changes a study by itself.

For example, this query finds obligations shared by a study and the catalogue.

```sh
sqlite3 work/theory/state.sqlite <<'SQL'
SELECT source, property, sign, count(*) AS targets, group_concat(goal)
FROM gap
GROUP BY source, property, sign
HAVING min(goal LIKE 'TBE-OP-%') = 0 AND max(goal LIKE 'TBE-OP-%') = 1
ORDER BY targets DESC, source, property, sign;
SQL
```

## What is checked

1. Lake first checks build freshness with `--no-build`. The existing incremental
   index proposes public canonical signatures. The exporter reads the compiled
   module of each proposed signature. Only the full application at the canonical
   propositions can admit a rule. The parser can miss declarations, in particular
   ones requiring additional hypotheses or a fixed universe.
2. [Cardinal adapters](../src/topology_by_example/harvesting.py) compose
   guarded order paths and specialize recognized bounds at ℵ₀ and the
   continuum. [Map adapters](../src/topology_by_example/relational.py) join
   registered maps, endpoint facts and transfer lemmas. Extend those tables
   to teach the search another construction. Closedness, separation, compactness
   and empty cases must all have evidence where required.
3. Every application is rechecked with Lean warnings as errors and
   `assert_standard_axioms`. Failed batches are split to isolate failures.
   `update --strict` returns a failure if any proposal was rejected. A scratch
   copy supplies checked facts and rules to ordinary construction search.
   The underlying canonical files are unchanged.
4. SAT closes each profile in both signs. Queries are keyed by their full
   assumptions. For an extension, an old satisfying model must satisfy all
   added clauses. Old refutations survive. Removed clauses and changed variable
   maps invalidate reuse. SQLite snapshots carry checksums. The profile join
   and ranking are recomputed. `--audit` compares exclusions and all profile
   coordinates to a fresh solver using the original theory API.
5. Proof reconstruction follows the implication clauses in any direction,
   including contraposition. It emits only used proof steps. Unit propagation
   may miss consequences visible to SAT. For missing profile facts the
   pipeline assumes the opposite sign and tries propagation again. A
   contradiction gives an implication whose premises are reduced to the
   ones needed by the proof. These templates appear in `refutations` and
   must pass Lean before use. Shared sufficient conditions use
   deletion minimization and can depend on the search order. `--limit N`
   bounds how many distinct shared reductions to replay, default eight.

Checks restores only the SAT state, runs discovery after the Lean build,
and uploads the report and proofs. Main pushes save the next snapshot. Clean
runs also perform the cold audit. A cache miss merely makes the scan do more
work. For the original bounded experiments and their historical inputs see
[the experiment log](../notes/composition-experiments.md).
