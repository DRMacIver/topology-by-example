# Counterexample leads discovered during U-Grand Plan 1 triage

During uniform-mass gap mining and theorem triage for U-Grand Plan 1, many
unwitnessed high-mass property combinations were refuted mathematically rather
than proved as upper-bound theorems. This note records those constructions so
the parallel lower-bound ($L$) pipeline can harvest them cleanly.

## 1. Universal indiscrete-product operator for non-$T_0$ weak first countability (~0.25+ bits combined)

**Operator.** For any sequential space $Y$, let $\Lambda$ be the set of all
convergent sequences in $Y$ equipped with the indiscrete topology, and form
$X = Y \times \Lambda_{\text{indiscrete}}$. Define a weak base on $X$ by
$$
B((y, s), n) =
\begin{cases}
(\{y\} \cup \{s(m) : m \ge n\}) \times \Lambda & \text{if } s \to y,\\
\{y\} \times \Lambda & \text{otherwise.}
\end{cases}
$$
Every open set $V \times \Lambda$ contains a tail of every sequence converging
to $y \in V$; conversely any set $W$ containing some $B((y, s), n)$ around each
point is saturated ($W = V \times \Lambda$) and has $V$ sequentially open, hence
open because $Y$ is sequential. Thus $X$ is **weakly first countable** while
having Kolmogorov quotient $Y$ (preserving all properties invariant under
indiscrete products: $R_0$, $R_1$, normal, paracompact, compact, $\dim$,
$\alpha_1$–$\alpha_4$, countable (strong) fan tightness, Fréchet–Urysohn,
$W$-space, first countability).

- **$Y = \texttt{almost-disjoint-noetherian-nat}$ (ZFC):** `weakly-first-countable & alpha-4 & ~alpha-1` (~0.085b ZFC).
- **$Y = \Psi(\mathcal{A})^*$ (Franklin compact space from a MAD family of partial selectors of $\mathbb{N}\times\mathbb{N}$, ZFC):** `weakly-first-countable & compact & r1 & normal & countable-strong-fan-tightness & ~frechet-urysohn & ~w-space & ~alpha-4 & ~alpha-1` (~0.082b + 0.066b + 0.048b + 0.009b ZFC).
- **$Y = S_\omega$ (sequential fan, countable $\Lambda = \mathbb{N}$, ZFC):** `weakly-first-countable & countable & r1 & normal & zero-dimensional & frechet-urysohn & ~alpha-4 & ~alpha-1 & ~first-countable`.

## 2. Non-$T_0$ torsion finite-orbit doubling (~0.012 bits)

**Operator.** For any space $Y$ with torsion homeomorphism group and finitely
many orbits, $X = Y \times \{0, 1\}_{\text{indiscrete}}$ satisfies
$\operatorname{Homeo}(X) \cong (\mathbb{Z}/2)^Y \rtimes \operatorname{Homeo}(Y)$,
which is again torsion (if $g^n = 1$ then $(f, g)^{2n} = 1$), has the same
finite number of orbits, and is automatically limit-point compact and of
countable extent (every point has an indistinguishable partner).

- Taking any non-countably-compact $Y$ with `torsion-homeomorphism-group & finitely-many-orbits` refutes `torsion-homeomorphism-group & finitely-many-orbits & limit-point-compact -> countably-compact` (~0.011b).

## 3. Local homotopy, H-spaces, and dimension one (~1.0+ bits combined)

