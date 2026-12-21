# Lower-Bound & Two-Sided Grand Plans (Queued for When Cube-Growing Stalls)

Status: Queued portfolio of structural $L$-focused (and two-sided) grand plans recorded on 2026-12-21 against `main` at `e0594b83c` ($L_{\text{ZFC}} = 2^{38.03}$, $L_{\text{cons}} = 2^{38.42}$). Intentionally deferred while the parallel full-cube growing effort is still making steady progress.

## Diagnosis: Why `finite_sums.py` hits a structural ceiling

Currently 100% of our $2.81 \times 10^{11}$ ($2^{38.03}$) lower bound comes from [`src/topology_by_example/finite_sums.py`](../../src/topology_by_example/finite_sums.py): finite disjoint sums on **227** `AND`/`OR` properties + **7** narrow splits (`hfpp`, 5 finite-clopen group properties, `euler-characteristic-zero` only on `~hfpp & fg-homology`) + **4** fixed connected unary images ([`connected_images.py`](../../src/topology_by_example/connected_images.py)) + **1** conditional split (`CH`/`~CH` on `cardinality-at-most-c` in [`sum_witnesses.py`](../../src/topology_by_example/sum_witnesses.py)).

Our `e0594b83c` audit exposed **five structural bottlenecks** that incremental cube-growing cannot overcome on its own:

1. **78 properties are completely invisible** to `finite_sums.py`, holding **5.56 bits** of exact log-ratio fiber (median $2^{7.87}$, p90 $2^{11.34}$, max $2^{14.67}$)—including `#2` freest property `abelian-homeomorphism-group` (90.3% free), `nontrivial-point-stabilizers` (70.6%), `has-cut-point` (64.5%), `k-lindelof` (41.0%), `injectively-path-connected` (38.6%), `omega-choose-groupable` (36.8%), `fixed-point-property` (35.9%), `locally-simply-connected` / `lc` / `lc-one` (33–34% each), `arc-connected` (22.1%), and `rationally-acyclic` (20.9%).
2. **The 7 partially-counted symmetry/Euler splits carry 4.83 bits in $U$ ($2^{52.11} \to 2^{56.94}$) vs. only ~1.5 bits realised in $L$**, because `group_refinements` runs non-adaptively on `_finite_clopens` without `abelian-homeomorphism-group` or `nontrivial-point-stabilizers`, and `_euler_rows` uses `figure-eight` (destroying symmetry/HFPP).
3. **10 purely local / clopen-additive properties have zero `sum` transfer theorems** in `content/theorems/`, keeping them out of `semilattice_keep` for purely clerical reasons.
4. **72.3% of $U_{\text{ZFC}}$ is connected (65.3% path-connected)**, while `finite_sums.py` is a disconnected-sum machine plus 4 unary images, and `scoring.py` takes `max(sum_semilattice, profile_families)` instead of summing provably disjoint constructor strata.
5. **Massive `?`-tax across our 11,218 spaces** throttles supplier compatibility $M_s \subseteq Y$: testing 2,000 uniform ZFC draws projected to the 227 sum properties showed **0/2,000** certified by the base named+compound pool (66.4% had $E(Y) = \varnothing$), jumping to **23/2,000 (1.15%)** when `?` entries were optimistically ignored!

---

## L-Plan 1: Homeomorphism-Group Factorization + Rigid Euler Correction + 10 Missing Local `sum` Laws
**Estimated impact:** **+4 to +7.5 bits** on $L$

### 1.1 Pairwise-Distinguished Sum Factorization ($\operatorname{Homeo}(\bigsqcup X_i) \cong \prod \operatorname{Homeo}(X_i)$)
- Generalize `FiniteSumMarker.lean` / `ProjectionGroups.lean` / `ProjectionGroupSizes.lean` to sums of **pairwise non-homeomorphic connected** (or component-distinguished) summands.
- Under pairwise non-homeomorphism of connected summands, $\operatorname{Homeo}(\bigsqcup_{i=1}^k X_i) \cong \prod_{i=1}^k \operatorname{Homeo}(X_i)$, which turns **all 8 symmetry properties** into simultaneous, adaptive semilattice coordinates:
  - `AND`: `abelian-homeomorphism-group` (90.3% free!), `torsion-homeomorphism-group` (82.9%), `compact-open-homeo-group` (90.1%), `countable-homeomorphism-group` (62.5%), `finite-homeomorphism-group`, `finitely-many-orbits` (43.2%).
  - `OR`: `homeomorphism-fixed-point-property` (73.6%).
  - Clean threshold: `nontrivial-point-stabilizers` (70.6% free!) is False iff all summands are rigid (or a single non-rigid summand has a trivial stabilizer) and True as soon as two distinct non-rigid summands appear (since $\operatorname{Stab}(x) = \operatorname{Stab}_{G_i}(x) \times \prod_{j\neq i} G_j$).
