# U-Grand Plan 3: Non-Hausdorff Forcing Offensive & Continuous Uniform-Mass Conjecture Mining

Status: Queued high-leverage $U_{\text{cons}}$ / $U_{\text{ZFC}}$ plan (also supplies the discovery engine for U-Plan 1). Baseline: `e0594b83c`.

## Part A: Activating our 15 formal forcing models on the non-Hausdorff bulk ($U_{\text{cons}}$ + `by_cases`)

### The opportunity
We have already paid the massive foundational cost of formalising **15 countable transitive models of ZFC** in `lean/TopologyByExample/Forcing/` (Gödel's $L \models \diamondsuit_{\mathrm{stat}}$, Cohen, Laver, NSV Souslin-preserving, Baumgartner's $\mathsf{PFA}$ from a supercompact cardinal, etc.) and **17 certified consistency regimes** in [`content/consistency.yaml`](../../content/consistency.yaml).

Yet in the live 312-property snapshot, **nearly 100% of the 2.02-bit $U_{\text{ZFC}} \to U_{\text{cons}}$ drop comes from just 5 cardinal-arithmetic clauses** (`ch`, `~ch`, `gch`, `no-measurable-cardinals`, `continuum-power-aleph-one`), while `pfa`, `diamond-for-stationary-systems`, `miller-principles`, `borel-conjecture`, `oca`, and `martins-axiom-aleph-one` cut **< 0.04 bits combined**—solely because their formalized theorems target `compact & t2` (0.31% of $U$).

Because the blended score averages $\frac{1}{2}\log_2 U_{\text{ZFC}} + \frac{1}{2}\log_2 U_{\text{cons}}$:
- Every conditional exclusion in **any** certified model directly shrinks $U_{\text{cons}}$ (earning 50% credit immediately, and *all* certified models intersect in $U_{\text{cons}}$!).
- Whenever complementary models exclude $A$ and $B$, ZFC case-splitting yields $A \lor B$ unconditionally in $U_{\text{ZFC}}$ as well!

### Concrete forcing & consistency targets on the 98.8% non-Hausdorff bulk
1. **Borel Conjecture / Laver / Miller models on selection games & convergence:**
   - Formalise Miller / Laver / Scheepers / Tall consequences in the Borel-Conjecture / Laver / Miller models for `menger`, `rothberger`, `k-menger`, `k-rothberger`, `omega-menger`, `omega-rothberger`, `omega-choose-groupable`, `countable-fan-tightness`, `countable-strong-fan-tightness`, and `alpha-1..4`—carefully minimizing separation hypotheses (`t1`, `t0`, `r0`, `k1-space`, `lindelof`, `cardinality-at-most-c` / `cardinality-aleph-one`).
   - Note: `miller-principles` already cuts 2.69% (0.039 bits) with only **2 clauses**! Expanding Miller/Laver/BC selection-principle theorems to their natural scope could yield a large direct drop on $U_{\text{cons}}$.
2. **$\mathsf{PFA}$ / $\mathsf{MA}(\aleph_1)$ / $\mathfrak p > \aleph_1$ / $\mathfrak b > \aleph_1$ / $\mathfrak t = \mathfrak c$ on non-Hausdorff spaces:**
   - **$\alpha_1\text{--}\alpha_4$ collapses** (Dow–Steprāns, Nyikos): e.g., Fréchet/sequential/fan-tightness $\alpha_i$ implications under $\mathsf{PFA}$ or $\mathfrak p > \aleph_1$.
   - **Hereditary Lindelöf / separable / countable spread / $D$-space / $S$- and $L$-space obstructions** (Todorcevic's $\mathsf{PFA}$ theorem on $S$-spaces, $\mathsf{MA}(\aleph_1)$ on countable-tightness / $k$-spaces / radial / pseudoradial / $P$-spaces) weakened from $T_3$ to minimal valid separation (`t1`, `r0`, `regular`, `semiregular`, `k1-space`).
3. **$\diamondsuit$ / $\mathsf{CH}$ / $\mathsf{GCH}$ on non-Hausdorff covering & cardinality:**
   - Notice `diamond-for-stationary-systems` currently has only **1 clause** on `all` (0.05%). Systematically check where $\diamondsuit$ / $\mathsf{GCH}$ / $2^{\aleph_1} = \mathfrak c$ tighten `weight-at-most-c`, `density-at-most-c`, `cardinality-at-most-2-to-c`, `collectionwise-hausdorff`, `normal`, `shrinking`, `subparacompact`, `meta-lindelof`, and `weakly-lindelof` without `t2`.
4. **Generalize `by_cases` in [`src/topology_by_example/profile_clauses.py`](../../src/topology_by_example/profile_clauses.py):**
   - Line 558 of `profile_dag.py` currently calls `by_cases(c, theory, "ch")` **only** for `"ch"`.
   - Generalize it to run over **every** axiom that has clauses under both `ax` and `~ax` (e.g., `continuum-power-aleph-one`, `splitting-number-aleph-one`, `bounding-number-aleph-one`, `tower-number-aleph-one`, `continuum-at-least-aleph-omega`, `power-continuum-at-least-aleph-omega`, etc.)—synthesising unconditional ZFC resolvents automatically whenever complementary conditional theorems land!

---

## Part B: Continuous Uniform-Mass Width-3/4/5 Conjecture Engine (replacing max-cube shattering)

### Why replace max-cube shattering?
- Max-dimension cubes (dim 40–42) cover only **~0.02%** of $U_{\text{ZFC}}$.
- Anchored sampling ([`notes/cube-shattering/anchored.md`](../cube-shattering/anchored.md)) ran **once** and cut **0.381 bits (23.2% of $U$)** in just 10 implications, then stopped.
- [`notes/triple-priorities/`](../triple-priorities/README.md) ran once on an older 305-property snapshot (`5fac2c6ac`) and stopped at width 3, whereas [`notes/theorem-families/README.md`](../theorem-families/README.md) showed width-4 implications routinely dominate remaining triples.

### Design of the live mining loop
1. **Fast exact uniform sampler:** Promote the 312-variable extension of [`notes/triple-priorities/sample.cpp`](../triple-priorities/sample.cpp) (generates 25,000 exact uniform models of `zfc.cnf` in ~20s and `cons.cnf` in ~11s).
2. **Multi-width gap mining (widths 2, 3, 4, 5):**
   - Run **both** global anchored-cube itemset mining (largest cubes through uniform draws, `anchors.py` + `itemsets.py`) **and** domain-focused width-3/4/5 witness-free conjunction mining inside the highest-excludability blocks from U-Plan 1 (`alpha-1..4`, local homotopy, $k_1/k_2/k_3$/coherent/well-filtered/selection, `compact-open-homeo-group`/`nontrivial-point-stabilizers`).
   - Screen every candidate against all **11,218** named+compound ZFC spaces *and* the current cube-growing supplier pool (plus conditional witness pools for $U_{\text{cons}}$ candidates).
   - Rank surviving candidates by **exact uniform-mass bit drop** $-\log_2(1 - \text{freq})$ with greedy overlap discounting (and cross-check top hits against `tools/bounds_gain.py implication`).
3. **Closed-loop synergy with $L$:**
   - Every candidate triaged as **true** gets formalised into `content/theorems/` and immediately shrinks $U$.
   - Every candidate triaged as **false** yields a concrete counterexample (often a missing cross-domain product or non-Hausdorff space) that feeds directly into the parallel $L$-pipeline and permanently removes that false lead from future mining runs.

---

This note was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