- **Cone over Hawaiian earring $C(H)$ (ZFC, compact metrizable):** contractible, `semilocally-contractible`, `weakly-locally-contractible`, `locally-path-connected`, `~lc-one`, `~lc` (~0.44b + 0.25b + 0.16b).
- **Cone over shrinking wedge of 2-spheres $C(\bigvee_{n=1}^\infty S^2_n)$ (ZFC, compact metrizable):** contractible, `locally-simply-connected` hence `lc-one`, `~lc` (~0.26b + 0.10b).
- **Free abelian topological group $A(\text{Comb})$ (ZFC):** contractible topological group (`homogeneous`, `open-orbits`, `weakly-locally-contractible`), not locally path connected (`~lc`, `~locally-contractible`).
- **Comb space with shrinking circles $C_n$ attached at $(1/n, 1)$ (ZFC, compact metrizable):** `dim-at-most-one`, `path-connected` (`open-path-components`), `semilocally-simply-connected`, `~weakly-locally-simply-connected`.
- **Upper-ray $H$-space extension $X_{\text{conn}}(S^1 \vee S^1, p)$ (ZFC):** replace the discrete tail $T = \omega_1$ in `UnitTips` by the upper-ray topology on $\omega_1$. Still an $H$-space with strict unit $e$, now hyperconnected (hence `connected`, `locally-connected`), `semilocally-simply-connected`, and $\pi_1(X, p) \cong F_2$ (`~abelian-fundamental-group`) (~0.019b + 0.017b).
- **Cocountable coarsening of $D^2$ (ZFC):** `t1`, `unique-sequential-limits`, `dim-at-most-one`, `locally-path-connected`, `semilocally-simply-connected`, `~locally-simply-connected` (~0.018b + 0.008b).
- **Cocountable coarsening of $\Sigma^3 \# \Sigma^3$ (connected sum of two Poincaré homology spheres, ZFC):** `t1`, `r0`, `dim-at-most-one`, `trivial-first-homology`, `~finite-fundamental-group` ($\pi_1 \cong \mathrm{SL}(2,5) * \mathrm{SL}(2,5)$) (~0.012b).
- **$K(A, 1)$ for a Baumslag–Dyer–Heller acyclic group $A$ with torsion (ZFC):** `aspherical`, `finitely-generated-homology`, `torsion-free-homology`, `~torsion-free-fundamental-group` (~0.105b + 0.099b).
- **Infinite torus $(S^1)^\mathbb{N}$ (ZFC):** `h-space`, `path-connected`, `~rationally-acyclic`, `~euler-characteristic-zero` (~0.041b).
- **Non-Hausdorff suspension $\Sigma_{\text{nh}} Y$ (ZFC):** always `dim-at-most-one` with $\Sigma_{\text{nh}} Y \simeq_w \Sigma Y$ (~0.068b).

## 4. Homeomorphism groups and stabilizers (~1.2+ bits combined)

- **$R \sqcup \{a, b\}$ ($R$ rigid connected with $\ge 3$ points, ZFC):** `~nontrivial-point-stabilizers`, `~rigid`, `~homogeneous`, `homeomorphism-fixed-point-property` (~0.61b + 0.39b).
- **Wedge at a cut point $R \vee R \vee S \vee S$ ($R \not\cong S$ rigid connected, ZFC):** `nontrivial-point-stabilizers`, $\operatorname{Homeo} \cong \mathbb{Z}/2 \times \mathbb{Z}/2$ (`torsion`, `abelian`, `countable`, `finite`), `has-cut-point` (~0.15b + 0.14b + 0.12b).
- **$\{a, b\}_{\text{indiscrete}} \sqcup (\mathbb{Z}, \text{left-ray})$ (ZFC):** `~t0`, `~finite`, `countable-homeomorphism-group` (~0.076b).
- **$\{0, 1\}_{\text{indiscrete}} \sqcup \{2\}$ (ZFC):** `strongly-locally-homogeneous`, `at-least-three-points`, `~t1`, `~nontrivial-point-stabilizers`.
- **$(\mathbb{Z}, \text{upper-set})$ (ZFC):** `alexandrov`, `~compact-open-homeo-group`.
- **Rigid countable dense $Z \cup$ rigid metric $Y$ of size $2^{\mathfrak{c}}$, and well-order $(2^{\mathfrak{c}})^+$ with initial-segment-plus-finite closed sets (ZFC):** refute `torsion/abelian/countable-homeomorphism-group` cardinality bounds without $R_1$ (~0.057b + 0.028b).

## 5. Convergence, $k$-spaces, and selection games (~0.6+ bits combined)