- Build a compact **Symmetry Gadget Bank** (neutral on the 227 sum coordinates) of connected spaces realizing rigid, $\mathbb Z/2$, $\mathbb Z$, $S_3$, $(\mathbb Z/2)^\omega$, infinite-orbit, non-compact-open, HFPP/non-HFPP, and trivial/nontrivial stabilizer combinations.

### 1.2 Rigid Euler-Characteristic Correction
- Replace `figure-eight` in `_euler_rows` (`finite_sums.py` line 393) with **rigid** connected finite CW/graph/surface summands of Euler characteristic $+1$ and $-1$ (with known neutral values on the symmetry, separation, and covering axes).
- Because rigid summands have trivial homeomorphism group, adjusting $\chi(\bigsqcup X_i) = \sum \chi(X_i)$ to zero or non-zero commutes with **all 8 homeomorphism-group coordinates and HFPP**, decoupling `euler-characteristic-zero` (76.0% free!) across the entire symmetry cube.

### 1.3 Prove the 10 Missing Local / Clopen-Additive `sum` Transfer Laws
Every property below is an elementary `iff-all` under nonempty binary disjoint sums and currently has **0** `sum` transfer theorems in `content/theorems/`:
- **Local homotopy (huge immediate payoff):** `locally-simply-connected` (33.8% free), `lc` (33.7%), `lc-one` (33.0%), `locally-contractible` (6.2%).
- **Compactness / separation / order:** `k3-space` (5.6% free), `strongly-collectionwise-normal` (7.1%), `monotonically-normal`, `symmetrizable`, `hereditarily-realcompact`, `artinian` (plus the missing transfer direction for `below-measurable`).

*(Note: `k-lindelof`, `k-menger`, `k-rothberger`, `omega-lindelof`, `omega-menger`, `omega-rothberger`, and `omega-choose-groupable` are **not** general `AND` under binary sums because a $k$-/$\omega$-cover of $X \oplus Y$ couples covers of $X$ and $Y$; however, they **do** preserve when one summand is compact / finite / $\sigma$-compact—a restricted transfer law worth checking separately!)*

---

## L-Plan 2: The Connected Semilattice Engine (Products + Wedges) & Disjoint-Strata Counting
**Estimated impact:** **+2 to +4+ bits** on $L$

1. **Connected Finite-Product Semilattice ($\prod_{i=1}^k X_i$ of nontrivial connected spaces):**
   - Disjoint from all disconnected sums (`connected = True`) and has `has-cut-point = False`.
   - `AND` coordinates include: `path-connected`, `arc-connected`, `injectively-path-connected`, `h-space`, `aspherical`, `abelian-fundamental-group`, `finitely-generated-fundamental-group`, `finitely-generated-homology` (via Künneth), `torsion-free-fundamental-group`, `torsion-free-homology` (Künneth), `trivial-first-homology`, `rationally-acyclic`, `simply-connected`, `contractible`, `compact`, `t0`/`t1`/`t2`/`regular`/`tychonoff`, `separable`, `first-countable`, `second-countable`, `metrizable`, `locally-connected`, `locally-path-connected`, `locally-simply-connected`, `lc`, `lc-one`, `locally-contractible`, `semilocally-*`.
   - `OR` coordinate: `euler-characteristic-zero` ($\chi(X \times Y) = \chi(X)\chi(Y)$ on finite-dimensional rational homology!).
2. **Connected Pointed-Wedge / Rigid-Spine Bouquet Semilattice ($\bigvee_{i=1}^k (X_i, x_i)$):**
   - Disjoint from both disconnected sums (`connected = True`) and products (`has-cut-point = True`, 64.5% free!).
   - Varies `fixed-point-property` (35.9% free!), breaks `abelian-fundamental-group` via free products $\pi_1(\bigvee X_i) \cong \ast_i \pi_1(X_i)$, and preserves `connected`, `path-connected`, `arc-connected`, `compact`, `lindelof`, `menger`, `k-lindelof`, `omega-lindelof`, separation, and dimension.
3. **Disjoint-Strata Summation in [`scoring.py`](../../src/topology_by_example/scoring.py) / [`profile_dag.py`](../../src/topology_by_example/profile_dag.py):**
   - Replace `max(sum_semilattice, max(profile_families))` with a certified disjoint-strata counter that adds provably disjoint lower bounds separated by observed distinguishing bits (`connected`, `has-cut-point`, `t0`, `hfpp`, etc.)—and runs the adaptive decision-tree counter across each constructor family.

---

## L-Plan 3: Algebraic-Topology × Non-Hausdorff Product Bank, Bulk `?`-Tax Elimination & Multi-Regime $L_{\text{cons}}$
**Estimated impact:** **+2 to +4 bits** on $L_{\text{ZFC}}$ and $L_{\text{cons}}$

### 3.1 Bulk `?`-Tax Elimination on the 12 Sparsest Columns
Current `?` rates across our 11,218 named + compound ZFC spaces:

| Property | `?` rate (11.2k pool) | Certified `T` / `F` | Primary lever to clear `?` in bulk |
|---|---:|---:|---|
| `nontrivial-point-stabilizers` | **72.0%** | 2,552 / 593 | Transfer rules for `product`, `sum`, `indiscrete-double`, `open-extension`, `closed-extension`, `rigid` |
| `finitely-many-orbits` | **59.6%** | 1,988 / 2,546 | Transfer rules for `product`, `open-extension`, `closed-extension`, `two-pole-extension`, finite-clopen sums |
| `h-space` | **57.8%** | 4,256 / **483** | Obstruction deductions (`~abelian-pi1`, Euler/Hopf, component non-equivalence) + `product`/`wedge`/`cone`/`extension` transfers |
| `compact-open-homeo-group` | **55.0%** | 3,490 / 1,554 | Transfer rules for `product`, `open-extension`, `closed-extension`, `indiscrete-*`, `finite-homeo-group` |
| `torsion-homeomorphism-group` | **49.8%** | 1,578 / 4,049 | Factorization transfers on `product`, `open-extension`, `closed-extension`, rigid attachments |
| `homeomorphism-fixed-point-property` | **48.5%** | 3,645 / 2,137 | Transfer rules on `product`, `open-extension`, `closed-extension`, `two-pole-extension` |
| `abelian-homeomorphism-group` | **46.9%** | 1,360 / 4,592 | Factorization transfers on `product`, `open-extension`, `closed-extension`, `indiscrete-*` |
| `finite-dimensional` / `countable-dimensional` | **45.6%** / **42.8%** | 3,313/2,792 & 4,633/1,781 | Dimension transfers under `open-extension`, `closed-extension`, `two-pole-extension`, `uniform-cone`, `product`, `indiscrete-*` |
| `countable-homeomorphism-group` | **45.4%** | 1,426 / 4,698 | Same symmetry-transfer sweep |
| `fg-pi1` / `euler-zero` / `trivial-H1` / `torsion-free-H` / `aspherical` / `torsion-free-pi1` / `fg-H` | **35–42%** | — | Homotopy-equivalence transfers (`open-extension`/`closed-extension` contractible, `kolmogorov-quotient`, `indiscrete-*`, `product` Künneth, `wedge`) |
| `cozero-complemented` | **34.5%** | 6,816 / 531 | Deduction from `strongly-connected` / `hyperconnected` / `ultraconnected` + `product`/`extension` transfers |

Note especially `h-space`: only **483** spaces in the entire 11,218-row pool are certified `~h-space`, while **72.7%** of uniform ZFC profiles require `~h-space` (neutral for `OR`), single-handedly emptying $E(Y)$ across huge regions of the semilattice!

### 3.2 Cross-Domain Algebraic-Topology × Non-Hausdorff Product Bank
Top unwitnessed literal pairs in the live 312-property theory (4,000 uniform ZFC draws, 427 unwitnessed pairs $\ge 3\%$):
- `alpha-2 & ~alpha-1` (33.8%)
- `euler-characteristic-zero & ~alpha-1` (33.4%), `& ~k2-space` (27.2%), `& ~alpha-1-5` (26.6%), `& ~coherent` (22.2%), `& ~pseudoradial` (21.5%), `& ~alpha-2` (19.3%), `& ~k1-space` (14.2%)
- `~aspherical & ~van-douwen-d-space` (28.6%), `& ~t-d` (23.8%), `& ~cozero-complemented` (21.0%), `& ~d-space` (17.1%)
- `~metacompact & ~torsion-free-fundamental-group` (24.7%), `~van-douwen-d-space & ~torsion-free-pi1` (23.7%), `~t-d & ~torsion-free-homology` (23.0%), `~submetacompact & ~torsion-free-pi1` (20.9%)
- `~abelian-fundamental-group & ~k1-space` (24.6%), `& ~second-category` (18.4%), `& ~cardinality-at-most-2-to-c` (13.8%), `& ~density-at-most-c` (13.1%)

Crossing ~12 algebraic-topology prototypes ($S^1, S^2, \mathbb{R}P^2, S^1\vee S^1$, Hawaiian earring, Higman complex, Warsaw circle, non-H-space) with ~30 contractible/path-connected non-Hausdorff, convergence, covering, and cardinal spaces via `product` (already 410 Lean transfers!) resolves dozens of these pairs in one batch and populates the `~t0` / `t0 & ~t1` / `t1 & ~t2` supplier pools.

### 3.3 Multi-Regime $L_{\text{cons}}$ Generalization
Generalize [`src/topology_by_example/sum_witnesses.py`](../../src/topology_by_example/sum_witnesses.py) beyond the single `CH` vs. `~CH` split (+0.39 bits today) to sum certified, pairwise-disjoint conditional witness pools across incompatible regimes in [`content/consistency.yaml`](../../content/consistency.yaml) (e.g., `GCH` vs. `~GCH` on $2^{\aleph_1}$ and $2^{\mathfrak c}$; `CH` vs. `MA + ~CH` vs. `Borel Conjecture` on $\alpha_i$-spaces and selection principles).

---

This note was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
