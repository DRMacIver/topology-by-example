# U-Grand Plan 1: Non-Hausdorff Convergence, $k$-Spaces, Selection Games & Local Homotopy

Status: Primary recommended $U$-focused plan (ready for `/goal` execution while the parallel cube-growing $L$-pipeline runs). Baseline: `e0594b83c` ($U_{\text{ZFC}} = 2^{62.50}$, $U_{\text{cons}} = 2^{60.48}$, blended gap **23.26 bits**).

## Goal and thesis

Crack **~2 to 4+ bits** off the global upper bound $U$ by systematically completing the **non-Hausdorff** (`t1 & ~t2`: 42.9% of $U$, `t0 & ~t1`: 38.1% of $U$) implication theory of four severely under-axiomatized property blocks that together hold **> 14 conditional fiber bits** in $U_{\text{ZFC}}$ and $U_{\text{cons}}$:

1. **The $\alpha_1\text{--}\alpha_4$ convergence web** (2.47 conditional bits; 2–13 irredundant clauses per property).
2. **Non-Hausdorff $k$-spaces, domain separation & $k$-/$\omega$-selection games** (5.26 conditional bits; `k-lindelof` has 5 clauses, `omega-choose-groupable` 3, `closed-retracts` 4).
3. **The 8-property local-homotopy lattice** (3.55 conditional bits; `lc`, `lc-one`, `locally-simply-connected`, and `weakly-locally-contractible` have only 4 irredundant clauses each).
4. **Non-Hausdorff `compact-open-homeo-group` & `nontrivial-point-stabilizers` obstructions** (90.1% / 70.6% flip-free; 19 and 22 clauses respectively).

Unlike cube-shattering (which chases maximal cubes covering ~0.02% of $U$) or single-hypothesis weakening of $T_2$ theorems (capped at $\le 0.77$ bits), this programme targets entire missing sub-theories directly inside the 81% `t0 & ~t1` + `t1 & ~t2` bulk—and every counterexample uncovered during screening immediately feeds the parallel $L$ pipeline.

---

## Front 1: The $\alpha_1\text{--}\alpha_4$ convergence web (2.47 bits)