- **$\operatorname{OnePoint}(\mathbb{N} \cup \{\mathcal{U}\})$ for any free ultrafilter $\mathcal{U}$ on $\mathbb{N}$ (ZFC):** `compact` (hence `k1-space`), `countable` (hence `countable-tightness`), `unique-sequential-limits`, `~pytkeev` (~0.054b + 0.124b). Under $\mathsf{CH}$ with a Ramsey / non-Ramsey P-point ultrafilter, also witnesses `countable-fan-tightness & t1 & ~reznichenko`, `countable-strong-fan-tightness & t1 & ~pytkeev`, `countable-fan-tightness & unique-sequential-limits & ~kc-space`, and `k1-space & coherent & well-filtered & k2-hausdorff & unique-sequential-limits & countable-fan-tightness & ~countable-strong-fan-tightness`.
- **Nogura (1985) countable Fréchet–Urysohn $\alpha_4$ non-$\alpha_3$ space (ZFC):** refutes `alpha-4 & {frechet-urysohn, countable-strong-fan-tightness, radial, sequential} -> alpha-3` (~0.166b).
- **$C_p([0,1])$ (already in repo as `cp-unit-interval`, ZFC):** has a countable $k$-network (Michael 1966), `countable-fan-tightness`, `~countable-strong-fan-tightness`. Its cofinite-point extension $C_p([0,1]) \cup_{\text{cof}} \{\infty\}$ is `k1-space & countable-fan-tightness & ~countable-strong-fan-tightness` (~0.063b).
- **$\Psi(\mathcal{A})^*$ for a MAD family of partial selectors of $\mathbb{N} \times \mathbb{N}$ (ZFC):** compact $T_2$, `sequential`, `countable-strong-fan-tightness`, `~alpha-4` (~0.034b + 0.014b).
- **$B \cup \{\infty\}$ for a Bernstein set $B \subseteq \mathbb{R}$ with closed-countable complements at $\infty$ (ZFC):** `pseudoradial & countable-tightness & ~k1-space` (~0.064b); under $\mathsf{CH}$ also `2-markov-menger & countable-tightness & ~markov-menger` (~0.076b).
- **$\mathbb{N}^\mathbb{N} \cup \{\infty\}$ with closed-countable complements at $\infty$ (ZFC):** `closed-retracts & nowhere-locally-compact & ~r1` (~0.132b).
- **$Y \times (\mathbb{R}, \text{lower-ray})$ for hereditarily Lindelöf non-normal $T_2$ $Y$ (ZFC):** `t0 & pseudonormal & lindelof & ~normal` (~0.061b + 0.043b).
- **$\mathbb{Q} \cup \{g\}$ (generic point over $\mathbb{Q}$, ZFC):** `well-filtered & sigma-compact & second-category & nowhere-locally-compact` (~0.013b).
- **$\operatorname{OpenExtension}(M)$ for Fremlin–Miller's ZFC Menger non-$\sigma$-compact $M \subseteq 2^\mathbb{N}$ (ZFC):** `strongly-choquet & menger & ~strategically-menger` (~0.057b); and $\operatorname{OpenExtension}(Y)$ for non-$\Omega^{\text{gp}}$ second-countable $Y$ gives `strongly-choquet & omega-lindelof & ~omega-choose-groupable` (~0.049b).

## 6. Further candidates from Batch 2

These are research leads. Check the proposed profiles and their estimated gains before using them.

