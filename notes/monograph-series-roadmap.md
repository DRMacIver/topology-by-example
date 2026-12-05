# Monograph Series Roadmap: Focused Categories, Cardinal Invariants, and Set Theory

Recorded 5 December 2026. This note captures the owner's strategic direction for future volumes of the *Topology by Example* monograph series and the supporting infrastructure needed to grow the project into a semi-autonomous combinatorial research programme.

## 1. Strategic Shift: Focused-Category Monographs

Volume 1 (*Separation, Connectedness, and Covering*) demonstrated that the formalised classification pipeline — Lean 4 obstruction cores, operator transfer calculi, SAT-backed sparse exhaustion certificates, and data-backed LaTeX monographs — works at scale across arbitrary topological spaces. However, classifying arbitrary spaces devotes a large share of combinatorial effort to non-$T_0$, non-Hausdorff, and disconnected constructions.

Future volumes will instead target **focused categories of spaces** where strong ambient hypotheses collapse the elementary separation and disconnectedness noise automatically, directing the combinatorial grid straight toward rich classical and modern research topology:

1. **Volume 1 (published, v0.1.1):** *Separation, Connectedness, and Covering* — 30 properties over arbitrary topological spaces.
2. **WIP Monograph (staging ground, v0.1.0):** *Other Properties* — unnumbered 26-property union of the six earlier smaller collections, expected to be split or superseded rather than graduating directly to a numbered volume.
3. **Volume 2 (next target):** *Compact Hausdorff Spaces* (`ambient: [compact, t2]`), paired with the entry into **cardinal-invariant polytopes**.
4. **Volume 3 (follow-on):** *Continua* (`ambient: [compact, connected, t2]`), building directly on Volume 2's compact Hausdorff machinery.
5. **Later / deferred volumes:**
   - *Polish Spaces* (`ambient: [polish]`) — high interest, but deferred until a dedicated descriptive set theory foundation is built (Borel/analytic/coanalytic hierarchies, dichotomy theorems, Polish group actions).
   - *Topological Groups* — lower personal priority for now (pulls in substantial algebraic/group-theoretic machinery), though a natural later or contributed volume.