### Current state in $U$
- All five properties (`alpha-1`, `alpha-1-5`, `alpha-2`, `alpha-3`, `alpha-4`) have **31–32% flip-freeness** each and only **2 to 13 irredundant clauses** in the entire 312-property theory.
- Huge unscreened mass: `alpha-4 & ~alpha-1` = **64.9%** of $U_{\text{ZFC}}$ (63.6% CONS); `alpha-2 & ~alpha-1` = **33.3% (0.58 bits)** (the #1 unwitnessed pair in the entire catalogue!); `alpha-3 & ~alpha-2` = **16.0% (0.25 bits)**.

### Mathematical targets (check minimal separation hypotheses!)
1. **$\alpha_i$ $\leftrightarrow$ Selection principles & fan tightness** (Scheepers, Bukovský, Sakai, Kočinac, Arhangel'skii):
   - Relationships between `countable-fan-tightness`, `countable-strong-fan-tightness`, `alpha-1..4`, `frechet-urysohn`, `sequential`, `radial`, `pseudoradial`, `pytkeev`, `reznichenko`, `w-space`, and `menger`/`rothberger`/`k-menger`/`omega-menger`/`omega-choose-groupable`.
   - In particular: under what weak separation (`t1`, `r0`, `us`/`unique-sequential-limits`, `kc-space`, `well-filtered`, `coherent`, `k1-space`) do countable strong fan tightness / Fréchet–Urysohn / sequentiality / `first-countable` / `p-space` / `~has-nontrivial-convergent-sequence` force $\alpha_1$, $\alpha_2$, $\alpha_3$, or $\alpha_4$?
   - Check the exact Lean definitions of `alpha-1..4` (`content/properties/alpha-*.md`) for edge cases on non-$T_2$ spaces (multiple limits of a single sequence, constant vs. non-trivial sequences, `unique-sequential-limits`, `t1`, `t0 & ~t1`).
2. **$\alpha_i$ in non-Hausdorff / small-cardinality / domain strata:**
   - Spaces with `~has-nontrivial-convergent-sequence`, `p-space`, `alexandrov`, `scott`, `locally-countable`, `countable-sets-closed`, or `countable` / `cardinality-aleph-one` (note `k1-space & countable-fan-tightness -> countable-strong-fan-tightness` without `kc-space` sits on **5.35%** of $U_{\text{ZFC}}$!).
3. **$\alpha_i$ under forcing axioms (bonus crossover into $U_{\text{cons}}$):**
   - Dow–Steprāns / Nyikos / Scheepers theorems: e.g., under $\mathsf{PFA}$ or $\mathfrak p > \aleph_1$ or $\mathfrak b > \aleph_1$, collapse results between $\alpha_2$/$\alpha_3$/$\alpha_4$ and $\alpha_1$ or Fréchet/fan-tightness on countable-tightness / $k_1$ / $T_1$ spaces.
4. **Honest counterexample screening:**
   - Whenever a candidate $\alpha_i$ implication is *false* (e.g., $\alpha_2 \not\Rightarrow \alpha_1$ in ZFC via Dow/Nogura/Nyikos constructions, or non-Hausdorff $\alpha_i$ separations), record the counterexample cleanly—eliminating false conjectures sharpens the uniform-mass miner and directly supplies missing $\alpha_i$ summands for $L$.

---

## Front 2: Non-Hausdorff $k$-spaces, domain separation & $k$-/$\omega$-selection games (5.26 bits)

### Current state in $U$
- `k1/k2/k3`, `coherent`, `well-filtered`, `quasi-sober`, `semiregular`, `closed-retracts`: **3.22 conditional bits**.
- `k-lindelof`, `k-menger`, `k-rothberger`, `omega-lindelof`, `omega-menger`, `omega-rothberger`, `omega-choose-groupable`, `menger`, `rothberger`: **2.04 conditional bits**.
- Top live mass pockets in $U_{\text{ZFC}}$ (and $U_{\text{cons}}$):
  - `t0 & ~t1 & k1-space`: **27.2%** (31.5% CONS)
  - `t1 & k1-space & ~k2-space`: **14.5%** (12.1% CONS)
  - `k-lindelof & k1-space & ~k2-space`: **14.1%** (14.8% CONS)
  - `t1 & semiregular & ~t2`: **12.0%** (10.0% CONS)
  - `k1-space & k-menger & ~sigma-compact`: **11.3%** (10.8% CONS) *(already flagged as #1 lead in `notes/theorem-families/README.md`!)*
  - `t1 & coherent & well-filtered & ~t2`: **10.5%** (8.7% CONS)
  - `coherent & k-menger & ~sigma-compact`: **9.5%** (8.2% CONS)
  - `t0 & ~t1 & quasi-sober`: **9.1%** (10.0% CONS)
  - `t0 & ~t1 & well-filtered & coherent`: **8.4%** (8.7% CONS)
  - `pseudoradial & k1-space & semiregular & ~k2-space`: **3.5%** (3.8% CONS)
  - `closed-retracts & k2-space & ~k3-space`: **2.5%** (2.1% CONS)

### Mathematical targets
1. **Compact-cover selection games (`k-lindelof`, `k-menger`, `k-rothberger`, `omega-choose-groupable`, `omega-menger`, `omega-lindelof`) in non-Hausdorff spaces:**
   - Settle `k1-space & k-menger -> sigma-compact` (11.3% = **0.173 bits**) and `coherent & k-menger -> sigma-compact` (9.5% = **0.144 bits**), plus their `k-rothberger` / `strategically-k-menger` / `well-filtered` / `lindelof` / `hemicompact` variants.
   - Audit `k-lindelof` (5 clauses) and `omega-choose-groupable` (3 clauses): interactions with `lindelof`, `menger`, `rothberger`, `omega-lindelof`, `omega-menger`, `k1-space`, `k2-space`, `k3-space`, `compact`, `sigma-compact`, `hemicompact`, `baire`, `strongly-choquet`, `countable-tightness`, `countable-fan-tightness`, `frechet-urysohn`, `pseudoradial`, `p-space`.
   - Note: `lindelof & pseudocompact & ~compact` sits on **45.0% of $U_{\text{ZFC}}$** (46.1% CONS) and `cozero-complemented` is **67.1% free** (17 clauses). Check what `lindelof & pseudocompact` plus weak separation (`semiregular`, `closed-retracts`, `functionally-hausdorff`, `coherent`, `well-filtered`, `k1-space`, `ccc`) forces (also connects directly to `tychonoff-reflection` in U-Plan 2).
2. **$k_1 / k_2 / k_3$ + `closed-retracts` + `coherent` + `well-filtered` + `quasi-sober` + `semiregular` on `t1 & ~t2` and `t0 & ~t1`:**
   - Systematically mine width-3 and width-4 gaps inside this 8-property + covering + convergence block.
   - In particular: when do `k1-space`, `coherent`, `well-filtered`, `closed-retracts`, `semiregular`, `pseudoradial`, `sequential`, `countable-tightness`, `submetacompact`, `meta-lindelof`, `d-space`, or `baire` upgrade `k1 -> k2 -> k3`, force `kc-space`/`t2`/`quasi-sober`, or obstruct `nowhere-locally-compact`?
   - Check the non-Hausdorff domain-theory theorems (Hofmann–Mislove, Xi–Lawson, Erné, sober/well-filtered/coherent/core-compact/locally-relatively-compact) for implications that hold without `t0` or without `compact`!

---

## Front 3: The 8-property local-homotopy lattice + non-Hausdorff algebraic topology (3.55 bits)

### Current state in $U$
- `weakly-locally-contractible` (40.4% free, **4 clauses**), `locally-simply-connected` (33.8% free, **4 clauses**), `lc` (33.7% free, **4 clauses**), `lc-one` (33.0% free, **4 clauses**), alongside `semilocally-contractible` (48.4%, 40 cl), `weakly-locally-simply-connected` (45.6%, 41 cl), `semilocally-simply-connected` (25.3%, 112 cl), and `locally-contractible` (6.2%).
- Note: why global homology/$\pi_1$/H-space (7.02 bits) is *not* the main $U$-target—products of CW complexes with contractible non-Hausdorff spaces realise most global algebraic-topology combinations. By contrast, **local** homotopy interacts tightly with point-set local structure!

### Mathematical targets
1. **Complete the exact 8-property local-homotopy implication web** (checking every pair and triple among the 8 properties plus `locally-path-connected`, `locally-connected`, `open-path-components`, `path-connected`, `connected`, `first-countable`, `k1-space`, `k2-space`):
   - Concrete live test hit: `weakly-locally-contractible & locally-path-connected & ~lc` = **10.0% of $U_{\text{ZFC}}$ (0.152 bits)**—check whether true or counterexample (e.g. a space where every point has a contractible neighborhood and open path-connected neighborhoods, yet small open sets don't contract inside larger ones).
   - Check all interactions of `lc`, `lc-one`, `locally-simply-connected`, `locally-contractible`, `weakly-locally-contractible` with:
     - **Specialization-order cones (`t0 & ~t1`, `alexandrov`, `scott`, `noetherian`, `artinian`, `has-focal-point`, `has-generic-point`):** any point with a smallest open neighborhood $U_x$ has a canonical straight-line specialization contraction $H(y, t) = y$ for $t < 1$, $H(y, 1) = x$, making $U_x$ **contractible**! Check which non-$T_1$ hypotheses force local contractibility / `lc` / `locally-simply-connected` / `semilocally-contractible`!
     - **Path-separation & covering:** `locally-injectively-path-connected`, `injectively-path-connected`, `arc-connected`, `has-cut-point`, `has-countable-dispersion-set`, `dim-at-most-one`, `finite-dimensional`, `aspherical`, `h-space`.
2. **Targeted global non-Hausdorff algebraic-topology obstructions (cherry-pick high-mass $U$ wins):**
   - `h-space` (48.9% free, 26 clauses; `h-space & ~connected` = **14.6%**, `h-space & connected & ~path-connected` = **3.7%**): check rational Hopf-algebra / component-structure / local-homotopy-transfer theorems on H-spaces without $T_2$.
   - `dim-at-most-one` / `finite-dimensional` / `has-countable-dispersion-set` + weak separation (`t0`, `t1`, `r0`, `coherent`, `well-filtered`, `k1-space`) forcing `aspherical`, `torsion-free-fundamental-group`, `torsion-free-homology`, `semilocally-simply-connected`, `abelian-fundamental-group`, or `euler-characteristic-zero`.

---

## Front 4: Non-Hausdorff `compact-open-homeo-group` & `nontrivial-point-stabilizers` (inside 5.76 bits)

### Current state in $U$
- `#1` freest property overall: `compact-open-homeo-group` (**90.1% free**, only **19** irredundant clauses!).
- `#13` freest property overall: `nontrivial-point-stabilizers` (**70.6% free**, only **22** irredundant clauses!).

### Mathematical targets
1. **Non-Hausdorff Arens / Dijkstra / discrete-Homeo theorems for `compact-open-homeo-group`:**
   - When is the compact-open topology on $\operatorname{Homeo}(X)$ a topological group without full `compact & t2`? Check: `finite-homeomorphism-group` + weak separation (`t0`? `t1`? `r0`? `t-d`?—verify whether already implied or missing), `locally-compact` / `weakly-locally-compact` / `core-compact` + `locally-connected` + `coherent` / `well-filtered` / `kc-space` / `t1` / `r0`, `alexandrov`, `scott`, `compact-open-basis`, `k1-space` / `k2-space`.
   - Obstructions to `compact-open-homeo-group` under `homogeneous` / `finitely-many-orbits` / `open-orbits` / `nowhere-locally-compact` / `~k1-space`.
2. **Orbit-stabilizer & specialization-order theorems for `nontrivial-point-stabilizers`:**
   - Interactions with `finitely-many-orbits`, `abelian-homeomorphism-group`, `torsion-homeomorphism-group`, `finite-homeomorphism-group`, `countable-homeomorphism-group`, `homeomorphism-fixed-point-property`, `has-cut-point`, `has-isolated-point`, `has-closed-point`, `~t0` (multiple indistinguishable classes), and `t0 & ~t1` (extremal points in the specialization preorder).

---

## Execution protocol (for `/goal` mode)

1. **Build the live Uniform-Mass Gap Miner (`work/` scratch, reusing `sample312`):**
   - Before each batch, draw 25,000 exact uniform models from the current `zfc.cnf` and `cons.cnf` (~20 seconds total).
   - Within each of the four fronts (and across their interfaces), enumerate **width-3, width-4, and width-5** conjunctions that:
     - have **zero** witnesses among all 11,218 named+compound spaces (and optional cube-pool checks),
     - are **SAT-feasible** in the current theory, and
     - maximize **exact uniform-mass bit drop** $-\log_2(1 - \text{hit rate})$ (and greedy marginal gain over already-selected targets).
2. **Mathematics first, triage ruthlessly:**
   - Group top hits into coherent mathematical families (don't prove isolated 5-literal clauses when a 3-literal theorem subsumes 20 of them!).
   - For each family: decide **true (with clean informal proof)** vs. **false (with concrete counterexample)**.
   - Record any discovered counterexamples cleanly (either as lightweight space/value PRs or in a handoff list for the parallel $L$-pipeline, so the miner never re-surfaces the same false lead).
3. **Formalise in coherent themed batches & measure exact `#SAT` gain:**
   - Follow `AGENTS.md` and `docs/agents/lean.md` cold/warm build rules (subject modules under `lean/TopologyByExample/Theorems/`, wire into `content/theorems/`, check with `lake build --wfail`, `lake lint`, `uv run pytest`, `tools/bounds_gain.py implication --joint` or snapshot).
   - Re-run the uniform-mass miner after every merged batch so priorities dynamically track the shrinking $U$.

---

## Execution record (Batches 1–3)

Three verified checkpoint PRs implemented 17 Lean-formalised, lint-clean upper-bound theorems across 8 new leaf modules under `lean/TopologyByExample/Theorems/`, together with a systematic counterexample handoff in [`counterexample-leads.md`](counterexample-leads.md):

1. **Batch 1 (PR #1455, merged):** 7 ZFC theorems across 3 new modules:
   - `LocalSimpleNonNormal.lean`: `weak-hausdorff-dim-at-most-one-lpc-semi-simple-implies-locally-simply-connected`, `unique-sequential-limits-dispersion-lpc-semi-simple-implies-locally-simply-connected`, `r1-dim-at-most-one-lpc-semi-simple-implies-locally-simply-connected`, `r1-dispersion-lpc-semi-simple-implies-locally-simply-connected`.
   - `MinimalSeparationFixed.lean`: `minimal-t0-implies-fixed-point-property`, `minimal-t1-implies-fixed-point-property`.
   - `SlhStabilizers.lean`: `strongly-locally-homogeneous-t1-at-least-three-points-implies-nontrivial-point-stabilizers`.
2. **Batch 2 (PR #1460, merged):** 3 theorems (2 `[pfa, tower-number-continuum]`, 1 ZFC) across 2 new modules (~0.0237 bits $U_{\text{cons}}$ + ~0.0043 bits $U_{\text{ZFC}}$ sampled):
   - `PfaTowerKSpaces.lean`: `pfa-tower-k3-space-countable-tightness-sequential` (no separation axiom; subsumes `weak-hausdorff & k2-space`, `k1-hausdorff & k1-space`, and `locally-hausdorff & k2-space`), `pfa-tower-r1-k2-space-countable-tightness-sequential`.
   - `GDeltaDiagonalKC.lean`: `gdelta-diagonal-kc-implies-strongly-kc` (weakens $T_2$ to KC via Chaber's separation-free theorem).
3. **Batch 3 (PR #3):** 7 theorems (6 ZFC, 1 `ch`) across 3 new modules (~0.0075 bits $U_{\text{ZFC}}$ + ~0.0066 bits $U_{\text{cons}}$ sampled):
   - `StronglyKCCriteria.lean`: `meta-lindelof-gdelta-points-kc-implies-strongly-kc`, `submetacompact-gdelta-points-kc-implies-strongly-kc`, `k1-space-gdelta-points-kc-implies-strongly-kc`, `sigma-locally-finite-network-kc-implies-strongly-kc`.
   - `LocalSimpleExtensions.lean`: `r0-coherent-k2-space-dim-at-most-one-lpc-slsc-implies-lsc`, `locally-hausdorff-countable-dispersion-set-lpc-slsc-implies-lsc`.
   - `CompactGDeltaSequential.lean`: `ch-kc-space-gdelta-points-k1-space-implies-sequential`.

### Key structural finding

Uniform-mass gap mining across all four fronts revealed that the large remaining conditional fiber mass in `alpha-1..4`, `k-lindelof`/`k-menger`, the 8-property local-homotopy lattice, and `compact-open-homeo-group`/`nontrivial-point-stabilizers` is **predominantly a lower-bound ($L$) space-coverage gap rather than missing $U$ theorems**. Almost every high-mass (> 0.03 bit) unwitnessed combination was refuted by explicit constructions—including the universal indiscrete-product weak-base operator, vacuous `CollectionwiseHausdorff` and `Pseudonormal` product operators, $\operatorname{ClosedExtension}(H)$ and $\operatorname{CocountableAt}(C(H), \text{apex})$ for the Hawaiian earring $H$, and `branch-fan` / `cocountable-axis` missing profile entries—all catalogued in [`counterexample-leads.md`](counterexample-leads.md) for the parallel $L$ pipeline. On the $U$ side, the sharpest remaining gains came from lifting compact-Hausdorff convergence theorems to separation-free $k_3$-spaces (`PfaTowerKSpaces`), proving separation-free compactness of countably compact subsets in meta-Lindelöf / submetacompact spaces with $G_\delta$ points (`StronglyKCCriteria`), and transferring local simple connectivity across Kolmogorov quotients and monotone–light factorisations (`LocalSimpleNonNormal`, `LocalSimpleExtensions`).

---

This note was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
