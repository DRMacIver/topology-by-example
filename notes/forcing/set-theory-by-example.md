# Set Theory by Example (WIP Monograph)

Status: Superseded by the LaTeX WIP monograph at `monographs/wip/set-theory-by-example/` (v0.1.0,
compiled via `uv run python monographs/build.py set-theory-by-example --out-dir work/monographs`).
Kept as an early Markdown working note. All 46 resolved cells of the 4 × 12
simultaneous-satisfiability matrix, every ZFC implication cited below, and all 12 syntactic ZFC
independence theorems (24 unprovability theorems) are Lean-verified on branch
`hausdorff_compacta_forcing`, with zero `sorry`s and standard axioms only
(`propext`, `Classical.choice`, `Quot.sound`).

---

## 1. What This Monograph Is

In *Topology by Example*, we study general topology as a complete classification problem: given a
family of topological properties, we aim to settle every truth-value combination by either
constructing a **witness space** or proving a **general theorem** showing that no such space exists.

**Set Theory by Example** applies the exact same methodology one level deeper, to the set-theoretic
hypotheses that general topology depends on:

| *Topology by Example* | *Set Theory by Example* |
|---|---|
| Topological space `X` | Countable transitive model of ZFC (`M : CTM`) |
| Topological property (e.g., `Metrizable`, `Lindelof`) | Set-theoretic axiom (e.g., $\mathrm{CH}$, $\diamondsuit$, $\mathfrak{t} = \aleph_1$) |
| General theorem (`∀ X, P X → Q X`) | ZFC implication (`∀ M [TransitiveModel M], P M → Q M`) |
| Counterexample construction (e.g., Sorgenfrey plane) | Inner model or forcing extension ($L$, $M[G]$, iterated forcing) |
| Independence of two properties | Syntactic unprovability from first-order ZFC (`¬ Provable zfcTheory φ`) |

### How the Lean Formalization Works (in One Minute)

If you know graduate-level mathematics and are newer to forcing or Lean 4, here is the core setup
(for the full architectural tour, see [`design.md`](design.md)):

1. **Models as transitive sets:** A model of ZFC is represented as a countable transitive subset
   $M \subseteq \mathtt{ZFSet}.\{u\}$ satisfying every axiom of first-order ZFC (`M : CTM`). Because
   all models live inside the same ambient type `ZFSet.{u}`, an ordinal like $\omega_1^M$ is
   literally the same Lean term in $M$ and in a forcing extension $M[G]$—there are no coercions or
   embedding maps to juggle.
2. **Where the starting CTM comes from:** In Lean's type theory, Mathlib's `ZFSet.{u}` is already a
   genuine set-sized model of full ZFC in `Type (u + 1)`. Applying Downward Löwenheim–Skolem and the
   Mostowski Collapse yields a concrete starting `CTM`. Crucially, every forcing theorem itself is
   proved parametrically over an *arbitrary* `M : CTM` (making no use of how `M` was obtained).
3. **Forcing extensions $M[G]$:** Given a forcing poset $\mathbb{P} \in M$ and an $M$-generic filter
   $G \subseteq \mathbb{P}$ (which exists by the Rasiowa–Sikorski lemma since $M$ is countable), the
   generic extension $M[G] = \{\tau^G : \tau \in M^{\mathbb{P}}\}$ is proved to be a new `CTM`
   (`M.extend poset hG`) satisfying full ZFC via Kunen's weak forcing relation, the Definability
   Lemma, and the Truth Lemma.
4. **From models to genuine syntactic independence:** We also formalize a standard first-order
   Hilbert deduction calculus `Provable zfcTheory φ` for the language of set theory (`∈`, `=`) and
   prove **Soundness** (`Provable.satisfies_of_sentences`): if $\mathrm{ZFC} \vdash \varphi$, then
   $\varphi$ holds in *every* `CTM`. Therefore:
   - Exhibiting a `CTM` satisfying $\varphi$ proves $\mathrm{ZFC} \nvdash \neg\varphi$ ($\varphi$ is
     consistent with ZFC).
   - Exhibiting a `CTM` satisfying $\neg\varphi$ proves $\mathrm{ZFC} \nvdash \varphi$ ($\varphi$ is
     unprovable in ZFC).

This gives us two complementary things at once: **12 full ZFC-independence proofs** (24 syntactic
unprovability theorems) and **simultaneous-satisfiability profiles** showing which combinations of
axioms can hold together in the same mathematical universe.

---

## 2. The Twelve Set-Theoretic Axioms

Our topology library currently tracks **12 set-theoretic axioms** (defined in
`content/axioms/*.md`). They fall naturally into three families: **cardinal arithmetic** (6 axioms),
**cardinal characteristics of the continuum** (3 axioms), and **combinatorial principles on
$\omega_1$** (3 axioms).

### Group A: Cardinal Arithmetic (6 Axioms)

Here $\mathfrak{c} = 2^{\aleph_0} = |\mathcal{P}(\omega)| = |\mathbb{R}|$ denotes the cardinality of
the continuum, and $\aleph_\omega = \sup_{n < \omega} \aleph_n$ is the first singular limit cardinal.

1. **Continuum Hypothesis, $\mathrm{CH}$**
   ([`ch.md`](../../content/axioms/ch.md) · `CHIn`, `chSentence`):
   $\mathfrak{c} = \aleph_1$ (equivalently, $\mathcal{P}(\omega)$ injects into $\omega_1$).
   Every infinite subset of $\mathbb{R}$ is either countable or has the same size as $\mathbb{R}$.

2. **Continuum equals $\aleph_2$, $\mathfrak{c} = \aleph_2$**
   ([`continuum-aleph-two.md`](../../content/axioms/continuum-aleph-two.md) · `ContinuumEqAleph2In`,
   `continuumEqAleph2Sentence`):
   $|\mathcal{P}(\omega)| = \aleph_2$ (bijections/injections in both directions between
   $\mathcal{P}(\omega)$ and $\omega_2$). The mildest possible failure of $\mathrm{CH}$.

3. **Continuum exceeds $\aleph_2$, $\aleph_2 < \mathfrak{c}$**
   ([`continuum-above-aleph-two.md`](../../content/axioms/continuum-above-aleph-two.md) ·
   `ContinuumGtAleph2In`, `continuumGtAleph2Sentence`):
   $\mathcal{P}(\omega)$ does not inject into $\omega_2$; equivalently $\aleph_3 \le \mathfrak{c}$.

4. **Continuum is at least $\aleph_\omega$, $\aleph_\omega \le \mathfrak{c}$**
   ([`continuum-at-least-aleph-omega.md`](../../content/axioms/continuum-at-least-aleph-omega.md) ·
   `ContinuumGeAlephOmegaIn`, `continuumGeAlephOmegaSentence`):
   $\aleph_\omega$ injects into $\mathcal{P}(\omega)$. Because König's theorem rules out
   $\mathfrak{c} = \aleph_\omega$ (see "ZFC Implications Between the Twelve Axioms" below), this
   actually forces $\mathfrak{c} \ge \aleph_{\omega+1}$!

5. **Power set of the continuum is at least $\aleph_\omega$, $\aleph_\omega \le 2^{\mathfrak{c}}$**
   ([`power-continuum-at-least-aleph-omega.md`](../../content/axioms/power-continuum-at-least-aleph-omega.md)
   · `PowerContinuumGeAlephOmegaIn`, `powerContinuumGeAlephOmegaSentence`):
   $\aleph_\omega$ injects into $\mathcal{P}(\mathcal{P}(\omega))$. This is strictly weaker than
   $\aleph_\omega \le \mathfrak{c}$: in fact it is consistent with $\mathrm{CH}$ (when $2^{\aleph_0}
   = \aleph_1$ while $2^{\aleph_1} \ge \aleph_\omega$).

