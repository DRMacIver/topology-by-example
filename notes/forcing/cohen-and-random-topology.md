# Topology Under Cohen and Random Reals: A Combinatorial Synthesis

Recorded 21 December 2026. This note synthesises our systematic investigation of the topological
theories of the **Cohen-real universe** $L[\mathrm{Add}(\omega, \omega_2)]$ and the **Random-real
universe** $L[\mathrm{Random}(\omega_2)]$, contrasted against the two classical poles of
set-theoretic topology: Gödel's **constructible universe** $V = L$ and the **Proper Forcing Axiom**
$\mathsf{PFA}$ (with its ccc core $\mathsf{MA}(\aleph_1)$).

The central aim is **forcing-free axiomatisation**: identifying clean combinatorial set-theory
principles — independent of forcing mechanics — that ground the characteristic topological theorems
of Cohen and Random extensions, formalising those principles and their topological consequences in
Lean 4, certifying their truth and falsity across countable transitive models in `Forcing/`, and
auditing every axiom-dependent theorem currently in `content/`.

---

## 1. The Four Flagship Universes

Throughout this note we compare four canonical models of $\mathrm{ZFC}$ (numbered according to the
forcing matrix in `notes/forcing/set-theory-by-example.md` and `notes/forcing/discovery-engine.md`):

| Model | Universe | Ground / Forcing | Role in Set-Theoretic Topology |
|---|---|---|---|
| **Model 1** | $V = L$ | Constructible universe | Maximal combinatorial guessing ($\mathrm{GCH}$, $\diamondsuit$, $\diamondsuit_{\mathrm{stat}}$, $\clubsuit^*$); collapses all Cichoń and van Douwen invariants to $\aleph_1$. |
| **Model 2** | **Cohen** $L[\mathrm{Add}(\omega, \omega_2)]$ | $\aleph_2$ Cohen reals over $L$ | Hybrid universe: keeps $\mathfrak{b} = \mathfrak{s} = \mathfrak{t} = \mathrm{non}(\mathcal{M}) = \aleph_1$, Souslin trees, and Luzin sets, while raising $\mathrm{cov}(\mathcal{M}) = \mathfrak{d} = \mathfrak{c} = 2^{\aleph_1} = \aleph_2$, killing Sierpiński sets, and validating the two-column principle $\mathsf{D}_2$. |
| **Model 9** | **Random** $L[\mathrm{Random}(\omega_2)]$ | $\aleph_2$ random reals over $L$ | Measure-theoretic dual of Cohen: keeps $\mathfrak{b} = \mathfrak{d} = \mathfrak{s} = \mathfrak{t} = \mathrm{cov}(\mathcal{M}) = \aleph_1$, Souslin trees, and Sierpiński sets, while raising $\mathrm{non}(\mathcal{M}) = \mathfrak{c} = 2^{\aleph_1} = \aleph_2$ and killing Luzin sets. |
| **Model 12** | **$\mathsf{PFA}$** | Proper iteration from a supercompact cardinal | $\mathfrak{c} = 2^{\aleph_1} = \aleph_2$, both category invariants above $\aleph_1$, no Souslin trees, no Luzin or Sierpiński sets, and $\mathsf{OCA}$. |

The four universes realise all four combinations of the two category equalities below.
In these particular examples the existence of Sierpiński and Luzin sets tracks the row
and column respectively. The implications from existence to the corresponding equalities
hold in ZFC. The table makes no claim about their converses in arbitrary models.

| | $\mathrm{non}(\mathcal{M}) = \aleph_1$ (Luzin sets exist) | $\mathrm{non}(\mathcal{M}) > \aleph_1$ (no Luzin sets) |
|---|---|---|
| **$\mathrm{cov}(\mathcal{M}) = \aleph_1$** (Sierpiński sets exist) | **$V = L$ (Model 1)** | **Random $L[\mathrm{Random}(\omega_2)]$ (Model 9)** |
| **$\mathrm{cov}(\mathcal{M}) > \aleph_1$** (no Sierpiński sets) | **Cohen $L[\mathrm{Add}(\omega, \omega_2)]$ (Model 2)** | **$\mathsf{PFA}$ / $\mathsf{MA}(\aleph_1)$ (Models 12 / 4)** |

The [separation theorem](../../content/theorems/four-universes-cichon-separation.md)
`TopologyByExample.Forcing.four_universes_cichon_separation` in
[`CohenAndRandomTheory.lean`](../../lean/TopologyByExample/Forcing/Cichon/FourModels.lean)
constructs four countable transitive models of ZFC in Lean's ambient theory. Each entry
concerns the invariants and sets computed *inside* its model. The proof uses Models 1, 2,
9 and **4**. A finite-support ccc iteration giving $\mathsf{MA}(\aleph_1)$ suffices for
the lower right corner.

The last column of the larger tables below uses **Model 12**. It occupies the same corner
because $\mathsf{PFA}$ implies $\mathsf{MA}(\aleph_1)$. Its separate construction in
[`PFAModel.lean`](../../lean/TopologyByExample/Forcing/ProperForcingAxiom/Model.lean)
assumes a countable transitive ground model with a supercompact cardinal $\kappa$.
For row 10 we also assume $2^\kappa = \kappa^+$ in that ground model, as in
`exists_ctm_pfa_of_supercompact_gchAtKappa`.

---

## 2. Three-Layer Forcing-Free Combinatorial Architecture

Rather than stating topological theorems as "holds in $L[\mathrm{Add}(\omega, \omega_2)]$," the
topological theories of both the Cohen and Random universes factor cleanly into **three layers of
forcing-free combinatorial principles**:

### Layer 1: Cichoń's Diagram and van Douwen's Invariants

Some useful implications from [`CichonDiagram.lean`](../../lean/TopologyByExample/Axioms/CichonDiagram.lean)
and the [axiom catalogue](../../content/axioms/) are shown below.

```
CH → a Sierpiński set exists → cov(ℳ) = ℵ₁
CH → a Luzin set exists → non(ℳ) = ℵ₁ → 𝔟 = ℵ₁
CH → 𝔡 = ℵ₁ → (𝔟 = ℵ₁ and 𝔰 = ℵ₁ and cov(ℳ) = ℵ₁)
CH → 𝔱 = 𝔠
PFA → MA(ℵ₁) → (𝔟 > ℵ₁ and cov(ℳ) > ℵ₁)
```

The inequalities used here include the tower bounds from
[`SetTheoryFoundation.lean`](../../lean/TopologyByExample/Axioms/SetTheoryFoundation.lean).

- $\aleph_1 \le \mathfrak{p} \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{d} \le \mathfrak{c}$
  and $\aleph_1 \le \mathfrak{s} \le \mathfrak{d} \le \mathfrak{c}$;
