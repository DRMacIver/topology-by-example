# Combinatorial bounds: anatomical audit and grand-plan portfolio (`e0594b83c`)

Status: Active strategic audit and grand-plan portfolio recorded on 2026-12-21 against `main` at `e0594b83c` (2026-12-21 10:40 UTC).

This directory records a full quantitative x-ray of the remaining **23.26-bit** combinatorial bounds gap across the 312 canonical properties, diagnoses why current incremental pipelines are hitting diminishing returns, and documents a portfolio of ambitious **upper-bound ($U$)** and **lower-bound ($L$)** grand plans.

## Portfolio at a glance

| Plan | Focus | Primary target | Est. impact | Document |
|---|---|---|---|---|
| **U-Plan 1** *(recommended first while parallel $L$ cube-growing cooks)* | $U$ (+ $L$ side-witnesses) | Non-Hausdorff $\alpha_1\text{--}\alpha_4$, $k$-spaces/coherence/selection games, 8-prop local-homotopy lattice, compact-open/stabilizer obstructions | **~2–4+ bits** off $U$ | [u-plan-1-non-hausdorff-convergence-k-selection-local-homotopy.md](u-plan-1-non-hausdorff-convergence-k-selection-local-homotopy.md) |
| **U-Plan 2** | $U$ (+ permanent compounding engine) | Canonical total reflection/coreflection functors (`tychonoff-reflection`, `k-ification`, `semiregularization`, full open-lattice/homotopy `kolmogorov-quotient`) + automated backward projection | **~1.5–3.5+ bits** off $U$ | [u-plan-2-reflections-coreflections-backward-projection.md](u-plan-2-reflections-coreflections-backward-projection.md) |
| **U-Plan 3** | $U_{\text{cons}}$ & $U_{\text{ZFC}}$ | Non-Hausdorff forcing offensive across our 15 formal models + generalized `by_cases` ZFC synthesis + continuous uniform-mass width-3/4/5 miner | **~1.5–3.5 bits** (fast blended gain) | [u-plan-3-non-hausdorff-forcing-and-mass-mining.md](u-plan-3-non-hausdorff-forcing-and-mass-mining.md) |
| **L-Plans (1–3)** *(queued for when parallel cube-growing stalls)* | $L$ (+ `?`-tax sweep) | Homeomorphism-group factorization & rigid Euler correction; 10 missing local `sum` transfers; connected product/wedge semilattice + disjoint-strata counter; AlgTop × non-Hausdorff product bank & `?`-tax sweep; multi-regime $L_{\text{cons}}$ | **~6–11+ bits** on $L$ | [l-plans-architecture-and-algebraic-topology.md](l-plans-architecture-and-algebraic-topology.md) |

---

## 1. Baseline snapshot (`2026-12-21-1008-dbfad2f41`, `e0594b83c`)

From [`data/bounds-history/snapshots.yaml`](../../data/bounds-history/snapshots.yaml):

| Scope | Props | $U_{\text{ZFC}}$ | $U_{\text{cons}}$ | $U_{\text{ZFC,red}}$ | $L_{\text{ZFC}}$ | $L_{\text{cons}}$ | Blended gap | ZFC gap |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| **`all`** | 312 | $6.509 \times 10^{18}$ ($2^{62.50}$) | $1.603 \times 10^{18}$ ($2^{60.48}$) | $6.509 \times 10^{18}$ (0 collapsed) | $2.810 \times 10^{11}$ ($2^{38.03}$) | $3.678 \times 10^{11}$ ($2^{38.42}$) | **23.2605 bits** | **24.4655 bits** |
| **`main`** | 68 | $7,247,531$ ($2^{22.79}$) | $6,350,572$ | $6,274,552$ (972,979 collapsed) | $262,158$ ($2^{18.00}$) | $262,158$ | **4.4745 bits** | **4.5810 bits** |

Library scale at this revision: **312** canonical properties, **27,435** ZFC CNF clauses (**2,725** irredundant; **1,368** of width $\le 3$), **12** conditional axiom contexts (**2,499** irredundant clauses in the combined consistency CNF), **2,842** named spaces (**2,701** ZFC), **11,218** named + compound ZFC space rows, and **106** operators.