6. **Power of $\aleph_1$ equals the continuum, $2^{\aleph_1} = \mathfrak{c}$**
   ([`continuum-power-aleph-one.md`](../../content/axioms/continuum-power-aleph-one.md) ·
   `PowerAleph1EqContinuumIn`, `powerAleph1EqContinuumSentence`):
   $\mathcal{P}(\omega_1)$ injects into $\mathcal{P}(\omega)$ (since $\omega \subseteq \omega_1$
   always gives the reverse inequality $\mathfrak{c} \le 2^{\aleph_1}$). Notice this is the negation
   of the weak continuum hypothesis $2^{\aleph_0} < 2^{\aleph_1}$ (and immediately implies
   $\neg\mathrm{CH}$ by Cantor's theorem, since $\mathrm{CH}$ gives $2^{\aleph_1} = 2^{\mathfrak{c}}
   > \mathfrak{c}$). In topology, $2^{\aleph_1} = \mathfrak{c}$ is famous as the cardinal-arithmetic
   obstruction in Jones's lemma / normal Moore space arguments.

### Group B: Cardinal Characteristics of the Continuum (3 Axioms)

Cardinal characteristics measure "how many reals/functions/sets are needed" to witness an
uncountable combinatorial phenomenon on $\omega$. All of them lie between $\aleph_1$ and
$\mathfrak{c}$ in ZFC, so under $\mathrm{CH}$ they all collapse to $\aleph_1 = \mathfrak{c}$; when
$\mathrm{CH}$ fails, they can separate.

7. **The bounding number is $\aleph_1$, $\mathfrak{b} = \aleph_1$**
   ([`bounding-number-aleph-one.md`](../../content/axioms/bounding-number-aleph-one.md) ·
   `BoundingNumberEqAleph1In`, `boundingNumberEqAleph1Sentence`):
   For $f, g \in \omega^\omega$, write $f \le^* g$ if $f(n) \le g(n)$ for all sufficiently large
   $n \in \omega$. A family $\mathcal{F} \subseteq \omega^\omega$ is *unbounded* if no single
   $g \in \omega^\omega$ satisfies $f \le^* g$ for all $f \in \mathcal{F}$. The **bounding number**
   $\mathfrak{b}$ is the least cardinality of an unbounded family; $\mathfrak{b} = \aleph_1$ asserts
   there is an unbounded family of size $\le \aleph_1$ (a countable family is always bounded by a
   diagonal function, so $\aleph_1 \le \mathfrak{b} \le \mathfrak{c}$ in ZFC).

8. **The tower number is $\aleph_1$, $\mathfrak{t} = \aleph_1$**
   ([`tower-number-aleph-one.md`](../../content/axioms/tower-number-aleph-one.md) ·
   `TowerNumberEqAleph1In`, `towerNumberEqAleph1Sentence`):
   For infinite subsets $A, B \subseteq \omega$, write $A \subseteq^* B$ (*almost contained*) if
   $A \setminus B$ is finite, and $A \subsetneq^* B$ if $A \subseteq^* B$ and $B \setminus A$ is
   infinite. A **tower** of ordinal length $\kappa$ is a $\subsetneq^*$-decreasing sequence
   $(T_\alpha)_{\alpha < \kappa}$ of infinite subsets of $\omega$ with no infinite
   *pseudo-intersection* (no infinite $S \subseteq \omega$ with $S \subseteq^* T_\alpha$ for all
   $\alpha < \kappa$). The **tower number** $\mathfrak{t}$ is the least length of a tower;
   $\mathfrak{t} = \aleph_1$ asserts that an $\omega_1$-tower exists. In ZFC,
   $\aleph_1 \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{c}$. (Towers drive constructions like
   Franklin–Rajagopalan spaces and $\Psi$-spaces.)

9. **The tower number equals the continuum, $\mathfrak{t} = \mathfrak{c}$**
   ([`tower-number-continuum.md`](../../content/axioms/tower-number-continuum.md) ·
   `TowerNumberEqContinuumIn`, `towerNumberEqContinuumSentence`):
   Every tower has length $\ge \mathfrak{c}$ (equivalently, every $\subsetneq^*$-decreasing chain
   of infinite subsets of $\omega$ of length $< \mathfrak{c}$ admits an infinite
   pseudo-intersection).

### Group C: Combinatorial Principles on $\omega_1$ (3 Axioms)

These axioms assert (or deny) the existence of sophisticated guessing sequences or pathological
trees of height $\omega_1$—central tools for constructing Dowker spaces, S-spaces, L-spaces, and
compact linearly ordered counterexamples.

10. **Jensen's Diamond, $\diamondsuit$**
    ([`diamond.md`](../../content/axioms/diamond.md) · `DiamondIn`, `diamondSentence`):
    There is a sequence $(D_\alpha)_{\alpha < \omega_1}$ with $D_\alpha \subseteq \alpha$ such that
    for *every* $A \subseteq \omega_1$, the set $\{\alpha < \omega_1 : A \cap \alpha = D_\alpha\}$
    is *stationary* (meets every closed unbounded subset of $\omega_1$). Intuitively, $\diamondsuit$
    is a "transfinite oracle" that predicts every subset of $\omega_1$ stationarily often from its
    initial segments. It implies $\mathrm{CH}$ (even every $A \subseteq \omega$ must appear as
    $D_\alpha$ for some $\alpha \ge \omega$), and is strictly stronger than $\mathrm{CH}$.

11. **Existence of a normal binary Souslin tree**
    ([`binary-souslin-tree.md`](../../content/axioms/binary-souslin-tree.md) ·
    `ExistsBinarySouslinTreeIn`, `existsBinarySouslinTreeSentence`):
    There is a tree $T \subseteq 2^{<\omega_1}$ of height $\omega_1$ (closed under initial segments,
    binary-splitting at every node, and normal—every node has extensions at every higher countable
    level) with **no uncountable antichain** (hence also no uncountable branch). Equivalently,
    **Souslin's Hypothesis ($\mathrm{SH}$) fails**: there exists a non-separable complete dense
    linear order satisfying the countable chain condition (a Souslin line).

12. **Club guessing with cofinal intersections, $\clubsuit^*$**
    ([`club-guessing-star.md`](../../content/axioms/club-guessing-star.md) · `ClubGuessingStarIn`,
    `clubGuessingStarSentence`):
    There is a *ladder system* $(L_\alpha)_{\alpha \in \mathrm{Lim}(\omega_1)}$ assigning to each
    nonzero countable limit ordinal $\alpha < \omega_1$ a strictly increasing $\omega$-sequence
    $L_\alpha : \omega \to \alpha$ cofinal in $\alpha$, such that for every uncountable
    $A \subseteq \omega_1$, the set
    $$\{\alpha \in \mathrm{Lim}(\omega_1) : \operatorname{ran}(L_\alpha) \cap A \text{ is cofinal in } \alpha\}$$
    contains a **club** (closed unbounded subset of $\omega_1$). Introduced by Chris Good (1996) to
    construct separable Dowker manifolds and used in our Dowker-space formalizations. Unlike
    $\diamondsuit$, $\clubsuit^*$ does *not* imply $\mathrm{CH}$ (though it follows from
    $\diamondsuit^*$ in $L$).

---

### ZFC Implications Between the Twelve Axioms