- $\aleph_1 \le \mathrm{cov}(\mathcal{M}) \le \mathfrak{d} \le \mathfrak{c}$ and
  $\aleph_1 \le \mathfrak{b} \le \mathrm{non}(\mathcal{M}) \le \mathfrak{c}$;
- **Rothberger's inequalities** (via the classical decomposition $\mathbb{R} = M \cup N$ into a
  meagre $F_\sigma$ set and a Lebesgue-null $G_\delta$ set):
  $\mathrm{cov}(\mathcal{M}) \le \mathrm{non}(\mathcal{N})$ and
  $\mathrm{cov}(\mathcal{N}) \le \mathrm{non}(\mathcal{M})$;
- **Invariance across crowded Polish spaces** (`crowded-polish-baire-embedding.md`): every nonempty
  Polish space without isolated points contains a dense $G_\delta$ copy of $\mathbb{N}^{\mathbb{N}}$,
  so $\mathrm{cov}(\mathcal{M})$ and $\mathrm{non}(\mathcal{M})$ are the same on
  $\mathbb{N}^{\mathbb{N}}$, $\mathbb{R}$, and every nonempty crowded Polish space;
- **$\mathsf{MA}(\aleph_1)$ collapses all four upward**: $\mathsf{MA}(\aleph_1)$ forces
  $\mathfrak{b} > \aleph_1$ (via Hechler forcing) and $\mathrm{cov}(\mathcal{M}) > \aleph_1$ (via
  countable Cohen forcing), hence also $\mathfrak{d} > \aleph_1$ and $\mathrm{non}(\mathcal{M}) > \aleph_1$.

In this layer alone:
- **The Cohen values of the listed category and van Douwen invariants** follow from
  $$\mathrm{cov}(\mathcal{M}) > \aleph_1 \;\land\; \mathrm{non}(\mathcal{M}) = \aleph_1 \;\land\; \mathfrak{s} = \aleph_1 \;\land\; 2^{\aleph_1} = \mathfrak{c} = \aleph_2$$
  (which automatically forces $\mathfrak{b} = \aleph_1 < \mathfrak{d}$ and $\mathfrak{t} = \mathfrak{p} = \aleph_1 < \mathfrak{c}$).
- **The Random values of the same invariants** follow from
  $$\mathfrak{d} = \aleph_1 \;\land\; \mathrm{non}(\mathcal{M}) > \aleph_1 \;\land\; 2^{\aleph_1} = \mathfrak{c} = \aleph_2$$
  (which automatically forces $\mathfrak{b} = \mathfrak{s} = \mathfrak{t} = \mathrm{cov}(\mathcal{M}) = \aleph_1$ and $\mathfrak{p} = \mathfrak{t} < \mathfrak{c}$).

### Layer 2: Preserved $L$-Combinatorics and Singular Sets of Reals

Both $\mathrm{Add}(\omega, \omega_2)$ and $\mathrm{Random}(\omega_2)$ are *gentle* ccc forcings over
$L$ that preserve far more ground-model combinatorial structure than $\mathsf{MA}(\aleph_1)$ or
$\mathsf{PFA}$:

1. **Binary Souslin trees (`binary-souslin-tree`)** survive in **both** Cohen (Model 2,
   `cohenPoset_preserves_binarySouslinTree`) and Random (Model 9,
   `randomPoset_preserves_binarySouslinTree` in `RandomCichonBase.lean`), while being destroyed by
   $\mathsf{MA}(\aleph_1)$ and $\mathsf{PFA}$. Thus Suslin lines, compact Suslin intervals,
   Suslin double arrows, and Suslin–Parovičenko compactifications exist in $V=L$, Cohen, and Random,
   and fail under $\mathsf{PFA}$.
2. **Luzin sets (`exists-luzin-set`)** strengthen $\mathrm{non}(\mathcal{M}) = \aleph_1$: they exist
   in $V=L$ and **Cohen**, and are strictly forbidden in **Random** and $\mathsf{PFA}$ (because
   `ExistsLuzinSet → non(ℳ) = ℵ₁`).