- **`branch-fan` (already in repo, ZFC):** `sequential` (every branch is a sequence converging to $\infty$), hence `k1-space` and `k2-space`, `countable` (hence `omega-lindelof`), and `~k-lindelof` — adding `sequential: true` (or `k1-space: true`) to `branch-fan` immediately eliminates `omega-lindelof & k1-space -> k-lindelof` (~0.214b ZFC / ~0.223b CONS).
- **`cocountable-axis` (already in repo, ZFC):** `hereditarily-lindelof` ($\mathbb{R}^2 \cup \{p\}$ adds one point to a second-countable space), `semi-hausdorff`, `~gdelta-points` — adding `hereditarily-lindelof: true` eliminates `hereditarily-lindelof & semi-hausdorff -> gdelta-points` (~0.015b).
- **Single-point cocountable coarsening $([0, 1]^2, \tau_{(0,0)\text{-cocount}})$ (ZFC):** open sets are Euclidean-open sets $U$ such that $(0, 0) \in U \implies [0, 1]^2 \setminus U$ is countable. Compact, `unique-sequential-limits`, `injectively-path-connected`, `locally-injectively-path-connected`, `~arc-connected`, `~locally-arc-connected` (~0.058b).
- **Cocountable coarsening of $[0,1]$ (ZFC).** Take the empty set and the Euclidean open sets with countable complement. This space is path connected and has unique sequential limits. Indeed, a sequence failing to converge to $x$ in the usual topology has a subsequence outside a neighbourhood of $x$ converging to some other point. The subsequence and its limit form a closed countable set missing $x$. The second player wins the Rothberger game by choosing any nonempty set first and then covering its countable complement one point at a time. This uses the history of the game. Since the space is uncountable and $T_1$, [a Markov strategy cannot win](../../content/theorems/t1-markov-rothberger-implies-countable.md).
- **Universal $T_1$ weak-base lifting $X = D \cup \{\infty\} \cup (\Sigma(Y) \times \mathbb{N})$ (ZFC):** for any $T_1$ sequential space $Y = D \cup \{\infty\}$ with one non-isolated point $\infty$, define $B(d, n) = \{d\}$, $B((s, k), n) = \{(s, k)\} \cup \{s(m) : m \ge n\}$, $B(\infty, n) = \{\infty\} \cup (\Sigma(Y) \times [n, \infty))$. Then $X$ is `weakly-first-countable`, `t1`, preserves `alpha-4` and `countable-fan-tightness`, and embeds $Y$ (refuting `weakly-first-countable & t1 & alpha-4 -> alpha-1` and `weakly-first-countable & t1 & countable-fan-tightness -> w-space`, ~0.027b + 0.028b, when applied to a $T_2$ countable Fréchet $\alpha_4$ non-$\alpha_1$ space $Y$).
- **Vacuous `CollectionwiseHausdorff` operator $Y \times \{0, 1\}_{\text{indiscrete}}$ (ZFC):** every closed subset is saturated, so no nonempty subset can be both closed and discrete; hence $Y \times \{0, 1\}_{\text{indiscrete}}$ is vacuously `collectionwise-hausdorff` (as well as `limit-point-compact` and `countable-extent`) for *every* space $Y$, preserving homotopy type, covering dimension and submetacompactness (refuting `cwh & dim-at-most-one & submetacompact -> aspherical` without `t0` and `torsion & r0 & limit-point-compact -> countably-compact`).
- **Vacuous `Pseudonormal` operator $Y \times \omega_{1,\text{indiscrete}}$ (ZFC):** every nonempty closed subset has cardinality $\ge \aleph_1$, so $\emptyset$ is the only countable closed set; hence $Y \times \omega_{1,\text{indiscrete}}$ is vacuously `pseudonormal` while preserving `r0`, `finite-dimensional`, and non-normality/non-regularity (refuting `pseudonormal & r0 -> regular`, `pseudonormal & r0 -> completely-regular`, and `finite-dimensional & pseudonormal -> weakly-infinite-dimensional`).
- **A large separable space with the fixed-point property (ZFC).** For $\kappa>2^{\mathfrak c}$ take the [closed extension](../../content/operators/closed-extension.md) of a discrete space of size $\kappa$, then its [open extension](../../content/operators/open-extension.md). The open extension alone [would fail separability](../../content/theorems/open-extension-separable.md). The two steps give a greatest point with a dense open singleton and a least point whose only neighbourhood is the whole space. Thus the singleton is a local $\pi$-base at every point and every open cover contains the whole space, giving dimension zero. Every point has a least open neighbourhood, so the space is first countable and hence countably tight and radial. A continuous self-map is monotone in the specialisation order. Iterating it from the least point gives an increasing sequence that stabilises because every chain has at most three points. The two extreme points and the middle layer give three homeomorphism orbits.
- **Compact locally Hausdorff non-locally-compact space $K = (\mathbb{N} \times \mathbb{N}) \cup \{x\} \cup \{y_n : n \in \mathbb{N}\} \cup \{y_\infty\}$ (ZFC):** union of two open Hausdorff subspaces $H_1 = (\mathbb{N} \times \mathbb{N}) \cup \{x\}$ (Arens–Fort) and $H_2 = (\mathbb{N} \times \mathbb{N}) \cup \{y_n\} \cup \{y_\infty\} \cong (\omega + 1) \times (\omega + 1)$. Countable, `compact` (hence `weakly-locally-compact`), `locally-hausdorff`, `~locally-compact`.
- **$\kappa$ origins of a convergent sequence $X_\kappa = \mathbb{N} \sqcup \kappa$ (ZFC):** open neighbourhoods of $\alpha \in \kappa$ are $\{\alpha\} \cup (\mathbb{N} \setminus F)$ ($F$ finite). `locally-hausdorff`, `locally-compact`, `first-countable`, `separable`, `finitely-many-orbits` (2 orbits), arbitrarily large cardinality $\kappa$ (refuting `locally-hausdorff & countable-pi-character & density-at-most-c & finitely-many-orbits -> cardinality-at-most-c`).

## 7. Batch 3 local-homotopy and dispersion triage leads