Before building any models, ZFC already rules out large swathes of the $2^{12} = 4{,}096$ truth
tables. Every arrow below is proved in Lean over an arbitrary `[TransitiveModel M]`:

```mermaid
flowchart TD
    GCH["GCH (holds in L)"] --> CH["CH (𝔠 = ℵ₁)"]
    GCH --> notPowGe["¬ (ℵ_ω ≤ 2^𝔠)"]
    DS["♢* (holds in L)"] --> D["♢"]
    DS --> Club["♣*"]
    D --> CH
    D --> ST["Binary Souslin tree"]
    CH --> B1["𝔟 = ℵ₁"]
    CH --> T1["𝔱 = ℵ₁"]
    CH --> TC["𝔱 = 𝔠"]
    CH --> notC2["¬ (𝔠 = ℵ₂)"]
    CH --> notGt2["¬ (ℵ₂ < 𝔠)"]
    CH --> notGeA["¬ (ℵ_ω ≤ 𝔠)"]
    CH --> notP1["¬ (2^{ℵ₁} = 𝔠)"]
    GeA["ℵ_ω ≤ 𝔠"] --> Gt2["ℵ₂ < 𝔠"]
    GeA --> PowGe["ℵ_ω ≤ 2^𝔠"]
    Gt2 --> notC2
    Gt2 --> notCH["¬ CH"]
    C2["𝔠 = ℵ₂"] --> notCH
    C2 --> notGt2
    P1["2^{ℵ₁} = 𝔠"] --> notCH
    MA["MA(ℵ₁) (Model 4)"] --> notB1["¬ (𝔟 = ℵ₁)"]
    MA --> notT1["¬ (𝔱 = ℵ₁)"]
    MA --> notST["¬ Binary Souslin tree"]
    MA --> notClub["¬ ♣*"]
```

In addition, three multi-premise ZFC theorems play key roles in filling out our matrix:

- **$\neg\mathrm{CH} \wedge \mathfrak{t} = \aleph_1 \implies \neg(\mathfrak{t} = \mathfrak{c})$**
  (`not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn`):
  an $\omega_1$-tower witnesses $\mathfrak{t} \le \aleph_1 < \mathfrak{c}$.
- **$\neg(\mathfrak{t} = \aleph_1) \wedge \mathfrak{c} \le \aleph_2 \implies \mathfrak{t} = \mathfrak{c}$**
  (`towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2`):
  any tower of ordinal length $\kappa \hookrightarrow \omega_1$ cannot have countable cofinality
  (a diagonal construction would produce a pseudo-intersection), so an increasing $\omega_1$-sequence
  cofinal in $\kappa$ extracts an $\omega_1$-tower (`exists_omega1_tower_of_tower_le_aleph1`). Thus
  $\neg(\mathfrak{t} = \aleph_1)$ forces every tower to have length $\ge \aleph_2 \ge \mathfrak{c}$.
- **König's theorem: $\mathfrak{c} \ne \aleph_\omega$**
  (`konig_not_hasInjectionIn_powersetIn_omega_alephOmegaIn`):
  if $\mathcal{P}(\omega)$ injected into $\aleph_\omega = \bigcup_{n < \omega} \aleph_n$, we could
  partition $\mathcal{P}(\omega)$ into countably many pieces of size $< \mathfrak{c}$, contradicting
  König's diagonalization (`cf(2^{\aleph_0}) > \omega`). Hence whenever $\aleph_\omega \le
  \mathfrak{c}$, we automatically get $\aleph_{\omega+1} \le \mathfrak{c}$.

---

## 3. Simultaneous-Satisfiability Matrix & ZFC Independence

### The 4 × 12 Model Profile Table (46 / 48 Cells Lean-Verified)

Each row is a Lean-verified countable transitive model of ZFC; each cell records whether the axiom
is proved **true (`T`)**, proved **false (`F`)**, or **currently open in our Lean development (`?`)**.

| Model | $\mathrm{CH}$ | $\mathfrak{c}=\aleph_2$ | $\aleph_2<\mathfrak{c}$ | $\aleph_\omega\le\mathfrak{c}$ | $\aleph_\omega\le 2^{\mathfrak{c}}$ | $2^{\aleph_1}=\mathfrak{c}$ | $\mathfrak{b}=\aleph_1$ | $\mathfrak{t}=\aleph_1$ | $\mathfrak{t}=\mathfrak{c}$ | $\diamondsuit$ | Souslin | $\clubsuit^*$ | Lean Profile Theorem |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|---|
| **1. $L$** (Constructible) | **T** | F | F | F | F | F | **T** | **T** | **T** | **T** | **T** | **T** | [`exists_ctm_model1_L_profile`](../../lean/TopologyByExample/Forcing/Examples/ModelProfiles.lean) |
| **2. $L[\mathrm{Add}(\omega, \omega_2)]$** | F | **T** | F | F | F | **T** | **T** | **T** | F | F | **T** | ? | [`exists_ctm_model2_cohen_aleph2_profile`](../../lean/TopologyByExample/Forcing/Examples/ModelProfiles.lean) |
| **3. $L[\mathrm{Add}(\omega, \aleph_\omega)]$** | F | F | **T** | **T** | **T** | **T** | **T** | **T** | F | F | **T** | ? | [`exists_ctm_model3_cohen_alephOmega_profile`](../../lean/TopologyByExample/Forcing/Examples/ModelProfiles.lean) |
| **4. Solovay–Tennenbaum $\mathrm{MA}(\aleph_1)$** | F | **T** | F | F | F | **T** | F | F | **T** | F | F | F | [`exists_ctm_model4_ma_aleph1_profile`](../../lean/TopologyByExample/Forcing/Examples/ModelProfiles.lean) |

**What these four models already separate:**
- **Every single one of the 12 axioms** takes both `T` and `F` across these four models—giving full
  syntactic ZFC independence for all 12 axioms (see table below).
- **Cardinal arithmetic vs. combinatorics:** Models 2 and 4 have the **exact same cardinal
  arithmetic** ($\mathfrak{c} = 2^{\aleph_1} = \aleph_2$, $2^{\mathfrak{c}} = \aleph_3 <
  \aleph_\omega$), yet disagree on **every single cardinal characteristic and combinatorial
  principle** that is decided ($\mathfrak{b} = \aleph_1$, $\mathfrak{t} = \aleph_1$,
  $\mathfrak{t} = \mathfrak{c}$, Souslin tree)!
- **Separating $\mathfrak{t} = \mathfrak{c}$ from $\mathrm{CH}$:** Model 4 satisfies $\mathfrak{t} =
  \mathfrak{c}$ with $\neg\mathrm{CH}$ ($\mathfrak{t} = \mathfrak{c} = \aleph_2$), while Models 2
  and 3 satisfy $\mathfrak{t} = \aleph_1 < \mathfrak{c}$.
- **Separating Souslin trees from $\diamondsuit$ and $\mathrm{CH}$:** Models 2 and 3 both have a
  normal binary Souslin tree while refuting $\mathrm{CH}$ and $\diamondsuit$.
