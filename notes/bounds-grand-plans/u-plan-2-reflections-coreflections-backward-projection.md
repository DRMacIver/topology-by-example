# U-Grand Plan 2: Canonical Reflection & Coreflection Functors + Automated Backward Projection

Status: Queued architectural $U$-plan (complementary to U-Plan 1; zero conflict with parallel $L$ cube-growing). Baseline: `e0594b83c`.

## Core idea

Our 10,043-theorem library is heavily concentrated in well-behaved strata (`tychonoff-space`, `compact-hausdorff`, `k2-space`, `semiregular`, `t0`), while the vast majority of the $6.51\times 10^{18}$ upper bound lies outside them:

| Stratum excluded by functor | Share of $U_{\text{ZFC}}$ | Share of $U_{\text{cons}}$ | Canonical total functor $F$ | Target stratum forced on $F(X)$ |
|---|---:|---:|---|---|
| `~tychonoff-space` | **99.73%** | **99.85%** | **Tychonoff reflection** $\tau(X)$ | `tychonoff-space` (and `compact & t2` whenever `lindelof & pseudocompact`!) |
| `~semiregular` | **66.53%** | **67.51%** | **Semiregularization** $X_s$ | `semiregular` |
| `~k2-space` / `~k1-space` | **64.81%** / **33.71%** | **63.43%** / **31.70%** | **$k_2$- / $k_1$-ification** $kX$ | `k2-space` / `k1-space` |
| `~t0` | **17.81%** | **20.76%** | **Kolmogorov quotient** $\mathrm{KQ}(X)$ | `t0` |

Right now [`src/topology_by_example/profile_clauses.py`](../../src/topology_by_example/profile_clauses.py) (`operator_exclusions`) checks only **39 hardcoded queries** (mainly `kolmogorov-quotient` and `one-point-compactification`), and `kolmogorov-quotient` itself has only **75/312** transfer theorems—causing `verify_symbolic_reduction` to fail with **146–172 mismatches** on `all` and leaving `u_zfc_reduced == u_zfc` (0 collapsed rows).

By formalising these **four canonical total unary functors** with metatheorem-driven transfer coverage and replacing the 39 hardcoded lines with an **automated SAT backward-projection miner**, every existing and future theorem in our densest strata automatically reflects backwards as a zero-new-proof ZFC exclusion on the 98.8% non-Hausdorff bulk.

---

## Functor 1: Tychonoff reflection $\tau(X)$ (the $C(X,\mathbb R)$ bridge)

- **Construction:** For any topological space $X$ (no separation required), let $\tau(X)$ be the image of the canonical map $X \to \prod_{f \in C(X, [0,1])} [0,1]$ (or the quotient by $x \sim y \iff \forall f \in C(X,\mathbb R),\, f(x)=f(y)$ with the initial topology from $C(X,\mathbb R)$). This is a **total unary operator** with a continuous surjection $q: X \to \tau(X)$ inducing a ring isomorphism $C(\tau(X), \mathbb R) \cong C(X, \mathbb R)$.
- **Forced on $\tau(X)$:** `tychonoff-space` (hence `t2`, `regular`, `completely-regular`, `r0`, `r1`, `t0`, `t1`, `semiregular`, `k2-hausdorff`, `weak-hausdorff`, `kc-space`, `closed-retracts`, `sober`, `well-filtered`, `coherent`).
- **Key transfers from $X$ to $\tau(X)$:**
  - **$C(X,\mathbb R)$-invariants (`iff` or one-way):** `pseudocompact` (`iff`!), `strongly-connected` (`X` strongly connected $\iff$ `subsingleton(τ(X))`), `zero-set-f-space` (`iff`!), `f-space` (check exact definition), `functionally-hausdorff` ($q$ is a continuous bijection, preserving cardinality!), `cozero-complemented` (check exact transfer when $q$ is open/bijective or on cozero lattice).
  - **Continuous-image invariants (`X -> τ(X)`):** `compact`, `countably-compact`, `lindelof`, `menger`, `rothberger`, `omega-lindelof`, `omega-menger`, `omega-rothberger`, `k-lindelof`, `k-menger`, `k-rothberger`, `sigma-compact`, `connected`, `path-connected`, `separable`, `ccc`, `weakly-lindelof`, `density-at-most-c`, `cardinality-at-most-*`, `below-measurable`.
- **Headline payoff:** `lindelof & pseudocompact` (**45.0% of $U_{\text{ZFC}}$**, 46.1% of $U_{\text{cons}}$!) automatically forces $\tau(X)$ to be **compact Hausdorff**—pulling Volume 2's entire compact-Hausdorff theory directly onto nearly half of $U$!

---

## Functor 2: $k_1$- and $k_2$-ification (compactly generated coreflection $kX \to X$)