In parallel, textbook auto-formalisation pipelines (including Engelking's *General Topology* already landing on `main`, and planned work on combinatorial set theory and forcing) will supply the shared mathematical substrate that these monographs consume rather than re-proving classical theorems ad hoc.

---

## 2. Volume 2 Prospectus: Compact Hausdorff Spaces & Cardinal Invariants

### Why start here

Restricting to compact Hausdorff spaces automatically settles $T_0$ through $T_4$, paracompactness, Lindelöfness, $\sigma$-compactness, countable compactness, and weak local compactness. The project already holds a substantial seed library of compacta (Cantor set, double arrow, lexicographic square, $\omega_1 + 1$, long circle, $\beta\mathbb{N}$, Helly space, Alexandroff double circle, continuum cubes, Suslin continua, scattered quotients, one-point compactifications), and Engelking provides Stone–Čech compactifications, inverse limits, dyadic spaces, and dimension theory.

### Candidate property families

- **Convergence and tightness:** metrizable, first countable, Fréchet–Urysohn, sequential, countable tightness, radial, pseudoradial, sequentially compact.
- **Hereditary properties:** completely normal ($T_5^*$), perfectly normal ($T_6^*$), hereditarily paracompact, hereditarily separable, hereditarily Lindelöf (S- and L-space frontier).
- **Structure and functional-analysis compacta:** scattered, zero-dimensional, linearly orderable (LOTS) / compact suborderable, dyadic, extremally disconnected (Stonean), $F$-space, Dugundji, Eberlein, Corson, Rosenthal, Valdivia, angelic, and Efimov-type coordinates ("contains a nontrivial convergent sequence", "contains a copy of $\beta\mathbb{N}$").
- **Cardinal-invariant entry point:** In compact Hausdorff spaces, cardinal invariants obey a tight web of classical inequalities ($\psi(X) = \chi(X)$, $w(X) = \mathrm{nw}(X) \le 2^{d(X)}$, Arhangel'skiĭ's $|X| \le 2^{\chi(X)}$, Šapirovskiĭ's $\pi\chi(X) \le t(X)$, $c(X) \le d(X) \le w(X)$). The binary countable/uncountable shadows (`metrizable`, `separable`, `first-countable`, `countable-tightness`, `ccc`, `hereditarily-separable`, `hereditarily-lindelof`, $|X| \le \mathfrak{c}$) fit directly into the existing binary framework; pairwise cardinal-invariant relations ($t < \chi$, $d < w$, $c < d$, $\pi\chi < t$, $hd < hL$, etc.) can then be layered on top of the exact same pool of spaces as a cardinal-invariant polytope.

### Category-preserving operators

- Finite and countable Cartesian products, closed-point wedges, one-point compactifications of locally compact Hausdorff spaces, Stone–Čech compactifications and remainders, inverse limits of compact Hausdorff systems, Alexandroff duplicates, and Vietoris hyperspaces.

---

## 3. Volume 3 Prospectus: Continua (Metric and Non-Metric)

### Convention

We adopt the general-topology convention (Engelking §6.1, Willard §28, *Encyclopedia of General Topology*): a **continuum** is a **compact, connected, Hausdorff** space, **without requiring metrizability** (the empty/singleton convention will be pinned explicitly at the start of the volume). Making `metrizable` (alongside `first-countable` and `separable`) a coordinate of the study lets the classification capture the rich contrast between metric continua and non-metric continua (Bellamy's continua, $\beta[0, \infty) \setminus [0, \infty)$, $\omega_1$-arcs, Suslin continua, Fedorčuk's compacta, non-metric homogeneous continua) while building directly on Volume 2.

### Candidate property families

- **Size and metrizability:** metrizable, first countable, separable, nondegenerate.
- **Local and path structure:** locally connected (Peano when metrizable), arcwise connected, path connected, uniquely arcwise connected, aposyndetic, semi-locally connected, locally arcwise connected.
- **Decomposability and irreducibility:** decomposable, hereditarily decomposable, indecomposable, hereditarily indecomposable, irreducible between two points.
- **Coherence, acyclicity, and dynamics:** unicoherent, hereditarily unicoherent, dendroid, dendrite, Kelley's property, contractible, fixed-point property (FPP).
- **Global / inverse-limit structure and dimension:** chainable (arc-like), circle-like, tree-like, homogeneous, $\dim X \le 1$ (and for non-metric continua, $\mathrm{ind}$ / $\mathrm{Ind}$ / $\dim$ comparisons).

### Category-preserving operators

- Cartesian products $X \times Y$, closed-point wedges $X \vee Y$, cones $C(X)$, suspensions $\Sigma X$, hyperspaces $2^X$ and $C(X)$ (the continuum of subcontinua), inverse limits $\varprojlim (X_\alpha, f_\alpha)$, and Stone–Čech remainders of locally compact non-compact connected spaces.

---

## 4. Infrastructure Prerequisites

### 4.1 First-class `ambient` hypotheses on slices and monographs

Currently, a slice classifies arbitrary `Type` spaces. Before launching Volume 2, we should add first-class **`ambient` hypotheses** to slices/monographs (e.g. `ambient: [compact, t2]` for Compact Hausdorff, `ambient: [compact, connected, t2]` for Continua, `ambient: [polish]` for Polish spaces):

- **Content schema:** A slice declares `ambient: [<property-id>, ...]`. All properties in `ambient` are fixed as background assumptions rather than binary coordinates of the classification table.
- **Lean certificate bundles:** `CandidateCoverage` and `StudyClassification` quantify over spaces satisfying the ambient predicates:
  ```lean
  ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X], ...
  ```
  Obstruction theorems and operator transfer rules in the study may assume the ambient predicates, and witness recipes must preserve them.
- **Partial-profile compatibility:** Category-specific properties (such as `dyadic`, `eberlein`, `indecomposable`, `unicoherent`, `chainable`) need only be defined and evaluated on spaces belonging to the ambient category; existing general spaces outside the category are untouched.
- **Site & monograph presentation:** The companion page, Decide-a-combination widget, Hasse diagram, and generated LaTeX tables display the ambient category clearly at the top ("Classification of compact Hausdorff spaces") rather than repeating the fixed ambient axioms on every row.

### 4.2 The Axiom Poset and the Forcing Boundary

Compact Hausdorff spaces, cardinal invariants, and non-metric continua rapidly encounter set-theoretic independence. Integrating set theory cleanly works best as a **two-layer architecture** that avoids ever rewriting native-Lean topological spaces inside a forcing model `M[G]`:

1. **Layer 1 — Native-Lean Axiom Poset (do soon):**
   - Consolidate standard set-theoretic axioms and cardinal-characteristic hypotheses ($\mathsf{CH}$, $\diamondsuit$, $\diamondsuit^+$, $\mathsf{MA}_{\omega_1}$, $\mathsf{MA}(\sigma\text{-centered})$, $\mathsf{PFA}$, $\mathsf{ST}$, $\mathfrak{p} = \mathfrak{c}$, $\mathfrak{t} = \aleph_1$, $\mathfrak{b} = \aleph_1$, $\mathfrak{b} < \mathfrak{d}$, $\mathsf{NCF}$, club guessing, Cichoń-diagram relations) under `TopologyByExample/Axioms/`.
   - Prove the ZFC implications between them in a central poset module (e.g. $\diamondsuit \Rightarrow \mathsf{CH}$, $\diamondsuit \Rightarrow \mathsf{ST}$, $\mathsf{CH} \Rightarrow \mathfrak{p} = \mathfrak{t} = \mathfrak{b} = \mathfrak{d} = \mathfrak{s} = \mathfrak{a} = \aleph_1$, $\mathfrak{p} \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{d} \le \mathfrak{c}$, $\mathsf{MA}(\sigma\text{-centered}) \Rightarrow \mathfrak{p} = \mathfrak{c}$, $\mathsf{PFA} \Rightarrow \neg\mathsf{ST} \land \mathfrak{c} = \aleph_2$).
   - Keep all topological spaces, theorems, and slice certificates in native Lean `Type u`, parameterized by explicit axiom hypotheses from the poset. This immediately unlocks automated **relative independence detection** ("realised under $A_1$, refuted under $A_2$").
2. **Layer 2 — Formalised Combinatorial Set Theory and Forcing (follow-on):**
   - Plan to run Lorenz Halbeisen's *Combinatorial Set Theory: With a Gentle Introduction to Forcing* through the same auto-formalisation pipeline used for Engelking.
   - Its first half directly populates the ZFC combinatorial backbone of Layer 1 (cardinal characteristics, ultrafilters, MAD families, Ramsey theory, $\mathsf{MA}$, Suslin trees, $\diamondsuit$).
   - Its forcing chapters supply the **metatheoretic consistency certificates** (`Con(ZFC) → Con(ZFC + A)`) backing the axioms of Layer 1 inside a formal model of set theory — cleanly decoupled from native-`Type` topology via the Axiom Poset interface. (When beginning the forcing formalisation, evaluate countable transitive models $M[G]$ as in Halbeisen vs Boolean-valued models $V^{\mathbb{B}}$ as in Flypitch for ergonomics in Lean 4.)

---

## 5. The Semi-Autonomous Research Loop

The long-term aim is not merely to catalogue known counterexamples, but to use the combinatorial structure of the formalised theory to surface genuine research questions and constructions:

1. **Seed the category:** Import textbook theorems (Engelking, Halbeisen, category-specific references), benchmark spaces, and category-preserving operators into the ambient slice.
2. **Close and cover:** Run SAT-backed obstruction closure and operator search to compute the minimal unresolved frontier.
3. **Triage the frontier:** Classify each minimal unresolved combination into:
   - *(a)* a known ZFC construction not yet formalised;
   - *(b)* a known obstruction theorem missing from the library;
   - *(c)* a recognised open problem or independence boundary in the literature; or
   - *(d)* an apparently unstudied combination not ruled out by known theorems or hit by standard operators.
4. **Iterate:** Formalising *(a)* and *(b)* shrinks the frontier and enriches the shared library; *(c)* and *(d)* become structured research targets where agents can test candidate constructions, explore axiom boundaries in the Axiom Poset, or search for new obstructions — with Lean verification acting as the ground-truth arbiter throughout.

---

## 6. Presentation and Versioning Conventions

- **Semantic versioning enforced in CI:** Every modification to an existing monograph requires a SemVer bump in `monograph.yaml` (`MAJOR`: major restructuring, `MINOR`: changed theorems/spaces, `PATCH`: editorial/rewording pass), checked automatically by `monographs/build.py --check-versions-against <base>`.
- **Direct mathematical framing:** Avoid emphasising raw $2^n$ Boolean-cube sizes or huge counts of excluded combinations (`content/STYLE.md`); state the ambient category, exclusion theorems, candidate cover, ZFC witnesses, conditional witnesses, and open frontier directly.

---

This note was written by Antigravity (Google's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