- **Coverage of `content/consistency.yaml`:** Our topology studies explicitly require 4 multi-axiom
  joint consistency combinations in [`content/consistency.yaml`](../../content/consistency.yaml).
  Three of the four are now directly witnessed by Lean-verified models:
  1. `[continuum-at-least-aleph-omega, power-continuum-at-least-aleph-omega]` ($\aleph_\omega \le \mathfrak{c} \wedge \aleph_\omega \le 2^{\mathfrak{c}}$) — **Model 3**
  2. `[~continuum-at-least-aleph-omega, ~power-continuum-at-least-aleph-omega]` ($\mathfrak{c} < \aleph_\omega \wedge 2^{\mathfrak{c}} < \aleph_\omega$) — **Models 1, 2, 4**
  3. `[bounding-number-aleph-one, ~ch]` ($\mathfrak{b} = \aleph_1 \wedge \neg\mathrm{CH}$) — **Models 2, 3**
  4. `[~continuum-at-least-aleph-omega, power-continuum-at-least-aleph-omega]` ($\mathfrak{c} < \aleph_\omega \wedge \aleph_\omega \le 2^{\mathfrak{c}}$) — **not yet realized** (needs Easton-style forcing adding
     subsets of $\omega_1$ while preserving $\mathrm{CH}$; see Section 6).

### Complete ZFC Independence Table (12 / 12 Axioms)

Every row below corresponds to a Lean theorem `<axiom>_independent_of_zfc : ¬ Provable zfcTheory φ ∧ ¬ Provable zfcTheory (.not φ)` in [`Certificates/`](../../lean/TopologyByExample/Forcing/Certificates/Axioms.lean):

| # | Axiom $\varphi$ | Witness for $\mathrm{ZFC} \nvdash \neg\varphi$ | Witness for $\mathrm{ZFC} \nvdash \varphi$ | Lean Independence Theorem |
|---|---|---|---|---|
| 1 | $\mathrm{CH}$ | Model 1 ($L$) | Models 2, 3, 4 | `ch_independent_of_zfc` |
| 2 | $\mathfrak{c} = \aleph_2$ | Models 2, 4 | Models 1, 3 | `continuumEqAleph2_independent_of_zfc` |
| 3 | $\aleph_2 < \mathfrak{c}$ | Model 3 | Models 1, 2, 4 | `continuumGtAleph2_independent_of_zfc` |
| 4 | $\aleph_\omega \le \mathfrak{c}$ | Model 3 | Models 1, 2, 4 | `continuumGeAlephOmega_independent_of_zfc` |
| 5 | $\aleph_\omega \le 2^{\mathfrak{c}}$ | Model 3 | Models 1, 2, 4 | `powerContinuumGeAlephOmega_independent_of_zfc` |
| 6 | $2^{\aleph_1} = \mathfrak{c}$ | Models 2, 3, 4 | Model 1 ($L$) | `powerAleph1EqContinuum_independent_of_zfc` |
| 7 | $\mathfrak{b} = \aleph_1$ | Models 1, 2, 3 | Model 4 ($\mathrm{MA}(\aleph_1)$) | `boundingNumberEqAleph1_independent_of_zfc` |
| 8 | $\mathfrak{t} = \aleph_1$ | Models 1, 2, 3 | Model 4 ($\mathrm{MA}(\aleph_1)$) | `towerNumberEqAleph1_independent_of_zfc` |
| 9 | $\mathfrak{t} = \mathfrak{c}$ | Models 1, 4 | Models 2, 3 | `towerNumberEqContinuum_independent_of_zfc` |
| 10 | $\diamondsuit$ | Model 1 ($L$) | Models 2, 3, 4 | `diamond_independent_of_zfc` |
| 11 | Binary Souslin tree | Models 1, 2, 3 | Model 4 ($\mathrm{MA}(\aleph_1)$) | `existsBinarySouslinTree_independent_of_zfc` |
| 12 | $\clubsuit^*$ | Model 1 ($L$) | Model 4 ($\mathrm{MA}(\aleph_1)$) | `clubGuessingStar_independent_of_zfc` |

---

## 4. Model Studies: Why Each Axiom Holds or Fails

Before the four flagship models, the library also includes two standalone warm-up forcings that test
and exercise the core engine:
- **Basic Cohen forcing** ([`cohenPoset`](../../lean/TopologyByExample/Forcing/Cohen/Poset.lean)):
  $\mathrm{Add}(\omega, \omega_2)$ over an arbitrary `CTM`, giving Cohen's original proof of
  $\mathrm{ZFC} \nvdash \mathrm{CH}$.
- **Collapse of the continuum** ([`collapsePoset`](../../lean/TopologyByExample/Forcing/Collapse/CH.lean)):
  the $\sigma$-closed poset of countable partial functions from $\omega_1^M$ to
  $\mathcal P^M(\omega)$. It adds no reals and forces $\mathrm{CH}$.

We now walk through the four flagship models in detail.

---

### Model 1: Gödel's Constructible Universe $L$ (12 / 12 cells)

**Construction.** Starting from any countable transitive model $M$, we build Gödel's constructible
hierarchy $L_\alpha$ inside $M$ by transfinite recursion: $L_0 = \emptyset$, $L_{\alpha+1} =
\operatorname{Def}(L_\alpha)$ (all first-order definable subsets of $L_\alpha$ with parameters), and
$L_\lambda = \bigcup_{\alpha < \lambda} L_\alpha$ at limits
([`Constructible/CountableModel.lean`](../../lean/TopologyByExample/Forcing/Constructible/CountableModel.lean)). The
class $L^M = \bigcup_{\alpha \in \mathrm{Ord}^M} L_\alpha$ is itself a countable transitive model of
$\mathrm{ZFC} + V = L$ (`exists_ctm_axL`).

**Core structural engine: Condensation.** The key theorem about $L$ is Gödel's **Condensation
Lemma** ([`Constructible/Condensation.lean`](../../lean/TopologyByExample/Forcing/Constructible/Condensation.lean)):
if $X \prec L_\beta$ is an elementary submodel of a limit level $L_\beta$, then the Mostowski
collapse of $X$ is literally $L_\gamma$ for some ordinal $\gamma \le \beta$.

**Why each axiom holds or fails in $L$**
([`Constructible/Consequences.lean`](../../lean/TopologyByExample/Forcing/Constructible/Consequences.lean),
[`exists_ctm_model1_L_profile`](../../lean/TopologyByExample/Forcing/Examples/ModelProfiles.lean)):

- **$\mathrm{GCH}$ (hence $\mathrm{CH}$ is T, and $\mathfrak{c} = \aleph_2$, $\aleph_2 < \mathfrak{c}$,
  $\aleph_\omega \le \mathfrak{c}$, $\aleph_\omega \le 2^{\mathfrak{c}}$, $2^{\aleph_1} = \mathfrak{c}$
  are all F):**
  By Condensation, every subset $A \subseteq \kappa$ in $L$ lies inside some $L_\beta$ with
  $|\beta| \le \kappa$, so $\mathcal{P}^L(\kappa) \subseteq L_{\kappa^+}$ and
  $|\mathcal{P}^L(\kappa)| = \kappa^+$ (`gchIn_of_satisfies_axL`). In particular, $\mathfrak{c} =
  \aleph_1$ and $2^{\mathfrak{c}} = 2^{\aleph_1} = \aleph_2 < \aleph_\omega$.
- **$\mathfrak{b} = \aleph_1$, $\mathfrak{t} = \aleph_1$, $\mathfrak{t} = \mathfrak{c}$ (all T):**
  All three follow purely in ZFC from $\mathrm{CH}$: $\omega^\omega$ itself is an unbounded family
  of size $\aleph_1$, and a transfinite diagonalization of length $\omega_1$ builds an
  $\omega_1$-tower, while every tower has uncountable length $\ge \aleph_1 = \mathfrak{c}$.
