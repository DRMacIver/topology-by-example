# Curated-100 Frontier Admission (#650) & Bulk Resolution (#660): Retrospective and Calibration

## Context

PR #650 admitted 4,505 minimal unwitnessed partial assignments of size $\le 3$ over a curated 100-property set (`TBE-OP-6651`–`TBE-OP-11155`), deduplicated via 16-operator closure, Tarjan SCC clustering, and two-sided ZFC-independence filtering. Within hours, PR #660 resolved **1,798** of them in a single Lean submission (1,681 proved, 95 disproved, 14 literature formalizations, 8 independent of ZFC); combined with PRs #661–#664, **2,052 / 4,505 (45.5%)** were resolved immediately, leaving **2,453** open.

This note records what went wrong in the initial difficulty calibration and admission filter, and what future frontier-mining passes should do differently.

## 1. Empirical Audit of Initial Difficulty Ratings

Across PR #660 alone (1,798 / 4,505 = 39.9%):

| Category | Resolved in #660 | Rate | Resolution breakdown |
|---|---:|---:|---|
| **D2** | 189 / 932 | **20.3%** | 173 proved, 13 disproved, 3 lit |
| **D3** | 1,514 / 3,308 | **45.8%** | 1,428 proved, 75 disproved, 10 lit, 1 indep |
| **D4** | 95 / 265 | **35.8%** | **80 proved**, 7 disproved, 1 lit, **7 indep** |
| **Size 2** | 2 / 66 | **3.0%** | — |
| **Size 3** | 1,796 / 4,439 | **40.5%** | — |
| **Tier S / A / B / C** | 3/3 · 68/71 · 696/1021 · 1031/3410 | **100% · 95.8% · 68.2% · 30.2%** | — |

Three clear miscalibrations emerged:

1. **High condensation-DAG impact predicted *easy*, not *hard*, when a property was under-populated.**
   Our initial heuristic rated high-impact SCCs as `D3`/`D4` (and low-impact singletons as `D2`). In reality, high DAG impact on size-3 triples was a proxy for *a single missing textbook space family* sitting upstream of hundreds of gaps. By contrast, **size-2** pairs were genuinely resistant (**3.0%** resolved across #660–#664 vs. **46.2%** for size-3).
2. **One-sided conditional hits were over-rated as `D4` / `Type C (Consistency)`.**
   Of the 265 initial `D4` problems (263 triggered solely by a one-sided conditional witness or refutation), 95 were resolved in #660 — and **80 of those 95 were proved in ZFC** (only 7 were independent). A one-sided conditional witness rules out a ZFC refutation, not a ZFC construction.
3. **Proved vs. disproved asymmetry (1,681 proved vs. 95 disproved).**
   Bulk resolutions are overwhelmingly *existence* constructions (one space satisfies many triples simultaneously), whereas disproofs and size-2 gaps rarely fall in bulk.

## 2. Why So Many Fell in One Fell Swoop

Resolution concentration in PR #660 was extreme:

- **3 rigid-tree constructions** (`TbeOp6651.Tree`: 297, `TbeOp6697.Giant`: 192, `TbeOp6671.Rational`: 178) resolved **667 / 1,798 (37.1%)**.
- **10 modules** resolved **1,081 / 1,798 (60.1%)**; **25 modules** resolved **1,547 / 1,798 (86.0%)**.
- **`rigid` alone** appeared in **937 / 1,798 (52.1%)** of #660's resolutions (clearing **69.9%** of all 1,341 `rigid` problems admitted in #650), followed by `biconnected` (196, 61.8%) and `has-dispersion-point` (174, 56.5%).

Even among the **2,453 remaining** unresolved problems from #650:
- **42** are already `D1` (4 refuted by current `content/theorems/` on `main`, and 38 witnessed by base spaces added in intervening PRs).
- A greedy SAT-consistent single-space profile cover shows that **30 single-space profiles** still cover **1,737 / 2,449 (70.9%)** of the remaining SAT-consistent triples (with individual profiles hitting up to 191 triples at once).

## 3. Lessons for Future Frontier-Mining Passes

1. **Gate on property witness diversity before admitting size-3 triples.**
   At admission time, `rigid` had only **23** positive ZFC base spaces in `content/spaces/` (mostly finite posets and one dendrite/$\beta\mathbb{N}$ family), yet accounted for **30% (1,341 / 4,505)** of the entire admitted batch. If a single property accounts for $>5\%$ of the size-3 frontier or has very few positive/negative base families, treat that as a *missing-witness-diversity* signal: build 2–3 standard constructions for that property first (or admit only its size-2 pairs) before minting hundreds of size-3 triples.
2. **Compute a greedy SAT-consistent single-profile cover alongside operator-SCC clustering.**
   Operator-SCC clustering merges triples that are equivalent under unary/binary operators, but misses **shared-witness redundancy**: a single hypothetical space $X$ with a consistent 100-property profile simultaneously realizes up to $\binom{100}{3}$ distinct SCCs. Running a greedy SAT-consistent profile cover before admission immediately flags when 50–300 distinct SCCs can all be cleared by a single construction.
3. **Close missing cells on existing spaces/families first.**
   Several bulk modules in #660 and #664 (e.g. `SigmaGroup`: 46 resolutions from the existing `CountableSupport` development; `KnasterBetaBouquetExamples`: 22; `Cone over Bing's Example H`) came from evaluating newly included properties (`rigid`, `fixed-point-property`, `biconnected`, `admits-topological-group-structure`, `cw-complex`) on existing spaces or operator combinations rather than genuinely new spaces.
4. **Admit in staged waves.**
   Admit size-2 pairs (only 66 total, ~3% bulk resolution rate) plus a small set of high-leverage hitting-set probes first. Folding each newly contributed construction back into `content/spaces/` wipes out hundreds of downstream size-3 triples before they ever enter `catalogue.json`.

## 4. Recalibration Applied to Remaining #650 Problems

All 2,453 remaining unresolved `Curated100Frontier` problems in `notes/open-problems-survey/catalogue.json` (and `estimate_difficulty` in `tools/frontier_closure.py`) were recalibrated against `DIFFICULTY_DESCRIPTIONS` in `src/topology_by_example/open_problems.py`:

- **D1 (42):** Already refuted by `content/theorems/` (4) or witnessed by a ZFC base space in `content/spaces/` (38) on `main` — routine Lean application.
- **D2 (2,247):** Size-3 frontier triples, including all size-3 triples co-realizable in a single SAT-consistent profile cluster of size $\ge 20$ and non-core size-3 triples.
- **D3 (162):** Unresolved size-2 pairs outside core/conditional obstructions (62), plus core main-68 or one-sided-conditional size-3 triples outside large bulk-realizable clusters (100).
- **D4 (2):** Unresolved size-2 pairs on core main-68 properties (or with one-sided set-theoretic evidence) surviving full 16-operator closure and PRs #660–#664.

---

*This note was written by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.*