- **Construction:** Re-topologise $X$ so that $F \subseteq X$ is closed iff $F \cap K$ is closed in $K$ for every compact (resp. compact Hausdorff) subspace $K \subseteq X$ (or via the final topology from continuous maps $K \to X$ from compact Hausdorff $K$, matching our Lean `KTwo` / `KOne` definitions). Total unary operator with a continuous bijection $\mathrm{id}: kX \to X$.
- **Forced on $kX$:** `k1-space` (resp. `k2-space`), and `k3-space` for $k_2$-ification when $T_1$/$KC$ (verify exact relation to `content/properties/k1-space.md`–`k3-space.md`).
- **Key transfers from $X$ to $kX$:**
  - **Exact homotopy, homology & path invariants (`iff`!):** Every continuous map from $[0,1]$, $S^n$, or $\Delta^n$ into $X$ factors continuously through $kX$! Thus `path-connected`, `arc-connected`, `injectively-path-connected`, `aspherical`, `contractible`, `simply-connected`, `weakly-contractible`, `acyclic`, `rationally-acyclic`, `h-space`, `euler-characteristic-zero`, `finitely-generated-homology`, `finitely-generated-fundamental-group`, `torsion-free-homology`, `torsion-free-fundamental-group`, `trivial-first-homology`, `abelian-fundamental-group`, `finite-fundamental-group` are **identical on $X$ and $kX$**!
  - **Convergent sequences & cardinality (`iff`!):** Exact same underlying set (all cardinality properties `iff`); exact same convergent sequences (for $k_1$ always; for $k_2$ under $T_2$/$KC$/`unique-sequential-limits`—check exact definition); same `sequential` / `has-nontrivial-convergent-sequence` / `unique-sequential-limits`.
  - **Finer-topology preservation (`X -> kX`):** `t0`, `t1`, `t2`, `urysohn`, `functionally-hausdorff`, `kc-space`, `weak-hausdorff`, `semi-hausdorff`, `totally-disconnected`, `totally-path-disconnected`, `totally-separated`, `punctiform`, `discrete`, `countable-sets-closed`, `gdelta-points`, `gdelta-diagonal`, `submetrizable`.

---

## Functor 3: Semiregularization $X_s$

- **Construction:** On the same underlying set $X$, take the topology generated by the regular open sets $\operatorname{int}(\overline{U})$ of $X$. Total unary operator with continuous identity bijection $X \to X_s$.
- **Forced on $X_s$:** `semiregular` (cutting into the **66.5%** `~semiregular` bulk!).
- **Key transfers:**
  - **Regular-open invariants (`iff`!):** `countable-chain-condition`, `extremally-disconnected`, `hyperconnected`, `weakly-lindelof`, `separable`, `density-at-most-c`, `has-isolated-point`, `baire`, `second-category`, `connected` (wait: verify `connected(X) ↔ connected(X_s)`—clopen sets are regular open, so clopen algebras are identical!), `t2`, `urysohn`, all cardinalities (`iff`), `regular` ($\implies X_s = X$).
  - **Coarser-topology preservation (`X -> X_s`):** `compact`, `countably-compact`, `lindelof`, `menger`, `rothberger`, `sigma-compact`, `pseudocompact`, `path-connected`, `arc-connected`, `ultraconnected`.

---

## Functor 4: Open-Lattice & Homotopy-Equivalence Metatheorem for `kolmogorov-quotient` + 10 Inverses

- **Why:** `kolmogorov-quotient` currently misses **172** transfer theorems (`indiscrete-double` misses 169; `indiscrete-continuum-prod` misses 146), leaving `u_zfc_reduced` at **0 collapsed rows** on `all`.
- **Lean metatheorem:** Define two clean reusable predicates:
  1. `OpenLatticeInvariant P` — any property determined by the frame $\mathcal O(X)$ of open sets (covers ~140+ covering, selection-game, Menger/Rothberger/Choquet, Baire, dimension, $C(X,\mathbb R)$/cozero, local compactness, core-compactness, coherence, well-filteredness, quasi-sobriety, semiregularity, Alexandrov, Scott, spectral, and connectedness properties).
  2. `HomotopyInvariant P` — any property invariant under homotopy equivalence (covers all ~25 algebraic-topology / homology / $\pi_1$ / H-space / contractibility properties).
- Prove **once** that `kolmogorov-quotient`, `indiscrete-double`, `indiscrete-*-prod`, and `single-point-*-blowup` induce open-set frame isomorphisms and homotopy equivalences—generating **~170+ `iff-all` transfer theorems** in one clean sweep.
- **Payoff:**
  1. Reactivates `discover_symbolic_reductions` on the 312-property scope (up to ~0.31 bits on `~t0` alone—check which homeomorphism-group / cardinality guard refinements are needed in `profile_dag.py` lines 1813–1909).
  2. Reflects every $T_0$ theorem in the library onto `~t0` via backward projection.
  3. Clears `?` across all 1,890 `~t0` compound spaces and lets `L` cleanly multiply $T_0$ pools into `~t0`.

---

## Automation: Generalized Backward-Projection Miner

Upgrade [`src/topology_by_example/profile_clauses.py`](../../src/topology_by_example/profile_clauses.py) (`operator_exclusions`):
1. Run over **all** total Lean unary operators (the 4 functors above plus `one-point-compactification`, `open-extension`, `closed-extension`, `two-pole-extension`, `uniform-cone`, `cofinite-refinement`, `alexandroff-duplicate`, `countable-power`, `smyth-powerdomain`, `free-topological-group`, `free-abelian-topological-group`, `pointwise-function-space(-, ℝ)`, `product(-, I)`, `product(-, S^1)`).
2. Draw 25,000 uniform models from $U_{\text{ZFC}}$ (and $U_{\text{cons}}$), test each sample's image under $F$ against `OperatorEngine._solver(F)`, extract minimal UNSAT cores (`solver.get_core()` + deletion minimisation), rank cores by exact uniform-mass drop, and append verified inputs to `profile_clauses.py` (iterating to a fixpoint!).
3. *(Optional extension)* Investigate **generalised symbolic reductions** beyond `kolmogorov-quotient` in `profile_dag.py` (e.g., whenever a canonical operator $F$ has a verified profile-preserving section/inverse on a guard cube).

---

This note was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