- **$\diamondsuit^*$ and $\diamondsuit$ (T):**
  Using the canonical definable well-ordering $<_L$ of $L$, at each countable ordinal $\alpha <
  \omega_1$ we take the $<_L$-least pair $(A_\alpha, C_\alpha)$ witnessing a potential failure of
  $\diamondsuit$ at $\alpha$ (or more strongly, for $\diamondsuit^*$, we collect all bounded subsets
  captured by countable elementary submodels collapsing to $L_\alpha$). Condensation shows that
  every $A \subseteq \omega_1$ is guessed on a club of countable levels by $\diamondsuit^*$
  (`diamondStarIn_of_satisfies_axL`), which immediately implies $\diamondsuit$
  (`diamondStarIn_implies_diamondIn`).
- **Binary Souslin tree (T):**
  From $\diamondsuit$, Jensen's classic construction builds a normal binary tree $T \subseteq
  2^{<\omega_1}$ level by level, using $D_\alpha$ at each limit level $\alpha$ to seal every
  maximal antichain of $T \upharpoonright \alpha$ so that it remains maximal in all of $T$
  (`diamondIn_implies_existsBinarySouslinTreeIn` in
  [`Combinatorics/SouslinTree/Diamond.lean`](../../lean/TopologyByExample/Forcing/Combinatorics/SouslinTree/Diamond.lean)).
- **$\clubsuit^*$ (T):**
  From $\diamondsuit^*$, we code countable families of countable subsets of $\alpha$ into a single
  ladder $L_\alpha$ cofinal in $\alpha$ so that any uncountable $A \subseteq \omega_1$ is caught
  cofinally on a club (`diamondStarIn_implies_clubGuessingStarIn` in
  [`Combinatorics/ClubGuessing.lean`](../../lean/TopologyByExample/Forcing/Combinatorics/ClubGuessing.lean)).

---

### Model 2: Adding $\aleph_2$ Cohen Reals, $L[\mathrm{Add}(\omega, \omega_2)]$ (11 / 12 cells)

**Construction.** Starting from a `CTM` $M_0 \models \mathrm{GCH} + \diamondsuit$ (specifically
Model 1, $L$), we force with the Cohen poset $\mathbb{P} = \mathrm{Add}(\omega, \omega_2)^{M_0}$
consisting of all finite partial functions $p : \omega_2^{M_0} \times \omega \rightharpoonup 2$,
ordered by reverse inclusion ($q \le p \iff p \subseteq q$). A generic filter $G$ produces
$\omega_2^{M_0}$ mutually generic Cohen reals $c_\alpha : \omega \to 2$ ($\alpha < \omega_2^{M_0}$).

**Why $\mathbb{P}$ preserves cardinals.** By the **$\Delta$-system lemma**
([`delta_system_lemma`](../../lean/TopologyByExample/Forcing/Combinatorics/DeltaSystem.lean)), any
uncountable family of finite partial functions can be thinned to an uncountable subfamily whose
domains form a $\Delta$-system with a finite root $r$; since there are only finitely many functions
$r \to 2$, infinitely many conditions agree on $r$ and are pairwise compatible. Thus $\mathbb{P}$
satisfies the **countable chain condition (ccc)** (`cohenPoset_hasCCC`)—in fact, the stronger
property **precaliber $\aleph_1$** (`cohenPoset_precaliber_aleph1`), meaning every uncountable
subset of $\mathbb{P}$ contains an uncountable *centered* (pairwise compatible) subfamily. Every ccc
forcing preserves all cardinals and cofinalities (`ccc_preserves_cardinals`).

**Why each axiom holds or fails in $L[\mathrm{Add}(\omega, \omega_2)]$**
([`Cohen/AlephTwo.lean`](../../lean/TopologyByExample/Forcing/Cohen/AlephTwo.lean),
[`exists_ctm_model2_cohen_aleph2_profile`](../../lean/TopologyByExample/Forcing/Examples/ModelProfiles.lean)):

- **$\mathfrak{c} = \aleph_2$ (T), $\mathrm{CH}$ (F), $\aleph_2 < \mathfrak{c}$ (F),
  $\aleph_\omega \le \mathfrak{c}$ (F):**
  By density, the $\omega_2$ Cohen reals $c_\alpha$ are pairwise distinct, giving $\aleph_2 \le
  \mathfrak{c}$. For the upper bound, every subset of $\omega$ in $M_0[G]$ has a *nice name*
  determined by a function $\omega \to \operatorname{Antichains}^{M_0}(\mathbb{P})$. Since
  $\mathbb{P}$ is ccc and $|\mathbb{P}| = \aleph_2$, each antichain is a countable subset of
  $\mathbb{P}$; under $\mathrm{GCH}$ in $M_0$, there are at most $\aleph_2^{\aleph_0} = \aleph_2$
  antichains, hence at most $\aleph_2^{\aleph_0} = \aleph_2$ nice names for reals! Thus
  $\mathfrak{c} = \aleph_2$.
- **$2^{\aleph_1} = \mathfrak{c}$ (T) and $\aleph_\omega \le 2^{\mathfrak{c}}$ (F):**
  The exact same nice-name calculation (`ccc_aleph2_poset_cardinal_bounds`) bounds
  $|\mathcal{P}(\omega_1)| \le \aleph_2^{\aleph_1} = \aleph_2 = \mathfrak{c}$ (since
  $\mathrm{GCH}$ in $M_0$ gives $2^{\aleph_1} = \aleph_2$ and hence $\aleph_2^{\aleph_1} = \aleph_2$)
  and $|\mathcal{P}(\omega_2)| \le \aleph_2^{\aleph_2} = \aleph_3$ (using $2^{\aleph_2} = \aleph_3$
  in $M_0$). Therefore $2^{\mathfrak{c}} = 2^{\aleph_2} \le \aleph_3 < \aleph_\omega$.
- **$\mathfrak{b} = \aleph_1$ (T):**
  Even though we added $\aleph_2$ new reals, Cohen forcing **never adds a dominating real**
  (`cohenPoset_preserves_boundingNumberEqAleph1`). Any function $g \in \omega^\omega \cap M_0[G]$
  has a nice name whose antichains use only a *countable* set $I \subseteq \omega_2$ of coordinates.
  Since $\mathrm{Add}(\omega, I)$ is countable, we can diagonalize in $M_0$ over all conditions
  $r \in \mathrm{Add}(\omega, I)$ to construct a single ground-model function $f \in \omega^\omega
  \cap M_0$ that beats $g$ infinitely often! Thus $\omega^\omega \cap M_0$ (which has size
  $\aleph_1$ by $\mathrm{CH}^{M_0}$) remains an unbounded family in $M_0[G]$.
- **$\mathfrak{t} = \aleph_1$ (T) and $\mathfrak{t} = \mathfrak{c}$ (F):**
  For the same countable-support reason, any ground-model $\omega_1$-tower $T \in M_0$ survives in
  $M_0[G]$ (`cohenPoset_preserves_omega1_tower`): a purported pseudo-intersection $\dot{S}$ depends
  on only a countable coordinate set $I$, and for each $r \in \mathrm{Add}(\omega, I)$ the set
  $A_r = \{n \in \omega : \exists u \le r,\, u \Vdash n \in \dot{S}\}$ lies in $M_0$ and cannot be
  almost contained in every $T_\alpha$. Hence $\mathfrak{t} = \aleph_1 < \aleph_2 = \mathfrak{c}$.
