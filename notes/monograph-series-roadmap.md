# Monograph Series Roadmap: Focused Categories, Cardinal Invariants, and Set Theory

Recorded 5 December 2026; status updated 9 December 2026. This note captures the owner's strategic direction for the *Topology by Example* monograph series and the supporting infrastructure needed to grow the project into a semi-autonomous combinatorial research programme.

**Numbering update, 15 December 2026.** [*Finite T0 Spaces*](../monographs/03-finite-t0-spaces/)
and [*Cardinal Functions of Topological Spaces*](../monographs/04-cardinal-functions/)
became Volumes 3 and 4. The prospectus for *Continua* and the inventory below
retain the December 9 plan. See the [current roadmap](ROADMAP.md) for the
published results and the remaining questions.

## 1. Strategic Shift: Focused-Category Monographs

Volume 1 (*Separation, Connectedness, and Covering*) demonstrated that the formalised classification pipeline — Lean 4 obstruction cores, operator transfer calculi, SAT-backed sparse exhaustion certificates, and data-backed LaTeX monographs — works at scale across arbitrary topological spaces. However, classifying arbitrary spaces devotes a large share of combinatorial effort to non-$T_0$, non-Hausdorff, and disconnected constructions.

Subsequent volumes and drafts therefore target **focused categories of spaces** where strong ambient hypotheses collapse elementary separation and disconnectedness noise automatically, directing the combinatorial grid straight toward rich classical and modern research topology:

1. **Volume 1 (published, `v0.3.1`):** *Separation, Connectedness, and Covering* — complete classification of 30 properties over arbitrary topological spaces (1,448 ZFC + 19 conditional = 1,467 realisable profiles).
2. **Volume 2 (published, `v0.11.1`):** *Compact Hausdorff Spaces* (`ambient: [compact, t2]`) — 28 properties, 438/598 resolved (179 ZFC + 259 conditional) plus 154/160 remaining conditionally refuted in Lean 4, leaving 6 doubly open Efimov profiles.
3. **Companion work, now replaced by Volume 5:** *Set Theory by Example*, subsumed by *Set-Theoretic Universes for Topology* (`monographs/05-set-theoretic-universes-for-topology/`). It covered machine-checked CTM forcing (15 models of ZFC including Gödel's $L$, Laver, NSV, and Baumgartner's $\mathsf{PFA}$ model), 22 axioms, van Douwen's diagram, 19/19 syntactic ZFC independence, and 15/15 joint-consistency certifications backing the topological volumes.
4. **Active WIP Monographs (`monographs/wip/`):**
   - *Cardinal Functions of Topological Spaces* (`v0.1.0`) — 15 cardinal functions, Pospíšil/Arhangel'skiĭ/Hajnal–Juhász inequalities, tropical witness calculus, and the Classic Six classification (174 ZFC + 677 gap witnesses, 677 strict ZFC-independence pairs).
   - *Non-Hausdorff Topology and Domain Theory* (`v0.1.0`, `ambient: [t0]`) — 23 properties (1,117/1,897 witnessed in ZFC, 0 unresolved pairs, 6 complete layers; Hofmann–Mislove, Hofmann–Lawson, Nachbin–Hochster, Kleene).
   - *Polish Spaces* (`v0.4.3`, `ambient: [completely-metrizable, separable]`) — 31 properties (230/2,927 witnessed across all 6 dimension strata; Herrlich, Brouwer, Alexandroff–Urysohn, Milnor's hairy ball, Keller, Bing, Rubin–Schori–Walsh, Pol).
   - *Homeomorphism Groups* (`v0.5.0`, `ambient: [t0]`) — 23 properties of $\mathrm{Homeo}(X)$ (62/4,655 witnessed, with Arens, Ford and CDH orbit obstructions).
   - *Weak Separation and Compact Subsets* (`v0.2.0`) covers all 249 candidate profiles of 15 properties under diamond. There are 218 ZFC constructions and 10 opposite outcomes under diamond versus PFA with $\mathfrak t=\mathfrak c$ (relative to a supercompact on the latter side). The 21 remaining conditional profiles reduce to four by finite sums.
   - *Other Properties* (`v0.1.1`) — unnumbered 26-property union of the six earlier smaller collections, expected to be split or superseded rather than graduating directly to a numbered volume.
5. **Volume 3 (next numbered target):** *Continua* (`ambient: [compact, connected, t2]`), building directly on Volume 2's compact Hausdorff machinery.
6. **Later / deferred volumes:**
   - *Topological Groups* — lower personal priority for now (pulls in substantial algebraic/group-theoretic machinery), though a natural later or contributed volume.

In parallel, two consolidated experimental Tier-2 textbook formalisations are live under `lean/Textbooks/` — Engelking's *General Topology* (Ch. 1–8; 88 files, 8,636 declarations, 0/29 glossary bridges proved) and Halbeisen's *Combinatorial Set Theory* (1,113 of 1,898 items; 68 files, 3,318 declarations, unbridged), both with zero `sorry`/axioms and not independently statement-audited — supplying an internal searchable lemma pool alongside `TopologyByExample/Forcing/`.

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

## 4. Infrastructure Prerequisites (Completed)

### 4.1 First-class `ambient` hypotheses on slices and monographs *(implemented)*

First-class **`ambient` hypotheses** are now implemented across `content/slices/`, sparse Lean certificates, and the site/monograph pipeline (used in Volume 2 `compact-hausdorff`, `polish-spaces`, `non-hausdorff-domain-theory`, and `homeomorphism-groups`):

- **Content schema:** A slice declares `ambient: [<property-id>, ...]`. All properties in `ambient` are fixed as background assumptions rather than binary coordinates of the classification table.
- **Lean certificate bundles:** `CandidateCoverage` and `StudyClassification` quantify over spaces satisfying the ambient predicates:
  ```lean
  ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X], ...
  ```
  Obstruction theorems and operator transfer rules in the study may assume the ambient predicates, and witness recipes must preserve them.
- **Partial-profile compatibility:** Category-specific properties (such as `dyadic`, `eberlein`, `indecomposable`, `unicoherent`, `chainable`) need only be defined and evaluated on spaces belonging to the ambient category; existing general spaces outside the category are untouched.
- **Site & monograph presentation:** The companion page, Decide-a-combination widget, Hasse diagram, and generated LaTeX tables display the ambient category clearly at the top ("Classification of compact Hausdorff spaces") rather than repeating the fixed ambient axioms on every row.

### 4.2 The Axiom Poset and the Forcing Boundary *(implemented)*

Both layers of the two-layer architecture are now implemented and verified in Lean 4:

1. **Layer 1 — Native-Lean Axiom Poset (`TopologyByExample/Axioms/`):** Consolidates 21+ set-theoretic axioms and cardinal-characteristic hypotheses ($\mathsf{CH}$, $\diamondsuit$, $\diamondsuit_{\mathrm{stat}}$, $\mathsf{MA}_{\omega_1}$, $\mathsf{MA}(\sigma\text{-centred})$, $\mathsf{PFA}$, $\mathsf{OCA}$, $\mathsf{ST}$, $\mathfrak{p} = \mathfrak{c}$, $\mathfrak{t} = \aleph_1$, $\mathfrak{b} = \aleph_1$, $\mathfrak{s} = \aleph_1$, $\mathsf{NSV}$, $\mathsf{NSV}_\sigma$, etc.) with ZFC implications proved natively in Lean `Type u`.
2. **Layer 2 — Experimental Tier-2 Combinatorial Set Theory and CTM Forcing (`lean/Textbooks/Halbeisen/` and `TopologyByExample/Forcing/`):** 1,113 of 1,898 items of Halbeisen's *Combinatorial Set Theory* have been bulk-formalised and consolidated under `lean/Textbooks/Halbeisen/` (Tier 2, unbridged and unaudited), and `TopologyByExample/Forcing/` builds a countable-transitive-model forcing framework inside Lean's universe hierarchy covering 15 models (including Gödel's $L$, Laver, NSV, and Baumgartner's $\mathsf{PFA}$ model from a supercompact cardinal), unprovability in the library's first-order ZFC calculus (proved sound for transitive models) for 19 core axiom sentences, and joint-consistency certificates — the models are presented in Volume 5, *Set-Theoretic Universes for Topology* (see `Forcing/Certificates/Basic.lean` for the exact scope of these certificates).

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

This note was written by Antigravity (Google's AI model) and updated by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