### Why recent incremental progress is plateauing
- **Upper bound ($U$):** Flat at $2^{62.50}$ / $2^{60.48}$ from 2026-12-20 13:51 UTC through 2026-12-21 10:08 UTC. Cube-shattering ([`notes/cube-shattering/README.md`](../cube-shattering/README.md)) targets maximal strong cubes (dimension 40–42), whose union is ~0.02% of $U$, and `discover_symbolic_reductions` collapses **0** rows on `all`.
- **Lower bound ($L$):** Steady incremental cube-growing (`cube27` → `wings32`, [`notes/full-cubes/growth.md`](../full-cubes/growth.md)) moved $L_{\text{ZFC}}$ from $2^{36.99}$ to $2^{38.03}$ (+1.04 bits) across ~15 PRs, with individual PRs now yielding 0.001–0.10 bits inside the disconnected `finite_sums.py` architecture.

---

## 2. Exact uniform-sampling anatomy (25,000 draws each from $U_{\text{ZFC}}$ and $U_{\text{cons}}$)

All measurements below were obtained by extending [`notes/triple-priorities/sample.cpp`](../triple-priorities/sample.cpp) to 312 variables, compiling the width-$\le 3$ counting circuit, and rejection-sampling 25,000 exact uniform models from the simplified ZFC CNF and 25,000 from the combined conditional CNF (plus targeted exact local model counting for fiber sizes).

### 2.1 Separation and connectedness strata

**98.83% of $U_{\text{ZFC}}$ (99.20% of $U_{\text{cons}}$) is non-Hausdorff (`~t2`), and 72.25% is connected:**

| Stratum | $U_{\text{ZFC}}$ share ($\log_2$) | $U_{\text{cons}}$ share ($\log_2$) | Named ZFC spaces (2,701) | Named + compound (11,218) |
|---|---:|---:|---:|---:|
| `~t0` | **17.81%** ($2^{60.01}$) | **20.76%** ($2^{58.21}$) | 2.5% (67) | 16.8% (1,890) |
| `  r0 & ~t0` | 3.62% ($2^{57.71}$) | 4.42% ($2^{55.97}$) | — | — |
| `  ~r0 & ~t0` | 14.19% ($2^{59.68}$) | 16.34% ($2^{57.86}$) | — | — |
| `t0 & ~t1` | **38.07%** ($2^{61.10}$) | **42.70%** ($2^{59.25}$) | 17.7% (478) | 28.9% (3,242) |
| `t1 & ~t2` | **42.94%** ($2^{61.28}$) | **35.75%** ($2^{58.99}$) | 18.2% (492) | 15.1% (1,690) |
| `t2` (all combined) | **1.17%** ($2^{56.08}$) | **0.80%** ($2^{53.50}$) | **57.2%** (1,546) | **38.1%** (4,278) |
| `  t2 & ~regular` | 0.71% ($2^{55.36}$) | 0.52% ($2^{52.89}$) | — | — |
| `  regular & ~tychonoff` | 0.26% ($2^{53.91}$) | 0.19% ($2^{51.42}$) | — | — |
| `  tychonoff & ~normal` | 0.13% ($2^{52.89}$) | 0.07% ($2^{49.95}$) | — | — |
| `  normal & t2` | 0.14% ($2^{53.02}$) | 0.08% ($2^{50.11}$) | — | — |
| `connected` | **72.25%** ($2^{62.03}$) | **71.48%** | 55.3% (1,493) | 48.9% (5,488) |
| `  path-connected` | **65.32%** | **64.44%** | — | — |
| `  connected & ~path-connected` | 6.93% | 7.04% | — | — |
| `~connected` | **27.75%** ($2^{60.65}$) | **28.52%** | 40.0% (1,079) | 49.9% (5,600) |
| `compact` | 0.31% | 0.31% | — | — |
| `lindelof` | **71.71%** | **74.75%** | — | — |
| `pseudocompact` | **60.38%** | **59.79%** | — | — |
| `menger` | **56.58%** | **59.85%** | — | — |

The top joint "shapes" in $U_{\text{ZFC}}$ (by separation, connectedness, Lindelöfness, $k_1$) are:
1. `('t1 & ~t2', 'path-connected', 'lindelof', 'k1')`: **12.95%**
2. `('t0 & ~t1', 'path-connected', 'lindelof', 'k1')`: **12.93%**
3. `('t1 & ~t2', 'path-connected', 'lindelof', '~k1')`: **9.22%**
4. `('t1 & ~t2', 'path-connected', 'non-lindelof', 'k1')`: **5.97%**
5. `('~t0', 'path-connected', 'lindelof', 'k1')`: **5.60%**

### 2.2 Three-chunk decomposition of the 24.47-bit ZFC gap

Of the 312 properties, **227** have verified `AND`/`OR` `sum` laws (`semilattice_keep`), **7** receive special split/refinement handling in [`src/topology_by_example/finite_sums.py`](../../src/topology_by_example/finite_sums.py) (`homeomorphism-fixed-point-property`, `euler-characteristic-zero`, `finitely-many-orbits`, `compact-open-homeo-group`, `finite-homeomorphism-group`, `countable-homeomorphism-group`, `torsion-homeomorphism-group`), and **78** are completely uncounted by `finite_sums.py`.