- **$\diamondsuit$ (F):** Immediate from $\neg\mathrm{CH}$, since $\diamondsuit \implies \mathrm{CH}$.
- **Binary Souslin tree (T):**
  Any normal binary Souslin tree $T \in M_0$ (from $\diamondsuit^{M_0}$) remains a Souslin tree in
  $M_0[G]$ (`cohenPoset_preserves_binarySouslinTree`). If $p_0 \Vdash \dot{A}$ is an uncountable
  antichain in $T$, we choose conditions $p_\alpha \le p_0$ forcing distinct nodes
  $t_\alpha \in T$ into $\dot{A}$ for each $\alpha < \omega_1$. Because $\mathrm{Add}(\omega, \kappa)$
  has **precaliber $\aleph_1$**, we thin to an uncountable pairwise-compatible subfamily
  $\{p_\alpha : \alpha \in U\}$; any two compatible conditions force their chosen nodes $t_\alpha,
  t_\beta$ to be incomparable in $T$, yielding an uncountable antichain $\{t_\alpha : \alpha \in U\}
  \in M_0$, contradiction!
- **$\clubsuit^*$ (?):** Currently open in our Lean development; see Section 5.

---

### Model 3: Adding $\aleph_\omega$ Cohen Reals, $L[\mathrm{Add}(\omega, \aleph_\omega)]$ (11 / 12 cells)

**Construction.** Starting from $M_0 = L \models \mathrm{GCH} + \diamondsuit$, we force with
$\mathbb{P} = \mathrm{Add}(\omega, \aleph_\omega)^{M_0}$.