3. **Sierpiński sets (`exists-sierpinski-set`)** strengthen $\mathrm{cov}(\mathcal{M}) = \aleph_1$
   (via Rothberger's inequality $\mathrm{cov}(\mathcal{M}) \le \mathrm{non}(\mathcal{N})$): they
   exist in $V=L$ and **Random**, and are strictly forbidden in **Cohen** and $\mathsf{PFA}$
   (because `ExistsSierpinskiSet → cov(ℳ) = ℵ₁`).
4. **Small-power cardinal arithmetic ($2^{\aleph_1} = \mathfrak{c} = \aleph_2$)** holds in **Cohen**,
   **Random**, and **$\mathsf{PFA}$**, while failing in **$V=L$** (where $2^{\aleph_1} = \aleph_2 > \aleph_1 = \mathfrak{c}$).

### Layer 3: Structural Reflection and Dichotomy Principles

Cardinal characteristics and singular sets do not exhaust what distinguishes Cohen, Random, and
$\mathsf{PFA}$:

- **Cohen reflection (`cohen-two-columns`, $\mathsf{D}_2$ with coding):** Holds in Cohen
  (`cohen-two-columns-extension.md`), forces every separable compact Hausdorff space of cardinality
  $> \mathfrak{c}$ to contain a copy of $\beta\mathbb{N}$
  (`cohen-large-separable-compactum-contains-beta-nat.md`), and is **refuted by $\diamondsuit$**
  (`diamond-implies-not-cohen-two-columns.md`, witnessed by Fedorchuk's compactum).
  The comparison leaves the status of this principle in Random undecided.
- **Reflection under $\mathsf{PFA}$ and $\mathsf{OCA}$.** These axioms yield results on
  countable tightness in compact Hausdorff spaces, sequentiality and fibre criteria for
  local path connectedness. Both axioms fail in $V=L$, Cohen and Random, where
  $\mathfrak{b} = \aleph_1$. Each individual topological conclusion still needs its own
  argument in these models.
- **External fifth-universe principles (`miller-principles`, `borel-conjecture`):** Neither belongs
  to our four flagship universes. `miller-principles` implies $\mathfrak{b} = \aleph_1 < \mathfrak{d}$
  (ruling out $V=L$, Random, and $\mathsf{PFA}$) together with $\mathfrak{r} = \aleph_1$ (which
  fails in Cohen since $\mathrm{cov}(\mathcal{M}) \le \mathfrak{r}$). `borel-conjecture` is refuted
  by $\mathrm{CH}$ ($V=L$) and by $\mathrm{cov}(\mathcal{M}) > \aleph_1$ (Cohen and $\mathsf{PFA}$,
  since every size-$\aleph_1$ subset of $\mathbb{R}$ is then Rothberger and hence strong measure
  zero); it is certified in Model 11 (the Laver model).

---

## 3. Four-model comparison of the 32 catalogue axioms

**T** and **F** record the truth of the axiom. **?** leaves the comparison undecided.
**Lean** covers the model profiles and consequences of formalised implications.
The table combines results from several proofs. Each profile certifies its own
conjunction of statements.
See [`Cohen/Profiles.lean`](../../lean/TopologyByExample/Forcing/Cohen/Profiles.lean),
[`Random/Model.lean`](../../lean/TopologyByExample/Forcing/Random/Model.lean)
and the constructions in Section 1. The full OCA implication is in
[`ProperForcingAxiom/OpenColouring.lean`](../../lean/TopologyByExample/Forcing/ProperForcingAxiom/OpenColouring.lean).
**ZFC** and **lit** indicate supplementary mathematical or literature arguments.
All entries for Model 12 are relative to the ground-model assumptions in Section 1.

| # | Axiom ID (`content/axioms/`) | Symbol | $V = L$ (Model 1) | Cohen (Model 2) | Random (Model 9) | $\mathsf{PFA}$ (Model 12) |
|---|---|---|---|---|---|---|
| 1 | `ch` | $\mathrm{CH}$ | **T (Lean)** | **F (Lean)** | **F (Lean)** | **F (Lean)** |
| 2 | `gch` | $\mathrm{GCH}$ | **T (Lean)** | **F (Lean)** | **F (Lean)** | **F (Lean)** |
| 3 | `diamond` | $\diamondsuit$ | **T (Lean)** | **F (Lean)** | **F (Lean)** | **F (Lean)** |
| 4 | `diamond-for-stationary-systems` | $\diamondsuit_{\mathrm{stat}}$ | **T (Lean)** | **F (Lean)** | **F (Lean)** | **F (Lean)** |
| 5 | `vidnyanszky-coanalytic-induction` | $\mathrm{VCI}$ | **T (lit)** | ? | ? | ? |
| 6 | `club-guessing-star` | $\clubsuit^*$ | **T (Lean)** | ? | ? | **F (Lean)** |
| 7 | `continuum-aleph-two` | $\mathfrak{c} = \aleph_2$ | **F (Lean)** | **T (Lean)** | **T (Lean)** | **T (Lean)** |
| 8 | `continuum-above-aleph-two` | $\aleph_2 < \mathfrak{c}$ | **F (Lean)** | **F (Lean)** | **F (Lean)** | **F (Lean)** |
| 9 | `continuum-at-least-aleph-omega` | $\aleph_\omega \le \mathfrak{c}$ | **F (Lean)** | **F (Lean)** | **F (Lean)** | **F (Lean)** |
| 10 | `power-continuum-at-least-aleph-omega` | $\aleph_\omega \le 2^{\mathfrak{c}}$ | **F (Lean)** | **F (Lean)** | **F (Lean)** | **F (Lean)** |
| 11 | `continuum-power-aleph-one` | $2^{\aleph_1} = \mathfrak{c}$ | **F (Lean)** | **T (Lean)** | **T (Lean)** | **T (Lean)** |
| 12 | `no-measurable-cardinals` | No measurable cardinals | **T (ZFC/lit)** | **T (ZFC/lit)** | **T (ZFC/lit)** | ? |
| 13 | `binary-souslin-tree` | $\mathsf{ST}$ | **T (Lean)** | **T (Lean)** | **T (Lean)** | **F (Lean)** |
| 14 | `tower-number-aleph-one` | $\mathfrak{t} = \aleph_1$ | **T (Lean)** | **T (Lean)** | **T (Lean)** | **F (Lean)** |
| 15 | `tower-number-continuum` | $\mathfrak{t} = \mathfrak{c}$ | **T (Lean)** | **F (Lean)** | **F (Lean)** | **T (Lean)** |
| 16 | `pseudo-intersection-number-continuum` | $\mathfrak{p} = \mathfrak{c}$ | **T (Lean)** | **F (Lean)** | **F (Lean)** | **T (Lean)** |
| 17 | `splitting-number-aleph-one` | $\mathfrak{s} = \aleph_1$ | **T (Lean)** | **T (Lean)** | **T (Lean)** | **F (Lean)** |
| 18 | `bounding-number-aleph-one` | $\mathfrak{b} = \aleph_1$ | **T (Lean)** | **T (Lean)** | **T (Lean)** | **F (Lean)** |
| 19 | `dominating-number-aleph-one` | $\mathfrak{d} = \aleph_1$ | **T (Lean)** | **F (Lean)** | **T (Lean)** | **F (Lean)** |
| 20 | `meagre-covering-aleph-one` | $\mathrm{cov}(\mathcal{M}) = \aleph_1$ | **T (Lean)** | **F (Lean)** | **T (Lean)** | **F (Lean)** |
| 21 | `meagre-uniformity-aleph-one` | $\mathrm{non}(\mathcal{M}) = \aleph_1$ | **T (Lean)** | **T (Lean)** | **F (Lean)** | **F (Lean)** |
| 22 | `exists-luzin-set` | Luzin set | **T (Lean)** | **T (Lean)** | **F (Lean)** | **F (Lean)** |
| 23 | `exists-sierpinski-set` | Sierpiński set | **T (Lean)** | **F (Lean)** | **T (Lean)** | **F (Lean)** |
| 24 | `martins-axiom-aleph-one` | $\mathsf{MA}(\aleph_1)$ | **F (Lean)** | **F (Lean)** | **F (Lean)** | **T (Lean)** |
| 25 | `martins-axiom-sigma-centred` | $\mathsf{MA}(\sigma\text{-centred})$ | **T (ZFC)** | **F (Lean)** | **F (Lean)** | **T (Lean)** |
| 26 | `oca` | $\mathsf{OCA}$ | **F (ZFC/lit)** | **F (ZFC/lit)** | **F (ZFC/lit)** | **T (Lean, rel. SC)** |
| 27 | `pfa` | $\mathsf{PFA}$ | **F (Lean)** | **F (Lean)** | **F (Lean)** | **T (Lean, rel. SC)** |
| 28 | `cohen-two-columns` | $\mathsf{D}_2$ with coding | **F (Lean)** | **T (Lean)** | ? | ? |
| 29 | `nsv-tower` | $\mathsf{NSV}$ | ? | ? | ? | **F (Lean, rel. SC)** |
| 30 | `sigma-centred-nsv-tower` | $\mathsf{NSV}_\sigma$ | ? | ? | ? | **F (lit)** |
| 31 | `miller-principles` | Miller principles | **F (Lean)** | **F (ZFC/lit)** | **F (Lean)** | **F (Lean)** |
| 32 | `borel-conjecture` | $\mathrm{BC}$ | **F (ZFC/lit)** | **F (ZFC/lit)** | **F (lit)** | **F (ZFC/lit)** |

Row 25 concerns fewer than $\mathfrak{c}$ dense sets. Under CH there are at most
countably many, so one can build a descending sequence meeting them in turn and
take the filter it generates. In Cohen and Random, $\mathfrak{p} \le \mathfrak{t}
= \aleph_1 < \mathfrak{c}$ rules out this axiom. In Model 12 it follows from
$\mathsf{MA}(\aleph_1)$ and $\mathfrak{c} = \aleph_2$.

---

## 4. Audit of All 138 Axiom-Dependent Theorems Across the Four Universes

On 21 December 2026, 138 theorem pages had nonempty `axioms:` lists. The 28 distinct
lists appear in 24 rows below, grouping lists with matching outcomes. Another 30 pages
carried `axiom_implication:` metadata. **T** means that the model satisfies the listed
hypotheses. **F** means that a hypothesis fails. The conclusion may still hold for
other reasons.

| Axiom Combination | Count | $V = L$ | Cohen | Random | $\mathsf{PFA}$ | Representative Topological Content |
|---|---:|:---:|:---:|:---:|:---:|---|
| `[ch]` | 40 | **T** | F | F | F | Parovičenko's characterisation of $\beta\mathbb{N}\setminus\mathbb{N}$, P-point homogeneity, punctured remainders nonnormal, dispersion sets of biconnected spaces, extremally disconnected ccc bounds, compact $G_\delta$-point sequential compactness, KC $k_1$-space sequentiality, $\gamma$/$\delta$-set and $C_p$ counterexamples, generic Luzin Rothberger powers. |
| `[gch]` | 13 | **T** | F | F | F | Toronto spaces (discrete if $T_2$, cozero complemented, strongly zero-dimensional, no $\beta\mathbb{N}$), homogeneous locally connected biconnected Lindelöf spaces are countable. |
| `[diamond-for-stationary-systems]` | 3 | **T** | F | F | F | Completely normal Corson/Eberlein compacta are hereditarily paracompact; small-density point-countable covers give collectionwise Hausdorffness. |
| `[vidnyanszky-coanalytic-induction]` | 8 | **T** | ? | ? | ? | Polish biconnected space without a dispersion point (`polish-biconnected-vl`) and Lipham cone / rational sheet blow-up transfer theorems. |
| `[~ch]` | 13 | F | **T** | **T** | **T** | Every Hausdorff space of size $\aleph_1$ has $\lvert X\rvert < \mathfrak{c}$, hence is totally path disconnected, has trivial $H_1$ and finite/abelian/torsion-free $\pi_1$, is aspherical and semilocally simply connected; no manifold with boundary has size $\aleph_1$. |
| `[continuum-power-aleph-one]` | 1 | F | **T** | **T** | **T** | Spaces of cardinality $\aleph_1$ have weight at most $\mathfrak{c}$ (and $\lvert 2^{\omega_1}\rvert = \lvert [0,1]^{\omega_1}\rvert = \mathfrak{c}$). |
| `[~continuum-power-aleph-one]` | 8 | **T** | F | F | F | Separable normal spaces have countable extent (Jones's lemma); compact Hausdorff spaces of size $\le \mathfrak{c}$ is sequentially compact; completely normal ccc compacta are countably tight; completely normal ccc Corson compacta are hereditarily paracompact and perfectly normal. |
| `[bounding-number-aleph-one]` | 1 | **T** | **T** | **T** | F | Every $\aleph_1$ subset of $\mathbb{R}$ admits a strong $S$-space refinement (`strong-s-refinement-of-real-sets`, Todorčević's strong $S$-space family). |
| `[dominating-number-aleph-one]` | 1 | **T** | F | **T** | F | Baire space contains a non-Menger subspace of cardinality $\aleph_1$ (`dominating-number-aleph-one-non-menger-baire-subspace`). |
| `[~dominating-number-aleph-one]` | 1 | F | **T** | F | **T** | Every Lindelöf space of cardinality $\aleph_1$ is Menger (`not-dominating-number-aleph-one-lindelof-aleph-one-implies-menger`). |
| `[~meagre-covering-aleph-one]` | 2 | F | **T** | F | **T** | Every Lindelöf space of cardinality $\aleph_1$ is Rothberger; $\aleph_1$-Baire category theorem for crowded Polish spaces. |
| `[meagre-uniformity-aleph-one]` | 1 | **T** | **T** | F | F | Baire space has a crowded second-category subspace of cardinality $\aleph_1$. |
| `[~meagre-uniformity-aleph-one]` | 1 | F | F | **T** | **T** | No crowded separable metrizable space of cardinality $\aleph_1$ is of second category. |
| `[exists-luzin-set]` | 1 | **T** | **T** | F | F | Crowded subspace of $\mathbb{N}^{\mathbb{N}}$ of size $\aleph_1$ that is Rothberger and second category in itself, yet not Hurewicz. |
| `[exists-sierpinski-set]` | 1 | **T** | F | **T** | F | Crowded subspace of $\mathbb{R}$ of size $\aleph_1$ that is Hurewicz (hence Menger) and meagre in itself, yet not Rothberger and not $\sigma$-compact. |
| `[bounding-number-aleph-one, ~meagre-covering-aleph-one]` | 1 | F | **T** | F | F | **Pure Cohen regime**: Baire space has a Rothberger, non-Hurewicz subspace of size $\aleph_1$ while *every* Lindelöf space of size $\aleph_1$ is Rothberger. |
| `[cohen-two-columns]` | 1 | F | **T** | ? | ? | **Cohen compactum dichotomy**: every separable compact Hausdorff space of cardinality $> \mathfrak{c}$ contains a copy of $\beta\mathbb{N}$ (`cohen-large-separable-compactum-contains-beta-nat`). |
| `[pseudo-intersection-number-continuum]` & `[tower-number-continuum]` & `[martins-axiom-sigma-centred]` | 3 | **T** | F | F | **T** | Compact Hausdorff spaces of cardinality $\le \mathfrak{c}$ are sequentially compact (holds at the two poles $V=L$ and $\mathsf{PFA}$, hypothesis fails in both Cohen and Random!). |
| `[martins-axiom-sigma-centred, ~ch]` | 1 | F | F | F | **T** | Every subset of Cantor space of size $\aleph_1$ is a relative $G_\delta$ ($Q$-sets exist; drives `mrowka-qset` and Gruenhage–Nyikos squares). |
| `[martins-axiom-aleph-one]` | 10 | F | F | F | **T** | Compact Hausdorff ccc countably tight/radial spaces are separable; compact Hausdorff hereditarily separable $\iff$ perfectly normal; ccc Corson compacta are metrizable; ccc linearly orderable spaces are separable (no Suslin line). |
| `[oca]` | 8 | F | F | F | **T** | Separable completely normal compacta are countably tight; Suslinian/piecewise-light/countable-transversal fibre criteria for local path connectedness. |
| `[pfa]` & `[pfa, tower-number-continuum]` | 6 | F | F | F | **T** | Countably tight compacta of weight $\le \mathfrak{c}$ have size $\le \mathfrak{c}$; Lindelöf countably tight weight bound; countably tight locally compact / $k_3$ / $R_1$ $k_2$ spaces are sequential; KC-square sequential discreteness gives anticompactness. |
| `[no-measurable-cardinals]` | 2 | **T** | **T** | **T** | ? | No locally connected nondegenerate biconnected $T_1$ space is Baire. |
| `[miller-principles]` & `[borel-conjecture]` | 11 | F | F | F | F | Fifth-universe theories: Menger productivity in the Miller model; Borel's conjecture ($\delta \Rightarrow \gamma$, metrizable Rothberger products, Pytkeev property of $C_p$) in the Laver model. |

*(Total: $40 + 13 + 3 + 8 + 13 + 1 + 8 + 1 + 1 + 1 + 2 + 1 + 1 + 1 + 1 + 1 + 1 + 3 + 1 + 10 + 8 + 6 + 2 + 11 = 138$ theorems — 100% of `content/theorems/` with nonempty `axioms:`.)*

### Key Axiom-Dependent Spaces in `content/spaces/` Across the Four Universes

These groupings record when the assumptions used in the construction are available.
Other constructions may yield spaces with the same properties.

- **Constructions available in $V=L$** (`requires: [ch]`, `[diamond]`, `[vidnyanszky-coanalytic-induction]`)
  Fedorchuk's compactum and its cones/duplicates/Efimov variants, Ostaszewski's compactification,
  Nyikos's diamond Dowker space, Kunen's Corson compactum, Miller's biconnected sets, generic
  Luzin / special Luzin / Sierpiński density spaces built via $\mathrm{CH}$, Lipham spaces under
  $\mathrm{VCI}$.
- **Hypotheses shared by $V=L$, Cohen and Random**
  - All `binary-souslin-tree` spaces: `suslin-line`, `compact-suslin-interval`,
    `suslin-double-arrow`, `suslin-cantor-cone`, `suslin-parovicenko-interval`,
    `suslin-parovicenko-zero-dim`.
  - All `bounding-number-aleph-one` spaces: `todorcevic-strong-s-space`,
    `one-point-todorcevic-strong-s`, `todorcevic-strong-s-cone`, `todorcevic-strong-s-prod-seq`.
  - Positive `tower-number-aleph-one` behaviour of `franklin-rajagopalan-space` (first countable,
    Fréchet–Urysohn, sequential) and `franklin-rajagopalan-initial` (countably compact, sequentially
    compact).
- **Combinations of hypotheses satisfied only in Cohen and Random among these models**
  - `fedorchuk-77-conn`, `fedorchuk-77-sep-zd`, `fedorchuk-77-zd`
    (`requires: [splitting-number-aleph-one, continuum-power-aleph-one]`).
  - `irred-suslin-fedorchuk-77`
    (`requires: [binary-souslin-tree, splitting-number-aleph-one, continuum-power-aleph-one]`).
  - The combined profile of `cantor-cube-omega-one` ($2^{\omega_1}$) and
    `tychonoff-cube-omega-one` ($[0,1]^{\omega_1}$): **cardinality $\mathfrak{c}$**
    ($2^{\aleph_1} = \mathfrak{c}$, false in $L$) **AND not sequentially compact**
    ($\mathfrak{s} = \aleph_1$, false in $\mathsf{PFA}$).
- **$\mathsf{PFA}$ / $\mathsf{MA}(\sigma\text{-centred}) + \neg\mathrm{CH}$ constructions**:
  `mrowka-qset`, `mrowka-qset-compact`, `cone-mrowka-qset`, `q-set-centres`,
  `gruenhage-nyikos-zd`, `gruenhage-nyikos-non-zd`.

---

## 5. Signature Theorems Separating Cohen and Random from Both $V = L$ and $\mathsf{PFA}$

We can now directly answer the guiding question of this research program: *which clean topological
theorems hold in the Cohen universe (or the Random universe) while failing in both $V = L$ and
$\mathsf{PFA}$ — and vice versa?*

### A. Distinctively Cohen Topological Statements (True in Cohen; False in $V = L$, Random, and $\mathsf{PFA}$)

1. **Category–Selection Asymmetry ($\mathrm{cov}(\mathcal{M}) > \aleph_1 \land \mathrm{non}(\mathcal{M}) = \aleph_1$):**
   > *Every Lindelöf space of cardinality $\aleph_1$ is Rothberger (and every crowded Polish space
   > satisfies the $\aleph_1$-Baire category theorem), **and simultaneously** there exists a crowded
   > separable metrizable space of cardinality $\aleph_1$ that is of second category in itself.*
   - **True in Cohen**: proved from $\mathrm{cov}(\mathcal{M}) > \aleph_1$ and
     $\mathrm{non}(\mathcal{M}) = \aleph_1$.
   - **False in $V = L$ and Random**: $\mathfrak{d} = \aleph_1$ produces a non-Menger (hence
     non-Rothberger) subspace of $\mathbb{N}^{\mathbb{N}}$ of size $\aleph_1$, and
     $\mathrm{cov}(\mathcal{M}) = \aleph_1$ breaks the $\aleph_1$-Baire category theorem.
   - **False in $\mathsf{PFA}$ and Random**: $\mathrm{non}(\mathcal{M}) > \aleph_1$ forces every
     crowded separable metrizable space of size $\aleph_1$ to be meagre in itself.

2. **Rothberger vs. Hurewicz at $\aleph_1$ ($\mathfrak{b} = \aleph_1 < \mathrm{cov}(\mathcal{M})$):**
   > *Every Lindelöf space of cardinality $\aleph_1$ is Rothberger, **yet** Baire space has a
   > Rothberger subspace of cardinality $\aleph_1$ that is not Hurewicz (in fact, a crowded
   > second-category Rothberger non-Hurewicz Luzin subspace).*
   - **True in Cohen** (`cohen-regime-rothberger-not-hurewicz.md`, `luzin-set-topological-profile.md`).
   - **False in $V = L$ and Random**: not every Lindelöf space of size $\aleph_1$ is even Menger.
   - **False in $\mathsf{PFA}$**: $\mathfrak{b} > \aleph_1$ forces *every* Lindelöf space of
     cardinality $\aleph_1$ to be Hurewicz (`not_boundingNumber_eq_aleph_one_lindelof_aleph_one_implies_hurewicz`).

3. **Luzin without Sierpiński (`ExistsLuzinSet ∧ ¬ExistsSierpinskiSet`):**
   > *Baire space contains a Luzin set, while $\mathbb{R}$ contains no Sierpiński set.*
   - **True in Cohen**; fails in $V = L$ (both exist), Random (only Sierpiński exists), and
     $\mathsf{PFA}$ (neither exists).

**A partial comparison for compact spaces.** In Cohen the two-column principle
ensures that every separable compact Hausdorff space of cardinality $> \mathfrak{c}$
contains a copy of $\beta\mathbb{N}$, and a Suslin line exists. In $V=L$ Fedorchuk's
compactum refutes the first assertion. Under $\mathsf{PFA}$ there is no Suslin line.
Random has a Suslin line, but row 28 leaves the sufficient condition for the compactum
assertion undecided. This argument therefore gives no separation from Random.

### B. Distinctively Random Topological Statements (True in Random; False in $V = L$, Cohen, and $\mathsf{PFA}$)

1. **Reverse Category–Selection Asymmetry ($\mathrm{cov}(\mathcal{M}) = \mathfrak{d} = \aleph_1 \land \mathrm{non}(\mathcal{M}) > \aleph_1$):**
   > *No crowded separable metrizable space of cardinality $\aleph_1$ is of second category in itself,
   > **and simultaneously** Baire space contains a non-Menger subspace of cardinality $\aleph_1$
   > (and the $\aleph_1$-Baire category theorem fails for $\mathbb{R}$).*
   - **True in Random**: proved from $\mathrm{non}(\mathcal{M}) > \aleph_1$ and
     $\mathfrak{d} = \aleph_1$.
   - **False in $V = L$ and Cohen**: $\mathrm{non}(\mathcal{M}) = \aleph_1$ produces a crowded
     second-category subspace of $\mathbb{N}^{\mathbb{N}}$ of cardinality $\aleph_1$.
   - **False in $\mathsf{PFA}$ and Cohen**: $\mathfrak{d} > \aleph_1$ makes every Lindelöf space of
     cardinality $\aleph_1$ Menger (and $\mathrm{cov}(\mathcal{M}) > \aleph_1$ validates
     $\aleph_1$-Baire).

2. **Sierpiński without Luzin (`ExistsSierpinskiSet ∧ ¬ExistsLuzinSet`):**
   > *$\mathbb{R}$ contains a Sierpiński set (yielding a crowded Hurewicz, meagre, non-Rothberger,
   > non-$\sigma$-compact subspace of size $\aleph_1$), while Baire space contains no Luzin set.*
   - **True in Random** (`sierpinski-set-topological-profile.md`, `four-universes-cichon-separation.md`);
     fails in $V = L$ (both exist), Cohen (only Luzin exists), and $\mathsf{PFA}$ (neither exists).

3. **Small-Meagre Obstruction + Suslin Trees ($\mathrm{non}(\mathcal{M}) > \aleph_1 \land \mathsf{ST}$):**
   > *Every crowded separable metrizable space of cardinality $\aleph_1$ is meagre in itself, yet a
   > Suslin line (a non-separable ccc linearly orderable space) exists.*
   - **True in Random** (`randomPoset_preserves_binarySouslinTree` + `randomPoset_not_meagreUniformityEqAleph1In`);
     fails in $V = L$ and Cohen ($\mathrm{non}(\mathcal{M}) = \aleph_1$) and in $\mathsf{PFA}$ (no
     Suslin line).

### C. Jointly True in Both Cohen and Random, False in Both $V = L$ and $\mathsf{PFA}$

- **Small-cardinal topological collapse + preserved $\omega_1$-combinatorics**:
  - Every Hausdorff space of size $\aleph_1$ is totally path disconnected (`~ch`) and has weight
    $\le \mathfrak{c}$ (`continuum-power-aleph-one`), **while** Suslin lines (`binary-souslin-tree`),
    Todorčević's strong $S$-spaces (`bounding-number-aleph-one`), and Fedorchuk's 1977 compacta
    (`splitting-number-aleph-one` + `continuum-power-aleph-one`) all exist.
  - The Cantor cube $2^{\omega_1}$ has **cardinality $\mathfrak{c}$** yet is **not sequentially
    compact** (in $V = L$, $|2^{\omega_1}| = 2^{\mathfrak{c}} > \mathfrak{c}$; in $\mathsf{PFA}$,
    $2^{\omega_1}$ is sequentially compact because $\mathfrak{s} > \aleph_1$).
  - The tower number satisfies **$\mathfrak{t} = \aleph_1 < \mathfrak{c}$**: the
    Franklin–Rajagopalan space is first countable and sequential (`tower-number-aleph-one`), while
    having cardinality $< \mathfrak{c}$ (`~tower-number-continuum`).

### D. True in Both $V = L$ and $\mathsf{PFA}$, False in Both Cohen and Random

- **$\mathfrak{p} = \mathfrak{t} = \mathfrak{c}$ and $\mathsf{MA}(\sigma\text{-centred})$**: both
  hold at the two classical poles ($V = L$ trivially via $\mathrm{CH}$, $\mathsf{PFA}$ via
  $\mathsf{MA}(\aleph_1) + \mathfrak{c} = \aleph_2$) and fail in both Cohen and Random (where
  $\mathfrak{p} = \mathfrak{t} = \aleph_1 < \aleph_2 = \mathfrak{c}$).
- Consequently, the standard proof that **every compact Hausdorff space of cardinality at most
  $\mathfrak{c}$ is sequentially compact** via $\mathfrak{t} = \mathfrak{c}$ (or $\mathfrak{p} =
  \mathfrak{c}$, or $\mathsf{MA}(\sigma\text{-centred})$) applies at both $V = L$ and $\mathsf{PFA}$
  but breaks down in both Cohen and Random (where $2^{\omega_1}$ is a compact Hausdorff space of
  cardinality $\mathfrak{c}$ that is *not* sequentially compact!).

---

## 6. How the two category invariants enter the topology

At size $\aleph_1$, ask two questions.

1. Is every Lindelöf space of that size Rothberger?
2. Is there a crowded separable metrizable space of that size which is of second
   category in itself?

Cohen answers yes to both. Random answers no to both. In $L$ the answers are no and yes,
and under $\mathsf{PFA}$ they are yes and no. For the first question the positive
argument uses $\mathrm{cov}(\mathcal{M}) > \aleph_1$. In the two negative cases
$\mathfrak{d} = \aleph_1$ gives a non-Menger subspace of Baire space. For the second
question the dividing line is $\mathrm{non}(\mathcal{M}) = \aleph_1$.

The Cantor cube gives a different comparison. Cohen and Random agree on both its
cardinality and its failure of sequential compactness at index $\omega_1$. This uses
$2^{\aleph_1} = \mathfrak{c}$ together with $\mathfrak{s} = \aleph_1$ and illustrates
why it is useful to keep track of each theorem's hypotheses.

---

## 7. Regrouping the Split: Main Diagonal vs. Anti-Diagonal (Models A and B)

[Where would a topologist want to live?](topological-extremes.md#earlier-comparisons) compares the
four models below with forcing axioms and two other constructions, using ten
topological statements that cannot all hold or all fail together.

Comparing the Cohen and Random models raises a structural question: is the Cohen–Random split the most
natural division of the topological phenomena on which they disagree, or is there a cleaner regrouping
that preserves the common cardinal and tree hypotheses while sorting their disagreements into two
more coherent packages?

The answer is **yes**. Over the shared **Cohen+Random core** —
$$\neg\mathrm{CH},\quad \mathfrak{c} = 2^{\aleph_1} = \aleph_2,\quad 2^{\mathfrak{c}} < \aleph_\omega,\quad \mathfrak{b} = \mathfrak{s} = \mathfrak{t} = \aleph_1,\quad \text{a binary Souslin tree}$$
— the Cohen and Random models sit on the **anti-diagonal** of $(\mathrm{cov}(\mathcal{M}) = \aleph_1,\; \mathrm{non}(\mathcal{M}) = \aleph_1)$:
each one mixes one "small/pathological" category invariant at $\aleph_1$ (with its singular set of reals)
with one "large/tame" category invariant above $\aleph_1$. Moving to the **main diagonal** while keeping
the exact same Cohen+Random core produces two cleaner forcing universes:

- **Model A (Length-$\omega_2$ finite-support iteration of single-real random forcing over $L$):**
  realises the **tame-at-$\aleph_1$ corner**
  $$\mathrm{cov}(\mathcal{M}) > \aleph_1,\quad \mathfrak{d} > \aleph_1,\quad \mathrm{non}(\mathcal{M}) > \aleph_1,\quad \text{no Luzin set},\quad \text{no Sierpiński set}$$
  while preserving the full Cohen+Random core ($\neg\mathrm{CH}$, $\mathfrak{c} = 2^{\aleph_1} = \aleph_2$,
  $2^{\mathfrak{c}} < \aleph_\omega$, $\mathfrak{b} = \mathfrak{s} = \mathfrak{t} = \aleph_1$, and a binary Souslin tree).
  Topologically, every Lindelöf space of size $\aleph_1$ is Rothberger (hence Menger), the $\aleph_1$-Baire
  category theorem holds for crowded Polish spaces, and every crowded separable metrizable space of size
  $\aleph_1$ is meagre in itself — yet Todorčević's strong $S$-spaces ($\mathfrak{b} = \aleph_1$),
  first-countable sequential Franklin–Rajagopalan spaces ($\mathfrak{t} = \aleph_1 < \mathfrak{c}$), and
  Suslin lines all still exist. The same is true of the separable
  [Fedorchuk 1977 compactum](../../content/spaces/fedorchuk-77-sep-zd/index.md).
  The [uniform ground bound](../../lean/TopologyByExample/Forcing/FSRandom/Bounding.lean)
  gives a [splitting family](../../lean/TopologyByExample/Forcing/FSRandom/Splitting.lean)
  of size $\aleph_1$ even though the dominating number is large. (The set-theoretic hypotheses are formalised in
  [`FSRandom/Model.lean`](../../lean/TopologyByExample/Forcing/FSRandom/Model.lean) as
  `TopologyByExample.Forcing.exists_ctm_finiteSupportRandom`; canonical page
  [`fs-iterated-random-model.md`](../../content/theorems/fs-iterated-random-model.md).)

- **Model B (Length-$\omega_2$ countable-support iteration of Sacks forcing over $L$):**
  realises the **pathological-at-$\aleph_1$ corner**
  $$\mathfrak{d} = \mathfrak{b} = \mathfrak{s} = \mathfrak{t} = \mathrm{cov}(\mathcal{M}) = \mathrm{non}(\mathcal{M}) = \aleph_1,\quad \text{Luzin set},\quad \text{Sierpiński set}$$
  while preserving the full Cohen+Random core ($\neg\mathrm{CH}$, $\mathfrak{c} = 2^{\aleph_1} = \aleph_2$,
  $2^{\mathfrak{c}} < \aleph_\omega$, and a binary Souslin tree).
  Topologically, Model B retains the following $\aleph_1$-combinatorial and singular-set counterexamples from $V = L$
  (Luzin sets, Sierpiński sets, non-Menger and crowded second-category subspaces of $\mathbb{N}^{\mathbb{N}}$
  of size $\aleph_1$, failure of $\aleph_1$-Baire, Suslin lines and strong $S$-spaces).
  It also has a non-sequentially-compact $2^{\omega_1}$ of size $\mathfrak{c}$ and Fedorchuk's
  1977 compacta, since here $\mathfrak{s}=\aleph_1$ and $2^{\aleph_1} = \mathfrak{c} = \aleph_2$.
  The cardinal arithmetic also implies that every Hausdorff space of size $\aleph_1$ is totally path
  disconnected and has weight $\le \mathfrak{c}$. (The set-theoretic hypotheses are formalised in
  [`Sacks/Model.lean`](../../lean/TopologyByExample/Forcing/Sacks/Model.lean) as
  `TopologyByExample.Forcing.exists_ctm_sacks`; canonical page
  [`sacks-model.md`](../../content/theorems/sacks-model.md).)

Together with Models 2 and 9, these establish the Lean-verified **Four-Model Diagonal Regrouping Theorem**
(`TopologyByExample.Forcing.four_models_diagonal_regrouping` in
[`Sacks/Model.lean`](../../lean/TopologyByExample/Forcing/Sacks/Model.lean); canonical page
[`four-models-diagonal-regrouping.md`](../../content/theorems/four-models-diagonal-regrouping.md)):
holding the shared core ($\mathfrak{c} = 2^{\aleph_1} = \aleph_2$, $2^{\mathfrak c}<\aleph_\omega$,
$\mathfrak{b} = \mathfrak{s} = \mathfrak{t} = \aleph_1$, binary Souslin tree) fixed, all four corners of
$(\mathrm{cov}(\mathcal{M}) = \aleph_1,\; \mathrm{non}(\mathcal{M}) = \aleph_1)$ and the matching
Luzin/Sierpiński existence patterns are realised by countable transitive models of $\mathrm{ZFC}$:

| Property / Principle | **Cohen** (Model 2) | **Random** (Model 9) | **Model A** (FS Random) | **Model B** (CS Sacks) |
|---|:---:|:---:|:---:|:---:|
| Diagonal position | Anti-diagonal | Anti-diagonal | Main diagonal (tame) | Main diagonal (pathological) |
| $\neg\mathrm{CH},\; \mathfrak{c} = 2^{\aleph_1} = \aleph_2,\; 2^{\mathfrak{c}} < \aleph_\omega$ | **T (Lean)** | **T (Lean)** | **T (Lean)** | **T (Lean)** |
| $\mathfrak{b} = \aleph_1,\; \mathfrak{t} = \aleph_1$, binary Souslin tree | **T (Lean)** | **T (Lean)** | **T (Lean)** | **T (Lean)** |
| $\mathfrak{s} = \aleph_1$ | **T (Lean)** | **T (Lean)** | **T (Lean)** | **T (Lean)** |
| $\mathfrak{d} = \aleph_1$ | **F (Lean)** | **T (Lean)** | **F (Lean)** | **T (Lean)** |
| $\mathrm{cov}(\mathcal{M}) = \aleph_1$ | **F (Lean)** | **T (Lean)** | **F (Lean)** | **T (Lean)** |
| $\mathrm{non}(\mathcal{M}) = \aleph_1$ | **T (Lean)** | **F (Lean)** | **F (Lean)** | **T (Lean)** |
| Luzin set exists | **T (Lean)** | **F (Lean)** | **F (Lean)** | **T (Lean)** |
| Sierpiński set exists | **F (Lean)** | **T (Lean)** | **F (Lean)** | **T (Lean)** |
| Every Lindelöf space of size $\aleph_1$ is Rothberger; $\aleph_1$-Baire | **T** | **F** | **T** | **F** |
| Every crowded sep. metrizable space of size $\aleph_1$ is meagre | **F** | **T** | **T** | **F** |

---

## 8. Index of Verified Artifacts

### Lean 4 modules

- [`lean/TopologyByExample/Axioms/CichonDiagram.lean`](../../lean/TopologyByExample/Axioms/CichonDiagram.lean) — Crowded Polish Baire-space embedding, Cichoń invariants ($\mathrm{cov}(\mathcal{M}), \mathrm{non}(\mathcal{M}), \mathrm{cov}(\mathcal{N}), \mathrm{non}(\mathcal{N})$), Rothberger's inequalities, $\mathsf{MA}(\aleph_1)$ refutations, Sierpiński sets, and the consequences of Luzin and Sierpiński sets for the category invariants.
- [`lean/TopologyByExample/Theorems/CohenAndRandomTopology.lean`](../../lean/TopologyByExample/Theorems/CohenAndRandomTopology.lean) — Small Lindelöf Menger/Rothberger/Hurewicz theorems and sharpness, Cohen-regime Rothberger non-Hurewicz witness, crowded separable metrizable second-category obstruction and sharpness, $\aleph_1$-Baire category theorem, Rothberger $\mathbb{R}$-subset nullness, Luzin and Sierpiński topological duality profiles, and `not_cohenTwoColumns_of_diamond`.
- [`lean/TopologyByExample/Forcing/CantorSpace/Basic.lean`](../../lean/TopologyByExample/Forcing/CantorSpace/Basic.lean) — Internal CTM definitions (`MeagreCoveringEqAleph1In`, `MeagreUniformityEqAleph1In`, `ExistsLuzinSetIn`, `ExistsSierpinskiSetIn`) and ZFC internal implications.
- [`CantorSpace/Luzin.lean`](../../lean/TopologyByExample/Forcing/CantorSpace/Luzin.lean), [`CantorSpace/Sierpinski.lean`](../../lean/TopologyByExample/Forcing/CantorSpace/Sierpinski.lean) and [`Cohen/Luzin.lean`](../../lean/TopologyByExample/Forcing/Cohen/Luzin.lean) — internal CH constructions (`CHIn → ExistsLuzinSetIn ∧ ExistsSierpinskiSetIn`) and Cohen Model 2 certifications (`¬MeagreCoveringEqAleph1In`, `¬ExistsSierpinskiSetIn`, `ExistsLuzinSetIn`, `MeagreUniformityEqAleph1In`).
- [`lean/TopologyByExample/Forcing/Random/SouslinTrees.lean`](../../lean/TopologyByExample/Forcing/Random/SouslinTrees.lean) — Random forcing base: binary Souslin tree preservation (`randomPoset_preserves_binarySouslinTree`), random real coding, support bounds, tree measure algebra, cylinder trees, product measure, and fixed-support finite exhaustion.
- [`lean/TopologyByExample/Forcing/Random/Sierpinski.lean`](../../lean/TopologyByExample/Forcing/Random/Sierpinski.lean) — Random Model 9 certifications (`randomPoset_existsSierpinskiSetIn`, `randomPoset_not_meagreUniformityEqAleph1In`, `randomPoset_not_existsLuzinSetIn`), full CTM profiles for Models 1, 2, 4, and 9, and `four_universes_cichon_separation`.
- [`lean/TopologyByExample/Forcing/FSRandom/`](../../lean/TopologyByExample/Forcing/FSRandom/Model.lean) — **Model A** (length-$\omega_2$ finite-support iteration of single-real random forcing over $L$): tree-name bookkeeping, random real coding, cardinal arithmetic, $\mathrm{cov}(\mathcal{M}) > \aleph_1$ via $0$-th-bit Cohen reals, $\mathrm{non}(\mathcal{M}) > \aleph_1$ via Rothberger-XOR covering, $\mathfrak{b} = \mathfrak{s} = \mathfrak{t} = \aleph_1$ via a uniform bound and alternating intervals, productive ccc and binary Souslin tree preservation, and `exists_ctm_finiteSupportRandom`.
- [`lean/TopologyByExample/Forcing/Sacks/`](../../lean/TopologyByExample/Forcing/Sacks/Model.lean) — **Model B** (length-$\omega_2$ countable-support iteration of Sacks forcing over $L$): perfect binary trees, fusion, finite antichain narrowing and the Sacks slalom property, cardinal arithmetic, $\mathfrak{d} = \mathfrak{b} = \mathfrak{s} = \mathfrak{t} = \mathrm{cov}(\mathcal{M}) = \aleph_1$, Luzin and Sierpiński set preservation (yielding $\mathrm{non}(\mathcal{M}) = \aleph_1$), binary Souslin tree preservation, `exists_ctm_sacks`, and `four_models_diagonal_regrouping`.

### Canonical Content Records (`content/`)

- **New Axioms (`content/axioms/`):**
  `dominating-number-aleph-one.md`, `meagre-covering-aleph-one.md`, `meagre-uniformity-aleph-one.md`,
  `exists-luzin-set.md`, `exists-sierpinski-set.md` (plus negation consistency update on
  `cohen-two-columns.md` and joint consistency entry in `content/consistency.yaml`).
- **New Theorems (`content/theorems/`):**
  12 pages with axiom implication metadata, 3 conditional `implication` pages (Menger, Rothberger, and
  second-category obstructions at $\aleph_1$), and 12 general theorems covering the crowded Polish
  Baire embedding, Rothberger nullness, $\aleph_1$-Baire category, sharpness witnesses, Luzin and
  Sierpiński topological profiles, the four-universe Cichoń separation, the finite-support iterated
  random forcing model (`fs-iterated-random-model.md`), the iterated Sacks forcing model
  (`sacks-model.md`), and the four-model diagonal regrouping theorem
  (`four-models-diagonal-regrouping.md`).

---

This note was written by Gemini (Google's AI model) and revised by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