Exact fiber counting over 1,500 uniform draws gives:

| Projection $S$ | Projected $U_{\text{ZFC}}$ (est.) | Hidden fiber log-ratio | Fiber $\log_2$ (mean / med / p90 / max) | Projected $U_{\text{cons}}$ (est.) |
|---|---:|---:|---:|---:|
| **227 `sum`-law props** | $2^{52.11}$ | **10.38 bits** | 13.17 / 13.30 / 16.69 / 19.51 | $2^{50.55}$ (fiber 9.93 bits) |
| **234 currently counted props** | $2^{56.94}$ | **5.56 bits** | 7.86 / 7.87 / 11.34 / 14.67 | $2^{55.38}$ (fiber 5.09 bits) |
| **All 312 props** | $2^{62.50}$ | 0 | 0 | $2^{60.48}$ |

This splits the 24.47-bit ZFC gap cleanly into:
- **Chunk A (~5.56 bits exact log-ratio):** Lives entirely in the **78 uncounted properties** invisible to `finite_sums.py`.
- **Chunk B (~4.83 bits in $U$ vs. ~1.5 bits realised in $L$):** Lives in the **7 partially counted symmetry/Euler splits**, which `finite_sums.py` currently layers non-adaptively or under narrow guards.
- **Chunk C (~14–15 bits inside the 227 sum-law properties: $2^{52.11}$ vs. ~$2^{37}$):** Driven by both genuine non-Hausdorff upper-bound slack and a severe `?`-tax across our 11,218 spaces (see [L-plans](l-plans-architecture-and-algebraic-topology.md)).

### 2.3 Conditional fiber entropy by domain and sub-block

Mean $\log_2$ exact fiber size of each domain holding all other properties fixed (800 uniform draws per domain; 500 per sub-block):

| Domain (all 312 partitioned) | Props (unc.) | ZFC fiber bits | CONS fiber bits | Sum of flip-freeness (ZFC) |
|---|---:|---:|---:|---:|
| `algebraic-topology-homotopy` | 35 (16) | **11.22** | **11.27** | 9.00 |
| `compactness-covering-domains` | 53 (4) | **8.47** | **8.45** | 6.30 |
| `cardinals-countability` | 44 (11) | **7.33** | **5.99** | 4.98 |
| `homeo-symmetry-fixedpt` | 18 (10) | **6.60** | **6.45** | 5.74 |
| `selection-games-baire` | 26 (6) | **5.34** | **5.34** | 3.79 |
| `convergence-local` | 18 (0) | **4.38** | **4.04** | 3.00 |
| `separation-other` | 63 (11) | **3.96** | **4.08** | 3.64 |
| `connectedness-paths` | 29 (16) | **3.52** | **3.21** | 2.65 |
| `dimension-metric-order` | 26 (4) | **0.33** | **0.32** | 0.32 |

Focused sub-blocks (distinguishing **mostly realizable** vs. **heavily excludable** entropy):

| Sub-block | ZFC fiber | CONS fiber | Nature of entropy |
|---|---:|---:|---|
| 10 global homology / $\pi_1$ / H-space props | **7.02 bits** | **7.14 bits** | Mostly **realizable** ($L$ territory), except H-space/dimension/compact-support obstructions |
| 8 homeo-group & stabilizer props | **5.76 bits** | **5.79 bits** | Mostly **realizable** ($L$), except `compact-open-homeo-group` (19 cl) & `nontrivial-point-stabilizers` (22 cl) |
| `dim`, `cozero-complemented`, `pseudocompact`, `nlc` (6p) | **3.95 bits** | **3.87 bits** | Mixed; `cozero-complemented` (17 cl) & `lindelof & pseudocompact` (45%) ripe for Tychonoff reflection |
| **8 local-homotopy props** (`lc`, `lc-one`, `locally-simply-connected`, `weakly-locally-contractible`, ...) | **3.55 bits** | **3.49 bits** | Heavily **under-axiomatized** (4 props have only **4** irredundant clauses each!) |
| **`k1/k2/k3`, `coherent`, `well-filtered`, `quasi-sober`, `semiregular`, `closed-retracts`** (8p) | **3.22 bits** | **3.36 bits** | Prime **$U$-target** in the 81% `t0 & ~t1` + `t1 & ~t2` bulk |
| **`alpha-1..4`** (5 props) | **2.47 bits** | **2.49 bits** | Prime **$U$-target**: only **2–13** irredundant clauses each! |
| `paths & cut-points` (6 props) | **2.10 bits** | **2.02 bits** | Mixed (`has-cut-point` 64.5% free, uncounted by disconnected sums) |
| **`k-*` / `ω-*` selection games** (9 props) | **2.04 bits** | **2.16 bits** | Prime **$U$-target**: `k-lindelof` (5 cl), `omega-choose-groupable` (3 cl) |

