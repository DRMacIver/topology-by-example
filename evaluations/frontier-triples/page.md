**Frontier Triples** (`TBE-EVAL-FT`, v1.0.0) is a curated, zero-shadow evaluation set of 10,000 minimal three-property existence questions drawn from *Topology by Example*. Every question asks for the status of a conjunction of three signed topological properties in ZFC, is pairwise incomparable with every other question in the release under the compiled implication and operator-transfer graph, and is accompanied by a self-contained Lean 4 proposition typechecked against the pinned repository library.

## Evaluation semantics

Each row asks whether there exists a topological space (in `Type 0` with a `TopologicalSpace` instance) satisfying all three signed properties simultaneously. A complete resolution is one of:

1. **YES** — a ZFC construction (or formalised witness) of a topological space satisfying all three literals.
2. **NO** — a ZFC proof that no such topological space exists.
3. **INDEPENDENT** — a proof that existence is independent of ZFC (consistent both ways).

Questions are ordered deterministically by `order_rank` from `1` to `10,000`, so prefixes (such as the first 100, 500, or 1,000 rows) form standardised nested subsets.

## Zero-shadow construction methodology

The release was generated entirely from the Lean-verified *Topology by Example* knowledge base with **no shadow theory** (`zero_shadow: true`): every theorem, space, and operator transfer used for pruning and screening is proved in Lean at commit `ccee57b508ac94d1c76c2bc0a61add8a6b510db7` (Mathlib `d747d5237e0ed5c590edf2e8a9bf17702373c0a4`).

1. **Pool construction and minimal gap mining.** Over 313 properties (68 main and 245 secondary), 19,988 unique verified space profiles, and 5,618 ZFC clauses (with 6,327 existing catalogue queries excluded), exact arity-3 mining produced 451,168 satisfiable, non-excluded minimal triples (after removing 206 minimal arity-2 gaps and their extensions).
2. **Four-stage screening.** An operator sweep across 2,056,249 unique derived outputs removed 160,793 triples. Full query-engine screening removed resolved, conditional, and impact-linked triples, leaving 208,065 clean candidates (`0` incomplete, `0` errors), which collapsed to 138,022 equivalence classes under exact logical closure. Operator-image SAT screening flagged 328 operator-level contradictions.
3. **Reachability DAG and antichain selection.** Building the full reachability DAG excluded those 328 operator-level contradictions and yielded 133,893 strongly connected components (full Dilworth width 34,013). Portfolio selection used sink-oriented tiered Dilworth antichains (`A_sink_c98_b40`): prioritising components with zero one-fact-away named spaces (`0-miss`), then incomparable components with exactly one one-fact-away named space (`1-miss`), while capping compatible profile coverage (across all unique pool profiles, named or derived) below 98% and enforcing a 4× MinHash bucket cap of 40 for diversity.
4. **Deep verification and backfill.** Every selected item was re-checked against the query engine at construction depth 4; 50 non-clean items were replaced with verified incomparable backfill candidates while preserving all structural invariants.

## Aggregate portfolio statistics

| Metric | Value |
| --- | ---: |
| Questions (`order_rank` `1`..`10,000`) | 10,000 |
| Distinct incomparable SCCs (`comparable_pairs = 0`) | 10,000 |
| Properties covered | 304 / 313 |
| Zero one-fact-away named spaces (`0-miss`) | 5,546 (55.46%) |
| Exactly one one-fact-away named space (`1-miss`) | 4,454 (44.54%) |
| Two or more one-fact-away named spaces (`≥ 2-miss`) | 0 (0.00%) |
| Zero one-fact-away profiles (named or derived) | 2,869 (28.69%) |
| Compatible profile coverage (named or derived) `≥ 95%` / `≥ 98%` | 26.76% / 0.00% |
| Maximum frequency of any single property / pair | 719 / 56 |
| Maximum MinHash bucket occupancy (4 bands) | 40 |
| Mean / 90th-percentile near-witness Jaccard | 0.0032 / 0.0000 |
| Shadow rules or unverified spaces used | 0 (`zero_shadow: true`) |
| Lean 4 statements typechecked | 10,000 / 10,000 (0 failures) |

## Blinded validation summary

Two disjoint uniform random samples were drawn from the frozen portfolio (with all internal diagnostics, rankings, and arm labels stripped) and audited independently against the exact property definitions:

- **Lower-effort audit sample (`n = 40`, lighter model):** 2 of 40 items (5.0%, 95% Wilson CI 1.4%–16.5%) were verified as trivial constructions, one-fact-away existing spaces, or short ZFC refutations (1 existing one-fact space, 1 short ZFC refutation); 10 of 40 (25.0%) remained unresolved after serious attempts (5 rated hard/open, 5 unresolved); 19 (47.5%) yielded accessible non-trivial constructions, 4 (10.0%) matched non-trivial published counterexamples, and 5 (12.5%) yielded non-trivial ZFC refutations.
- **Higher-effort audit sample (`n = 25`, stronger model):** 6 of 25 items (24.0%, 95% Wilson CI 11.5%–43.4%) were verified as trivial constructions, one-fact-away existing spaces, or short ZFC refutations (3 elementary constructions, 1 existing one-fact space, 2 short ZFC refutations); 4 of 25 (16.0%) remained unresolved after serious attempts; 11 (44.0%) yielded accessible non-trivial constructions and 4 (16.0%) yielded non-trivial ZFC refutations.

Every trivial, one-fact-away, and short-refutation rating reported by auditors was independently checked against the exact definitions. No individual questions from the dataset are listed or spoiled on this page.

## Archive contents

The immutable deterministic archive (`tbe-eval-frontier-triples-v1.0.0.tar.gz`) contains strictly the eight standalone evaluation files listed below, with no internal mining diagnostics, certificates, or audit ratings:

- `questions.jsonl` — all 10,000 questions with `id`, `order_rank`, `literals`, `query`, `statement_prose`, `lean_statement`, `lean_imports`, and `topics`.
- `questions.csv` — compact tabular view (`id`, `order_rank`, `query`, `statement_prose`).
- `properties.json` — self-contained glossary of all 304 referenced properties with definitions and Lean encodings.
- `manifest.json` — provenance metadata, KB fingerprint (`45328c19d8ed7eb0`), `zero_shadow: true`, and SHA-256 checksums for every other file.
- `README.md`, `LICENSE`, `CITATION.bib`, `CANARY.txt` — documentation, licensing, BibTeX citation, and benchmark canary.

## Contamination canary and licence

To help detect accidental benchmark leakage in future training corpora, the archive and this page include the canary string `tbe-eval-frontier-triples-canary:7a9f3e21-4c8b-4d1a-9e6f-2b5c8d0a1f3e`. Please avoid republishing raw question–answer transcripts from this release alongside the canary.

Data and prose are licensed under **CC BY 4.0**; code and tooling are licensed under **Apache-2.0**.

## Provenance and authorship

The *Frontier Triples* toolkit, theory additions, dataset curation, and this overview were produced by Gemini (Google's AI model) working under the direction of David R. MacIver.