- **$\operatorname{OpenExtension}(H)$ for the Hawaiian earring $H$ (ZFC):** the [open extension](../../content/operators/open-extension.md) adds a single closed point $\infty$ whose only open neighbourhood is the whole space. `t0`, `sober`, `well-filtered`, `strongly-choquet`, `coherent`, `compact` (hence `subparacompact`, `paracompact`, `k1-space`), `normal` (vacuously), `dim-at-most-one` ($\dim = 0$), `locally-path-connected`, `contractible` (hence `semilocally-simply-connected`), and `~locally-simply-connected` because $H$ is an open subspace (refuting `well-filtered & coherent & subparacompact & dim-at-most-one & lpc & slsc -> lsc` and `strongly-choquet & coherent & subparacompact & dim-at-most-one & lpc & slsc -> lsc`).
- **Cocountable coarsening at the apex of the cone over $H$.** Keep the usual open sets missing the apex and those containing it with countable complement. Investigate this as a $T_1$ example for the hypotheses involving coherence, well-filteredness, compactness and dimension at most one. Away from the apex the topology is unchanged. Every loop is still continuous for the original topology. Indeed, for a sequence failing to converge to the apex in the original compact metric cone, choose a subsequence outside a fixed open neighbourhood of the apex and then a convergent subsequence of it. That subsequence and its limit form a countable closed set missing the apex. Its complement rules out convergence in the coarser topology as well. Apply this to sequences in the parameter circle. Each loop therefore contracts in the usual cone and hence also in the coarser space. This gives semilocal simple connectivity. The usual radial contraction is discontinuous on the coarsened product domain. In coordinates with apex at radius zero, it sends $r$ to $(1-t)r$. Fix one ray and remove its point of radius $1/4$ from the target. The complement is open, but for $t$ near $1/2$ the preimages of that point have radii $1/(4(1-t))$. Every neighbourhood of the apex meets the segment swept out in any such time interval. Check local path connectedness and the other proposed hypotheses before using this example to test the role of compact generation.
- **Nested ellipses in a proposed $T_1$ quotient of the cone.** The aim is a space with a countable dispersion set, local path connectedness and semilocal simple connectivity in which local simple connectivity fails. Collapsing countably many concentric ellipses alone leaves a gap in the argument. An intermediate ellipse disjoint from the collapsed curves still gives a connected set after their images are deleted. A construction using further stages would have to separate these remaining sets as well.

## Formalisation status (2026-12-21)

After auditing all leads against `main` (`fcbacb6c9`) and the existing operator closures:

- **Already redundant on `main`:** `open-extension(hawaiian-earring)` (except `lc-one` and `lc`, now added), `closed-extension(menger-non-sigma-compact-real-set-size-d)`, `open-extension(closed-extension(discrete-supercontinuum))`, `one-point-compactification-pytkeev-reflection`, and the comb/free-abelian/upper-ray/compact-locally-Hausdorff leads already witnessed by named ZFC spaces on `main`.
- **Formalised as operator transfer theorems:**
  - `indiscrete-{continuum,power,super}-prod-weakly-first-countable` (§1),
  - `indiscrete-{double,countable-prod,continuum-prod,power-prod,super-prod}-collectionwise-hausdorff` (§6),
  - `indiscrete-{continuum-prod,power-prod,super-prod}-pseudonormal` (§6),
  - `indiscrete-double-finitely-many-orbits` and `indiscrete-double-torsion-homeomorphism-group` (§2),
  - Kolmogorov-invariant transfers across all five indiscrete-product operators for `r0`, `dim-at-most-one`, `finite-dimensional`, `aspherical`, `submetacompact`, `countable-fan-tightness`, `countable-strong-fan-tightness`, `w-space`, `alpha-3`, plus reflection of `alpha-1`, `alpha-1-5`, `alpha-2`, `alpha-4`,
  - `open-extension-lc-one` and `open-extension-lc` (§7 / §3),
  - `cocountable-coarsening-not-arc-connected` and `cocountable-coarsening-not-locally-arc-connected` (§6).
- **Formalised as existing-space profile completions:** `branch-fan/sequential.md` (§6), `cocountable-axis/hereditarily-lindelof.md` (§6), `point-plus-indiscrete-pair/strongly-locally-homogeneous.md` and `point-plus-indiscrete-pair/nontrivial-point-stabilizers.md` (§4).
- **Formalised as new base spaces (`TopologyByExample.Spaces.NonHausdorffCounterexamples`):** `origins-of-sequence-large` (§6), `cocountable-unit-interval` (§6), `indiscrete-pair-plus-left-ray-int` (§4), and `rigid-ray-plus-two-points` (§4).

---

*This note was written by Gemini (Google's AI model) and revised by Codex (OpenAI's AI model), both working under the direction of David R. MacIver.*