### 2.4 Top 35 freest properties in the live 312-property theory

Total sum of flip-freeness across all 312 properties: **39.42** (ZFC), **38.46** (CONS). Tag: `[SUM]` = in `semilattice_keep`, `[EXT]` = extra `finite_sums.py` split, `[UNC]` = uncounted by `finite_sums.py`.

| Rank | Tag | Property | Flip-free (ZFC / CONS) | $P(T)_{\text{ZFC}}$ | Irred. clauses (ZFC) | `?` rate (11.2k spaces) |
|---:|:---:|---|---:|---:|---:|---:|
| 1 | EXT | `compact-open-homeo-group` | 0.901 / 0.899 | 0.542 | **19** | 55.0% |
| 2 | UNC | `abelian-homeomorphism-group` | 0.903 / 0.872 | 0.466 | 151 | 46.9% |
| 3 | SUM | `countable-dimensional` | 0.902 / 0.843 | 0.450 | 76 | 42.8% |
| 4 | EXT | `torsion-homeomorphism-group` | 0.829 / 0.799 | 0.507 | 135 | 49.8% |
| 5 | SUM | `finitely-generated-homology` | 0.785 / 0.789 | 0.433 | 68 | 35.1% |
| 6 | EXT | `euler-characteristic-zero` | 0.760 / 0.773 | 0.412 | 47 | 41.5% |
| 7 | SUM | `finitely-generated-fundamental-group` | 0.762 / 0.753 | 0.582 | 60 | 42.3% |
| 8 | EXT | `homeomorphism-fixed-point-property` | 0.736 / 0.772 | 0.614 | 34 | 48.5% |
| 9 | SUM | `aspherical` | 0.753 / 0.751 | 0.395 | 159 | 39.2% |
| 10 | SUM | `nowhere-locally-compact` | 0.767 / 0.733 | 0.390 | 46 | 15.9% |
| 11 | SUM | `coherent` | 0.673 / 0.735 | 0.451 | 60 | 13.8% |
| 12 | SUM | `torsion-free-homology` | 0.708 / 0.699 | 0.426 | 60 | 39.8% |
| 13 | UNC | `nontrivial-point-stabilizers` | 0.706 / 0.671 | 0.636 | **22** | **72.0%** |
| 14 | SUM | `torsion-free-fundamental-group` | 0.699 / 0.674 | 0.520 | 132 | 39.0% |
| 15 | SUM | `cozero-complemented` | 0.671 / 0.679 | 0.641 | **17** | 34.5% |
| 16 | SUM | `trivial-first-homology` | 0.680 / 0.668 | 0.424 | 63 | 40.3% |
| 17 | SUM | `pseudocompact` | 0.657 / 0.650 | 0.604 | 47 | 8.4% |
| 18 | UNC | `has-cut-point` | 0.645 / 0.637 | 0.343 | 40 | 23.1% |
| 19 | SUM | `semiregular` | 0.639 / 0.627 | 0.335 | 53 | 18.2% |
| 20 | SUM | `countable-pi-character` | 0.582 / 0.645 | 0.470 | 56 | 27.7% |
| 21 | EXT | `countable-homeomorphism-group` | 0.625 / 0.599 | 0.405 | 101 | 45.4% |
| 22 | SUM | `finite-dimensional` | 0.565 / 0.574 | 0.437 | 113 | 45.6% |
| 23 | SUM | `baire` | 0.522 / 0.517 | 0.463 | 52 | 23.3% |
| 24 | SUM | `k1-space` | 0.523 / 0.511 | 0.663 | 52 | 14.8% |
| 25 | SUM | `weight-at-most-c` | 0.566 / 0.458 | 0.436 | 36 | 23.2% |
| 26 | SUM | `subparacompact` | 0.505 / 0.502 | 0.293 | 27 | 18.4% |
| 27 | SUM | `h-space` | 0.489 / 0.503 | 0.276 | 26 | **57.8%** |
| 28 | SUM | `semilocally-contractible` | 0.484 / 0.491 | 0.573 | 40 | 28.5% |
| 29 | SUM | `pseudoradial` | 0.424 / 0.528 | 0.482 | 36 | 21.8% |
| 30 | SUM | `second-category` | 0.465 / 0.460 | 0.742 | 23 | 16.7% |
| 31 | SUM | `weakly-locally-simply-connected` | 0.456 / 0.461 | 0.584 | 41 | 28.4% |
| 32 | EXT | `finitely-many-orbits` | 0.432 / 0.437 | 0.249 | 109 | **59.6%** |
| 33 | SUM | `locally-injectively-path-connected` | 0.405 / 0.439 | 0.382 | 45 | 9.4% |
| 34 | UNC | `k-lindelof` | 0.410 / 0.433 | 0.463 | **5** | 13.1% |
| 35 | SUM | `weakly-locally-contractible` | 0.404 / 0.411 | 0.240 | **4** | 29.8% |