**The cardinal-arithmetic twist (König's theorem).** One might naively guess that adding
$\aleph_\omega$ Cohen reals makes $\mathfrak{c} = \aleph_\omega$. That is **impossible in ZFC**!
By König's theorem (`konig_not_hasInjectionIn_powersetIn_omega_alephOmegaIn`), the continuum cannot
have countable cofinality ($\mathrm{cf}(\mathfrak{c}) > \omega$), whereas $\mathrm{cf}(\aleph_\omega)
= \omega$. Since $\mathbb{P}$ is ccc, $\aleph_\omega^{M_0[G]} = \aleph_\omega^{M_0}$ and
$\aleph_{\omega+1}^{M_0[G]} = \aleph_{\omega+1}^{M_0}$; hence adding $\aleph_\omega$ Cohen reals
actually forces $\mathfrak{c} \ge \aleph_{\omega+1}$, and nice-name counting caps both
$\mathfrak{c}$ and $2^{\aleph_1}$ at $\aleph_{\omega+1}$!

**Why each axiom holds or fails in $L[\mathrm{Add}(\omega, \aleph_\omega)]$**
([`Cohen/AlephOmega.lean`](../../lean/TopologyByExample/Forcing/Cohen/AlephOmega.lean),
[`exists_ctm_model3_cohen_alephOmega_profile`](../../lean/TopologyByExample/Forcing/Examples/ModelProfiles.lean)):

- **$\aleph_\omega \le \mathfrak{c}$ (T), $\aleph_2 < \mathfrak{c}$ (T),
  $\aleph_\omega \le 2^{\mathfrak{c}}$ (T), $\mathrm{CH}$ (F), $\mathfrak{c} = \aleph_2$ (F):**
  The $\aleph_\omega$ distinct Cohen reals give $\aleph_\omega \le \mathfrak{c}$, which immediately
  implies $\aleph_2 < \mathfrak{c}$, $\aleph_\omega \le 2^{\mathfrak{c}}$, $\neg\mathrm{CH}$, and
  $\mathfrak{c} \ne \aleph_2$ (`cohenPoset_alephOmega_axioms`).
- **$2^{\aleph_1} = \mathfrak{c}$ (T):**
  Even though $\mathfrak{c}$ jumped past $\aleph_\omega$, we *still* have $2^{\aleph_1} =
  \mathfrak{c}$ (`cohenPoset_alephOmega_powerAleph1EqContinuum`)! Why? By König's theorem,
  $\aleph_{\omega+1} \le \mathfrak{c}$. On the other hand, every subset of $\omega_1$ has a nice
  name given by a function $\omega_1 \to \operatorname{Antichains}(\mathrm{Add}(\omega,
  \aleph_\omega))$. Each antichain is a countable sequence in $\aleph_\omega$, so currying embeds
  all nice names for $\mathcal{P}(\omega_1)$ into functions $(\omega_1 \times \omega) \to
  \aleph_\omega$, whose cardinality in $M_0 \models \mathrm{GCH}$ is at most
  $|\mathcal{P}(\aleph_\omega)| = \aleph_{\omega+1}$. Thus $\aleph_{\omega+1} \le \mathfrak{c} \le
  2^{\aleph_1} \le \aleph_{\omega+1}$, forcing $2^{\aleph_1} = \mathfrak{c} = \aleph_{\omega+1}$!
- **$\mathfrak{b} = \aleph_1$ (T), $\mathfrak{t} = \aleph_1$ (T), $\mathfrak{t} = \mathfrak{c}$
  (F), $\diamondsuit$ (F), Binary Souslin tree (T):**
  Our three Cohen preservation theorems (`cohenPoset_preserves_boundingNumberEqAleph1`,
  `cohenPoset_preserves_omega1_tower`, `cohenPoset_preserves_binarySouslinTree`) are proved
  uniformly for *any* index set $\kappa \in M_0$, so they apply verbatim to $\kappa = \aleph_\omega$!
- **$\clubsuit^*$ (?):** Currently open in our Lean development; see Section 5.

---

### Model 4: The Solovay–Tennenbaum $\mathrm{MA}(\aleph_1)$ Model (12 / 12 cells)

**What $\mathrm{MA}(\aleph_1)$ says.** **Martin's Axiom at $\aleph_1$** (`MartinAxiomAleph1In`)
asserts that for every ccc forcing poset $\mathbb{Q}$ of size $\le \aleph_1$ and every family
$\mathcal{D}$ of at most $\aleph_1$ dense subsets of $\mathbb{Q}$, there exists a filter
$H \subseteq \mathbb{Q}$ meeting every $D \in \mathcal{D}$. (Note: Rasiowa–Sikorski gives this for
$\aleph_0$ dense sets in ZFC; $\mathrm{MA}(\aleph_1)$ pushes Rasiowa–Sikorski up by one cardinal,
which is why it acts as a "generic-filter factory" inside the model itself.)

**Construction.** Starting from $M_0 = L \models \mathrm{GCH}$, we perform a **finite-support
ccc iteration** $\langle \mathbb{P}_\alpha, \dot{\mathbb{Q}}_\alpha : \alpha < \omega_2 \rangle$
of length $\omega_2$
([`Iteration/FiniteSupport.lean`](../../lean/TopologyByExample/Forcing/Iteration/FiniteSupport.lean),
[`Examples/MartinAxiom.lean`](../../lean/TopologyByExample/Forcing/Examples/MartinAxiom.lean)).
Because every stage is ccc and the iteration uses finite supports, the **Solovay–Tennenbaum
theorem** (`fsIter_hasCCC`) proves by induction on $\alpha \le \omega_2$ (using the $\Delta$-system
lemma on the finite supports) that every $\mathbb{P}_\alpha$ is ccc. A GCH bookkeeping function
`book : ω₂ → fsNicePreorders` (`exists_fsBookkeeping_of_gch`) ensures that every nice name for a
ccc preorder on $\omega_1$ is handed to some stage $\alpha < \omega_2$ cofinally often. Given any
ccc poset $\mathbb{Q}$ of size $\le \aleph_1$ and $\le \aleph_1$ dense sets in $M_0[G]$, both
appear at some intermediate stage $M_0[G_\beta]$ ($\beta < \omega_2$) because $\mathrm{cf}(\omega_2)
> \omega_1$; the bookkeeping catches $\mathbb{Q}$ at a later stage $\alpha > \beta$, where the
stage-$\alpha$ generic filter produces the desired filter $H \in M_0[G]$
(`fsIter_satisfies_MA_aleph1`).

**Why each axiom holds or fails in the $\mathrm{MA}(\aleph_1)$ model**
([`Examples/MartinAxiom.lean`](../../lean/TopologyByExample/Forcing/Examples/MartinAxiom.lean),
[`exists_ctm_model4_ma_aleph1_profile`](../../lean/TopologyByExample/Forcing/Examples/ModelProfiles.lean)):

- **Four direct consequences of $\mathrm{MA}(\aleph_1)$ (all F):**
  Each is proved purely inside any `[TransitiveModel M]` satisfying `MartinAxiomAleph1In M`, by
  building a tailored ccc poset of size $\le \aleph_1$ and $\le \aleph_1$ dense sets:
  1. **$\mathfrak{b} = \aleph_1$ (F)** (`martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In`):
     Given any family $\mathcal{F} \subseteq \omega^\omega$ of size $\le \aleph_1$, force with
     **Hechler-style conditions** $(s, F)$ where $s \in \omega^{<\omega}$ is a finite initial
     segment and $F \subseteq \mathcal{F}$ is a finite set of functions to dominate above $|s|$. Two
     conditions with the same stem $s$ are always compatible (take the union of the finite sets
     $F$), so the poset is $\sigma$-centered (hence ccc) and produces a real $g \in \omega^\omega$
     dominating every $f \in \mathcal{F}$.
  2. **$\mathfrak{t} = \aleph_1$ (F)** (`martinAxiomAleph1In_implies_not_towerNumberEqAleph1In`):
     Given any $\omega_1$-tower $(T_\alpha)_{\alpha < \omega_1}$, force with **Mathias–Prikry
     conditions** $(s, F)$ where $s \subseteq \omega$ is finite and $F \subseteq \omega_1$ is
     finite, promising that all future elements added above $\max(s)$ belong to
     $\bigcap_{\alpha \in F} T_\alpha$. Again, conditions with the same finite stem $s$ are
     compatible, so the poset is $\sigma$-centered (ccc) and yields an infinite pseudo-intersection
     for the tower, contradiction!
  3. **Binary Souslin tree (F)** (`martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn`):
     Given any normal binary Souslin tree $T$, force with **$T$ itself** (ordered by reverse
     extension)! By definition of a Souslin tree, $T$ has no uncountable antichain—so $T$ is
     *already* a ccc poset of size $\aleph_1$! Meeting the $\aleph_1$ dense sets
     $D_\beta = \{t \in T : \mathrm{ht}(t) > \beta\}$ produces a cofinal branch of length $\omega_1$,
     contradicting the no-uncountable-antichain property (since off-branch siblings of a cofinal
     branch form an uncountable antichain).
  4. **$\clubsuit^*$ (F)** (`martinAxiomAleph1In_implies_not_clubGuessingStarIn`):
     Given any ladder system $L = (L_\alpha)_{\alpha \in \mathrm{Lim}(\omega_1)}$, force with the
     **ladder-avoiding poset** $\mathbb{P}(L)$ whose conditions are pairs $(a, F) \in
     [\omega_1]^{<\omega} \times [\mathrm{Lim}(\omega_1)]^{<\omega}$, ordered by $(a', F') \le
     (a, F)$ iff $a \subseteq a'$, $F \subseteq F'$, and no new element $\xi \in a' \setminus a$
     lies in $\operatorname{ran}(L_\alpha)$ for any $\alpha \in F$. Proving $\mathbb{P}(L)$ is ccc
     is a genuinely delicate $\Delta$-system argument (`ladderAvoidPoset_hasCCC`): after thinning an
     uncountable subset to a $\Delta$-system on the $a$-coordinates (root $a^*$) and either constant
     or $\Delta$-system $F$-coordinates (root $F^*$), we bound the first $\omega$ conditions by a
     countable ordinal $\delta$, pick a condition $(a_\eta, F_\eta)$ whose petals lie strictly above
     $\delta$, and apply finite pigeonhole across the finitely many initial segments of
     $L_\beta \cap \delta$ ($\beta \in F_\eta \setminus F^*$) to find one of the first $K+1$
     conditions compatible with $(a_\eta, F_\eta)$. A generic filter produces an uncountable set
     $A = \bigcup a \subseteq \omega_1$ whose intersection with *every* ladder
     $\operatorname{ran}(L_\alpha)$ is finite—refuting $\clubsuit^*$ everywhere on
     $\mathrm{Lim}(\omega_1)$!
- **Cardinal arithmetic: $\mathfrak{c} = \aleph_2$ (T), $2^{\aleph_1} = \mathfrak{c}$ (T), and
  $\mathrm{CH}$, $\aleph_2 < \mathfrak{c}$, $\aleph_\omega \le \mathfrak{c}$,
  $\aleph_\omega \le 2^{\mathfrak{c}}$, $\diamondsuit$ (all F):**
  From $\neg(\mathfrak{t} = \aleph_1)$ we immediately get $\neg\mathrm{CH}$, hence $\aleph_2 \le
  \mathfrak{c}$ and $\neg\diamondsuit$. Meanwhile, the iteration poset $\mathbb{P}_{\omega_2}$ is
  ccc and has size $\le \aleph_2$ (`hasInjectionIn_fsDomain_aleph2`), so the *exact same*
  nice-name theorem `ccc_aleph2_poset_cardinal_bounds` used in Model 2 immediately gives
  $\mathfrak{c} \le \aleph_2$, $2^{\aleph_1} \le \aleph_2 = \mathfrak{c}$, and
  $2^{\mathfrak{c}} \le \aleph_3 < \aleph_\omega$!
- **$\mathfrak{t} = \mathfrak{c}$ (T):**
  From $\neg(\mathfrak{t} = \aleph_1)$ and $\mathfrak{c} \le \aleph_2$, our pure-ZFC theorem
  `towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2` immediately yields
  $\mathfrak{t} = \mathfrak{c}$!

---

## 5. The Two Open Cells ($\clubsuit^*$ in Cohen Models)

Only **2 of the 48 cells** in our table remain open in Lean: whether Good's $\clubsuit^*$ holds or
fails in the Cohen models $L[\mathrm{Add}(\omega, \omega_2)]$ and $L[\mathrm{Add}(\omega, \aleph_\omega)]$.

Why didn't $\clubsuit^*$ fall out automatically alongside $\mathfrak{b} = \aleph_1$,
$\mathfrak{t} = \aleph_1$, and Souslin trees?
- For $\mathfrak{b} = \aleph_1$ and $\mathfrak{t} = \aleph_1$, any potential counterexample in
  $M_0[G]$ is a single real ($g \in \omega^\omega$ or $S \subseteq \omega$), which depends on only a
  *countable* set of Cohen coordinates.
- For a Souslin tree, an uncountable antichain $\dot{A}$ can depend on $\aleph_1$ coordinates, but
  precaliber $\aleph_1$ reduces it to pairwise compatibility of conditions forcing single elements
  into $\dot{A}$.
- For $\clubsuit^*$, a potential counterexample $\dot{A} \subseteq \omega_1$ can likewise depend on
  $\aleph_1$ Cohen coordinates, *and* the requirement is not merely hitting $\dot{A}$ once per
  condition, but hitting $\dot{A}$ **cofinally** inside $\operatorname{ran}(L_\alpha)$ on a **club**
  of limit ordinals $\alpha < \omega_1$. Analyzing whether a ground-model $\clubsuit^*$ sequence
  from $L$ survives $\mathrm{Add}(\omega, \kappa)$ (or whether a modified ladder system works)
  requires controlling $\omega_1$-sized supports across a club of countable reflection points—an
  interesting further question, but not needed for ZFC independence since Model 4 already
  refutes $\clubsuit^*$.

---

## 6. Roadmap: Future Models for a Complete Study

To grow this first draft into a full *Set Theory by Example* study (eventually backed by the same
mechanical truth-table and slice tooling used in `content/slices/`), here are the highest-value next
models to formalize:

1. **Model 5 — Easton / Cohen subsets of $\omega_1$ (`Add(ω₁, ℵ_{ω+1})` over $L$):**
   Countably closed forcing adds no new reals, so it **preserves $\mathrm{CH}$** while pushing
   $2^{\mathfrak{c}} = 2^{\aleph_1}$ to $\aleph_{\omega+1} \ge \aleph_\omega$. This realizes the one
   remaining joint consistency entry in [`content/consistency.yaml`](../../content/consistency.yaml)
   (`[~continuum-at-least-aleph-omega, power-continuum-at-least-aleph-omega]`) and cleanly separates
   $\aleph_\omega \le 2^{\mathfrak{c}}$ from $\neg\mathrm{CH}$.
2. **Model 6 — $\mathrm{MA}(\aleph_1) + \mathfrak{c} > \aleph_2$ (length-$\omega_3$ or
   length-$\aleph_{\omega+1}$ Solovay–Tennenbaum iteration):**
   Separates $\mathrm{MA}(\aleph_1)$ from $\mathfrak{c} = \aleph_2$ and, at length $\aleph_{\omega+1}$,
   combines $\mathrm{MA}(\aleph_1)$ with $\aleph_\omega \le \mathfrak{c}$ (and tests whether
   $\mathfrak{t} = \mathfrak{c}$ can still be separated when $\mathfrak{c} > \aleph_2$).
3. **Model 7 — $\mathrm{CH} + \mathrm{SH}$ (or $\mathrm{CH} + \neg\diamondsuit$):**
   Separates $\mathrm{CH}$ from both $\diamondsuit$ and Souslin trees. (Jensen's model of
   $\mathrm{CH} + \mathrm{SH}$ uses countable-support iteration of Souslin-tree killing / proper
   forcing, which aligns directly with the Tier 3 proper-forcing roadmap in [`design.md`](design.md).)
4. **Model 8 — Separating $\mathfrak{t}$ and $\mathfrak{b}$ (iterated Hechler / Laver / Random
   forcing):**
   Our four models currently have $\mathfrak{t} = \mathfrak{b}$ in every model ($\aleph_1$ in Models
   1–3, $\aleph_2$ in Model 4). Adding Hechler reals in a length-$\omega_2$ finite-support iteration
   (or adding random reals over $L$ vs. Hechler) is the gateway to separating $\mathfrak{t} <
   \mathfrak{b} < \mathfrak{d} < \mathfrak{c}$ and mapping van Douwen's and Cichoń's diagrams.
5. **Settling the 2 open cells** ($\clubsuit^*$ in Models 2 and 3), and later adding a dedicated
   "Set Theory by Example" slice checker mirroring `topology_by_example.content` over the 12 axioms.

---

## 7. Index of Verified Lean Modules

| Topic | Lean Module | Key Theorems |
|---|---|---|
| Core forcing engine & CTMs | `Forcing/{Model,Poset,Names,Forces,Extension,Preservation}/` | `exists_ctm`, `exists_generic`, `truth_lemma`, `CTM.extend` |
| Soundness & ZFC deduction | [`Forcing/Logic/Provable.lean`](../../lean/TopologyByExample/Forcing/Logic/Provable.lean), [`Forcing/Certificates/CH.lean`](../../lean/TopologyByExample/Forcing/Certificates/CH.lean) | `Provable.satisfies_of_sentences`, `ch_independent_of_zfc` |
| Internal ZFC combinatorics | `Forcing/{Cardinals,Combinatorics}/` | `delta_system_lemma`, `diamondIn_implies_existsBinarySouslinTreeIn`, `diamondStarIn_implies_clubGuessingStarIn` |
| Model 1 ($L$) | `Forcing/Constructible/{CountableModel,Condensation,GCH,DiamondStar,Consequences}.lean` | `exists_ctm_constructible`, `gchIn_of_satisfies_axL`, `diamondStarIn_of_satisfies_axL` |
| Models 2 & 3 (Cohen) | `Forcing/Cohen/{AlephTwo,AlephOmega,Tower}.lean` | `cohenPoset_aleph2_cardinal_axioms`, `cohenPoset_alephOmega_axioms`, `cohenPoset_preserves_omega1_tower` |
| Model 4 ($\mathrm{MA}(\aleph_1)$) | [`Forcing/Iteration/FiniteSupport.lean`](../../lean/TopologyByExample/Forcing/Iteration/FiniteSupport.lean), [`Forcing/Examples/MartinAxiom.lean`](../../lean/TopologyByExample/Forcing/Examples/MartinAxiom.lean) | `fsIter_hasCCC`, `fsIter_satisfies_MA_aleph1`, `martinAxiomAleph1In_implies_not_{boundingNumberEqAleph1In,towerNumberEqAleph1In,existsBinarySouslinTreeIn}` |
| Full model profiles & extended theorems | [`Forcing/Examples/ModelProfiles.lean`](../../lean/TopologyByExample/Forcing/Examples/ModelProfiles.lean) | `konig_not_hasInjectionIn_powersetIn_omega_alephOmegaIn`, `ccc_aleph2_poset_cardinal_bounds`, `cohenPoset_preserves_{binarySouslinTree,boundingNumberEqAleph1}`, `towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2`, `martinAxiomAleph1In_implies_not_clubGuessingStarIn`, `exists_ctm_model{1_L,2_cohen_aleph2,3_cohen_alephOmega,4_ma_aleph1}_profile` |
| 12 / 12 syntactic independence | [`Forcing/Certificates/Axioms.lean`](../../lean/TopologyByExample/Forcing/Certificates/Axioms.lean) | All 12 `<axiom>_independent_of_zfc` theorems (24 unprovability theorems) |
| Faithfulness to the Lean propositions | `Forcing/Bridge/{Universe,Order,Tree,Poset,Basic}.lean`, `Axioms/MartinsAxiomSmallPosets.lean`, `Axioms/Independence/{CH,Club,Diamond,ClubGuessingStar,BinarySouslinTree,MartinAxiomAleph1,Joint}.lean` | `chIn_univ_iff`, `diamondIn_univ_iff`, `clubGuessingStarIn_univ_iff`, `existsBinarySouslinTreeIn_univ_iff`, `martinAxiomAleph1In_univ_iff`, `martinsAxiomKappa_iff_small_orderBot`, `chIndependentOfZFC`, `diamondIndependentOfZFC`, `clubGuessingStarIndependentOfZFC`, `binarySouslinTreeIndependentOfZFC`, `martinAxiomAleph1IndependentOfZFC` |
| Splits by ◊ and $\mathrm{MA}(\aleph_1)$ (not independence proofs) | `Axioms/PseudoIntersectionAlephOne.lean`, `Theorems/{WeissCountablyCompact,CompactPerfectlyNormalSeparable}.lean`, `OpenProblems/Conditional/{UnderDiamond,UnderMartinsAxiom,Splits}.lean` | `aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne`, `compactSpace_of_countablyCompact_regular_perfect`, `hereditarilySeparableSpace_of_compact_perfectlyNormal_of_maAlephOne`, `frontier{08,…,14,18,…,21,23}Split` |

---

This note was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