Other notable barely-constrained properties just below rank 35: `closed-retracts` (42.9% ZFC free, **4 clauses**), `omega-choose-groupable` (36.8% free, **3 clauses**), `locally-simply-connected` (33.8% free, **4 clauses**), `lc` (33.7% free, **4 clauses**), `lc-one` (33.0% free, **4 clauses**), `alpha-1..4` (31–32% free each, **2–13 clauses** each).

### 2.5 Conditional-context breakdown ($U_{\text{ZFC}} \to U_{\text{cons}}$: 2.02 bits)

| Conditional context | Clauses | ZFC models violated | Single-context bit drop |
|---|---:|---:|---:|
| `('ch',)` | 18 | 34.24% | −0.6046 bits |
| `('~ch',)` | 13 | 18.05% | −0.2872 bits |
| `('gch',)` | 7 | 17.93% | −0.2851 bits |
| `('no-measurable-cardinals',)` | 2 | 8.08% | −0.1215 bits |
| `('continuum-power-aleph-one',)` | 1 | 7.18% | −0.1076 bits |
| `('miller-principles',)` | 2 | 2.69% | −0.0394 bits |
| `('diamond-for-stationary-systems',)` | 1 | 0.05% | −0.0007 bits |
| `('~continuum-power-aleph-one',)` | 3 | 0.02% | −0.0002 bits |
| `('pfa', 'tower-number-continuum')` / `('pfa',)` | 3 | 0.01% | −0.0001 bits |

Because `CH` forces every uncountable $|X|\le \mathfrak c$ space to satisfy `cardinality-aleph-one & cardinality-c` while `~CH` forbids those together, **0.00%** of $U_{\text{cons}}$ models satisfy `cardinality-at-most-c` (vs. 44.68% of $U_{\text{ZFC}}$), and **0.00%** satisfy `~below-measurable` (vs. 8.08% of $U_{\text{ZFC}}$). Almost all of our forcing machinery (`Forcing/`, 15 models) is currently sitting idle on the non-Hausdorff bulk of $U_{\text{cons}}$.

### 2.6 Calibrating negative checks (what *not* to overestimate on $U$)

1. **Single-hypothesis weakening of our 10,043 existing theorems:** Dropping one separation/compactness hypothesis (`t2`, `r1`, `r0`, `t1`, `regular`, `tychonoff`, `normal`, `paracompact`, `kc-space`, `compact`, etc.) yields only 75 unrefuted candidates hitting $\ge 0.5\%$ of $U_{\text{ZFC}}$; their joint union is **41.5% (0.77 bits)** even if all 75 were true (many are likely false). Not a multi-bit silver bullet by itself.
2. **Backward projection on *current* operator transfers:** Across 18 unary operators, only 1/500 uniform $U_{\text{ZFC}}$ samples (0.20%, 0.003 bits) is currently killed. Backward projection needs **new** high-transfer reflection/coreflection functors (U-Plan 2) to have real bite.
3. **`kolmogorov-quotient` symbolic reduction alone:** Even collapsing 100% of `~t0` onto `t0` has a hard ceiling of **0.28 bits** on $U_{\text{ZFC}}$ and **0.34 bits** on $U_{\text{cons}}$ (~0.31 bits blended). Valuable mainly when paired with the broader functor suite (U-Plan 2) and as a `?`-clearing multiplier on $L$.
4. **Global non-Hausdorff algebraic topology:** Although `algebraic-topology-homotopy` is the #1 raw entropy well (11.22 bits), **7.02 bits** of it is global homology/$\pi_1$/H-space combinations that are predominantly *realizable* (taking products with contractible non-Hausdorff spaces preserves global homotopy/homology!). The high-leverage **$U$-side** algebraic-topology opportunity is specifically the **3.55-bit local-homotopy lattice** plus targeted H-space / dimension-one / compact-support obstructions.

---

This note was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
