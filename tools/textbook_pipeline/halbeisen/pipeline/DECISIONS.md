# Halbeisen formalization: conventions every agent follows

The book is Halbeisen, *Combinatorial Set Theory* (3rd ed., 2025), called "the book" below. This document is the
rulebook for every agent in the pipeline (`pipeline/workflows/*.js`) and for the coordinator. Prompts cite its
sections by number (R3, C2, …). It is written to be committed later: it contains no text from the book.

Paths are relative to `work/halbeisen/` (call it `HB/`) unless they start with `lean/`, which is relative to the
repository root. Lean sources live under `lean/Textbooks/Halbeisen/`; the library root is
`lean/Textbooks/Halbeisen.lean`; everything is in namespace `Halbeisen`.

How decisions change: an entry here changes only by the coordinator, with a dated line in §11 saying what changed
and why. Decisions taken item by item during a run (errata, statement corrections, degenerate-case hypotheses) are
not edited into this file: reviewers return them as structured log entries and `scripts/hb_log.py` collects them
into `HB/pipeline/DECISIONS-LOG.md` (generated; §11 explains).

---

## 0. Sources and working files

- **Page index.** Every working file uses the 1-based PDF page index, zero-padded to three digits (`p097`).
  The offset to the printed page number is **not constant** (16 at the front, smaller at the back, because the
  e-book omits blank pages): the printed page of each index is in `HB/pages/page-map.tsv`; the transcription
  work-list passes it to each agent in `args`, so agents never read the map. Chapter `NN` is two digits (`ch04`).
- **Inputs per page:** `HB/pages/pNNN.png` (rendered page image) and `HB/pages/pNNN.txt` (the PDF text layer for
  that page). The text layer is clean prose but **loses or garbles mathematics** (see `pipeline/TRANSCRIPTION.md`);
  the image is the authority. Never read or cite the PDF itself; never write its file name anywhere.
- **Derived working files** (all untracked, under `HB/`): `transcription/pNNN.md`, `items/chNN.json` (and
  `items/chNN/` chunk files), `glossary/chNN.md` (plain-English glossary docs), `status/<stage>/<id>/<step>.json`,
  `reports/`. Transcriptions and items contain the book's text: they never leave `work/`.
- **Copyright.** Nothing verbatim from the book enters `lean/` or any file meant to be committed (this file,
  the workflow scripts, `RUNBOOK.md`). Lean docstrings paraphrase in our own words, briefly, and cite by number.
  Standard terminology ("homogeneous set", "mad family", "Ramsey ultrafilter") is not copying.

---

## 1. Representation of the book's standing objects (R)

The book is ZFC set theory: everything is a set, ordinals are von Neumann ordinals, cardinals are initial ordinals.
Lean is type theory with classical logic and choice. The rules below say how each recurring object of the book is
rendered. Names marked **[v]** were checked to exist in the pinned Mathlib
(`work/halbeisen/build/.lake/packages/mathlib/Mathlib/`); everything else is to be confirmed by the glossary agent by grepping
those sources. Translators and provers **search the Mathlib sources; they never guess a lemma name.**

### R1. ω, natural numbers, finite ordinals

- ω as a set of numbers is `ℕ`. A number `n ∈ ω` is `n : ℕ`.
- The book identifies `n` with the set `{0, …, n-1}`. When `n` is used **as a set** (`[N]^n` where `N` is a set,
  `ω \ n`, `x ⊆ n`, "`P(a_n + 1)`"), render it as `Finset.range n` (when a `Finset` is wanted) or `Set.Iio n`
  (when a `Set ℕ` is wanted). When it is a **colour set or index set** (`π : X → r`, `i ∈ n` as an index),
  use `Fin r` / `Fin n`.
- "Positive number r" is `(r : ℕ) (hr : 0 < r)`. Colourings with `r` colours take values in `Fin r`.
- Sequences indexed by ω are functions `ℕ → α` (Mathlib's `Stream' α` only where a Mathlib theorem is stated
  with it, e.g. Hindman).
- `[n, m] := {i : n ≤ i ≤ m}` is `Finset.Icc n m`; `[a, b) = Finset.Ico a b` (or `Set.Ico` for sets).

### R2. Subsets of a given size: `[S]^n`, `[S]^{<ω}` = `fin(S)`, `[S]^ω`

- An element of `[S]^n` or of `fin(S)` is a **`Finset α`** (with `↑x ⊆ S` and `x.card = n`). Glossary:
  `Halbeisen.finSubsets (S : Set α) (n : ℕ) : Set (Finset α)` with notation `[S]^n`, and
  `Halbeisen.finSets (S : Set α) : Set (Finset α)` for `fin(S)`; bridge to Mathlib's `Set.powersetCard` **[v]**
  (`Mathlib/Data/Set/PowersetCard.lean`, the type `{s : Finset α // s.card = n}`) and `Finset.powersetCard` **[v]**.
- An element of `[ω]^ω` or of `P(ω)` is a **`Set ℕ`**. `[S]^ω` for `S : Set ℕ` is
  `{x : Set ℕ | x ⊆ S ∧ x.Infinite}`; for a general `S : Set α` (the book: countably infinite subsets) it is
  `{x | x ⊆ S ∧ x.Infinite ∧ x.Countable}`. Glossary: `Halbeisen.infSubsets` with notation `[S]^ω`. Over ω the
  countability clause is dropped (every subset of `ℕ` is countable) and a bridge lemma says so.
- A family `F ⊆ [ω]^ω` is `F : Set (Set ℕ)` together with `∀ x ∈ F, x.Infinite` (or `F ⊆ [univ]^ω`).
- When a finite set meets an infinite one (`s ⊆ z` with `s ∈ fin(ω)`, `z ∈ [ω]^ω`), coerce: `↑s ⊆ z`.
- **Rule of thumb:** the book's *type* of the object decides: members of `[S]^n` / `fin(S)` are `Finset`s;
  members of `P(ω)` / `[ω]^ω` are `Set ℕ`, even when such a set happens to be finite.

### R3. Colourings and homogeneous sets

- A colouring `π : [S]^n → r` is a **total function** `π : Finset α → Fin r`; only its values on `[S]^n` matter,
  and every statement mentions only those values. (This is equivalent to the book's partial colourings in both
  universal and existential statements, since `Fin r` is nonempty for `r ≥ 1` and a colouring on `[S]^n` extends.)
  Likewise `π : [ω]^{<ω} → r` is `Finset ℕ → Fin r`, and `π : [ω]^ω → 2` is `Set ℕ → Fin 2`.
- "`H` is homogeneous for `π`" / "`[H]^n` is monochromatic": the glossary defines
  `Halbeisen.IsHomogeneous (π : Finset α → κ) (n : ℕ) (H : Set α) : Prop :=
  ∃ c, ∀ x ∈ [H]^n, π x = c` (and the equivalent pairwise form as a lemma). Note the book's degenerate case:
  `[H]^0 = {∅}` is always monochromatic.
- Colourings with infinitely many colours (Canonical Ramsey, `r = ω`) use a colour type `κ` with no finiteness.
- Products of colourings (Theorem 4.6, `[N]^{n₁} × … × [N]^{n_l}`) are functions on `Fin l → Finset ℕ`
  (tuples of finite sets), again total.

### R4. Almost inclusion, almost disjointness, eventual domination

- `x ⊆* y` ("almost contained": `x \ y` finite) is `Halbeisen.AlmostSubset x y : Prop := (x \ y).Finite`,
  notation `x ⊆* y`, for `x y : Set ℕ`. Bridge: `↔ ∀ᶠ n in Filter.cofinite, n ∈ x → n ∈ y`.
- Almost disjoint: `(x ∩ y).Finite`. `x =* y`: `(symmDiff x y).Finite` (Mathlib `symmDiff`, notation `∆` **[v]**).
- `f <* g` (eventual strict domination, "for all but finitely many k") is
  `Halbeisen.EventuallyLT f g : Prop := ∃ n₀, ∀ k ≥ n₀, f k < g k`, with the bridge
  `↔ ∀ᶠ k in Filter.atTop, f k < g k`. `≤*` likewise. Use the book's strict/non-strict version exactly.
- Pseudo-intersection, sfip, tower, splitting, reaping, unbounded, dominating, mad (note: **the book's mad
  families are infinite by definition**), independent families: glossary definitions on `Set (Set ℕ)` /
  `Set (ℕ → ℕ)`, each with the book's exact clauses.

### R5. Functions, sequences, `^ω ω`, `^ω 2`, `seq`, trees

- `^A B` (the book's prefix superscript, all functions from `A` to `B`) is the Lean function type `A → B`. So
  `^ω ω` is `ℕ → ℕ` (Baire space) and `^ω 2` is `ℕ → Fin 2` (the book's `2 = {0, 1}`); characteristic functions
  of `x ⊆ ω` are `ℕ → Fin 2` or `Set.indicator`-style functions as the glossary decides.
- `seq(A)` (finite sequences) is `List α`; `seq¹⁻¹(A)` is `{l : List α // l.Nodup}`; a sequence of length `n` used
  as a function is `Fin n → α`. `s ⊆ t` for sequences means "initial segment": `s <+: t` (`List.IsPrefix`).
  `s⌢k` is `s ++ [k]`.
- Trees of finite sequences (Sacks, Miller, Laver, Silver trees) are subsets of `List α` closed under prefixes:
  Mathlib's `Descriptive.tree α` **[v]** (`Mathlib/SetTheory/Descriptive/Tree.lean`, a `CompleteSublattice` of
  `Set (List α)`). Book-specific tree notions (perfect, superperfect, stem, splitting node, fusion) are glossary
  definitions on `Descriptive.tree`.
- Abstract trees (Chapter 20: Suslin trees, a partial order in which the predecessors of each node are
  well-ordered) are a glossary structure on a partial order, with height/levels as ordinals.
- Partial functions `Fn(I, J)` (finite partial functions) are `Halbeisen.Fn I J` := finitely supported partial
  maps; the glossary chooses between `{p : I →. J // p.Dom.Finite}` and `Finset`-graph representations and gives
  the order `p ≤ q ↔ p ⊆ q` (book: `q` extends `p`).

### R6. Cardinals and ordinals

- Cardinal numbers are Mathlib `Cardinal` **[v]**; `|A|` is `Cardinal.mk A` (`#A`) for a type or `#↥A` for a set.
  Ordinals are Mathlib `Ordinal` **[v]**.
- `ℵ₀ = ω` (as a cardinal) is `Cardinal.aleph0` (`ℵ₀`) **[v]**. `ω_α` as a cardinal is `Cardinal.aleph α`
  (`ℵ_ α`) **[v]**; `ω₁` as a cardinal is `ℵ₁` (scoped notation, `ℵ_ 1`) **[v]**. `ω_α` as an **ordinal** (an
  index set, `α ∈ ω₁`) is `Ordinal.omega α` (scoped notation `ω_ α`) **[v]** or `(ℵ_ α).ord`; prefer
  `(Cardinal.aleph 1).ord` / `Ordinal.omega 1` consistently as the glossary fixes.
- `c = 2^ω` is `Cardinal.continuum` (scoped notation `𝔠`) **[v]**, with `Cardinal.mk_real : #ℝ = 𝔠` **[v]** and
  `Cardinal.mk_set_nat : #(Set ℕ) = 𝔠` **[v]**. `κ⁺` is `Order.succ κ`. `cf(λ)` is `Ordinal.cof` /
  `Cardinal.ord`-based (glossary fixes; `Cardinal.IsRegular` **[v]**). Cardinal exponentiation `κ^μ` is
  Mathlib's `^` on `Cardinal` (`Cardinal.power_def : #α ^ #β = #(β → α)` **[v]**).
- "`α ∈ κ`" where a cardinal κ is used as a set of ordinals: index by `Set.Iio κ.ord` or `κ.ord.ToType`
  (`Ordinal.ToType` **[v]**). **Families indexed by a cardinal are stated as sets with a cardinality bound**
  (`F : Set (Set ℕ)`, `#F < h`) unless the order of the indexing matters (towers, transfinite constructions), in
  which case the index type is `Set.Iio o` for an ordinal `o` or `o.ToType`.
- CH is `Halbeisen.CH : Prop := ℵ₁ = 𝔠` (at universe 0); GCH likewise as a glossary `Prop`. They are never
  assumed globally: a statement "under CH, …" is `CH → …`.

### R7. Cardinal characteristics (Chapter 9 onward)

- Each characteristic `p, t, h, s, r, a, u, i, b, d, par, hom` (and `add(R₀)`, `cov(R₀)`, …) is a glossary
  definition of type `Cardinal.{0}`, defined as `sInf` of the set of cardinalities of witnessing families, exactly
  as the book's "smallest cardinality of a family with property P". Example shape:
  `def Halbeisen.pseudoIntersectionNumber : Cardinal.{0} := sInf {κ | ∃ F : Set (Set ℕ), (∀ x ∈ F, x.Infinite) ∧
  HasSFIP F ∧ ¬ HasPseudoIntersection F ∧ #F = κ}`, notation `𝔭` (glossary chooses notations; avoid clashes with
  Mathlib's scoped notations).
- The glossary proves for each: (a) `le_of_witness : P F → char ≤ #F`; (b) `exists_witness : ∃ F, P F ∧ #F = char`
  (this needs the witnessing set to be nonempty; the book proves that from its own observation that the defining
  set is nonempty, e.g. "ω^ω is dominating"; if the glossary cannot prove nonemptiness quickly it is a separate
  item-level fact, never an assumption hidden in the definition).
- Statements such as `ω₁ ≤ p` are `ℵ₁ ≤ Halbeisen.p` in `Cardinal.{0}`.

### R8. Filters and ultrafilters on ω

- A filter on ω (`F ⊆ P(ω)`, closed under supersets and finite intersections) is Mathlib `Filter ℕ` **[v]**. The
  book's "filter `F ⊆ [ω]^ω`" (all members infinite) is a `Filter ℕ` `F` with `∀ x ∈ F, x.Infinite`; the glossary
  provides it as a predicate and a bridge (`↔ F ⊓ Filter.cofinite`-style or `F.NeBot ∧ …` as proved).
- The Fréchet filter is `Filter.cofinite` **[v]**. "`F` is free" (contains the Fréchet filter) is
  `F ≤ Filter.cofinite` — **Mathlib's order on filters is reversed: `F ≤ G` means `F` is finer (has more sets).**
- Ultrafilters `U ⊆ P(ω)` are `Ultrafilter ℕ` **[v]**; "free (non-principal) ultrafilter", "ultrafilter on
  `[ω]^ω`" is `Ultrafilter ℕ` with `(U : Filter ℕ) ≤ Filter.cofinite`. Principal ultrafilters: `pure n`.
- `F⁺` (positive sets), `fil(A)`, happy families, P-points, Q-points, Ramsey ultrafilters, Rudin–Keisler order
  (`≤_RK`, via `Ultrafilter.map`), products of ultrafilters: glossary definitions with bridges where Mathlib has
  the notion (`Filter.generate` for `fil(A)`).
- When the book writes "`U ⊆ [ω]^ω` is an ultrafilter" it may mean a family of sets rather than a Lean
  `Ultrafilter`; statements quantify over `Ultrafilter ℕ` and use `x ∈ U` membership. The glossary gives a lemma
  that converts between "a family of sets that is an ultrafilter" (predicate on `Set (Set ℕ)`) and `Ultrafilter ℕ`,
  because some statements (happy families, free families) are about families of sets that need not be filters.

### R9. Partial orders, dense sets, antichains, generic filters, chain conditions, MA

The book's forcing conventions (Chapter 14 onward) are **"larger is stronger"**: `p ≤ q` means `q` extends `p`,
and the relation is only a preorder (not antisymmetric). The book flags that its Chapter 6 conventions differ.

| Book (Ch. 14 on) | Lean |
|---|---|
| partially ordered set `(P, ≤)` (reflexive, transitive) | `[Preorder P]` |
| `p₁, p₂` compatible (`∃ q ≥ p₁, p₂`) | glossary `Halbeisen.Compatible p₁ p₂ : Prop := ∃ q, p₁ ≤ q ∧ p₂ ≤ q` |
| antichain (pairwise **incompatible** distinct elements) | glossary `Halbeisen.IsForcingAntichain`; **not** Mathlib `IsAntichain` **[v]**, which means pairwise incomparable |
| open (upwards closed) | `IsUpperSet C` |
| dense (`∀ p ∃ q ∈ C, p ≤ q`) | `IsCofinal C` **[v]** (`Mathlib/Order/Bounds/Defs.lean`); Mathlib's `Order.Cofinal` structure **[v]** bundles it |
| filter on `P` (nonempty, directed upwards, downwards closed) | **`Order.IsIdeal`** **[v]** — same order, Mathlib calls this an *ideal*. Glossary defines `Halbeisen.IsPosetFilter` with an `iff` bridge to `Order.IsIdeal`. |
| `D`-generic filter | glossary predicate: a poset filter meeting every member of `D` |
| ccc (every antichain countable) | glossary `Halbeisen.CCC P : Prop` (forcing antichains, `Set.Countable`) |
| centred, σ-centred, countable poset | glossary predicates |
| `MA(κ)`, `MA`, `MA(P)` for a property `P` of posets | glossary `Prop`s (below) |

Prop 14.0 (countably many dense sets) is Mathlib's Rasiowa–Sikorski lemma, `Order.idealOfCofinals` with
`Order.cofinal_meets_idealOfCofinals` **[v]** (`Mathlib/Order/Ideal.lean`): the book statement is stated in the
book's form and may be proved from it.

The Chapter 6 notions (filters/ideals on Boolean algebras and posets in the *opposite* order, the Prime Ideal
Theorem) use Mathlib's `Order.PFilter`/`Order.IsPFilter` **[v]** and `Order.Ideal.IsPrime` **[v]**; the glossary
for Chapter 6 records which order it uses.

**Martin's Axiom.** Defined in the glossary as
`def Halbeisen.MAκ (κ : Cardinal.{0}) : Prop := ∀ (P : Type) [Preorder P], CCC P → ∀ D : Set (Set P),
(∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) → #D ≤ κ → ∃ G, IsGenericFilter D G` (exact form by the glossary
agent; `P : Type`, i.e. universe 0, see U3), `MA := ∀ κ < 𝔠, MAκ κ` (the book's "fewer than `c` dense sets"), and
`MA_P` for a property of posets. A theorem "MA implies X" is `theorem … (hMA : Halbeisen.MA) : X`. MA is never an
`axiom` and never a global hypothesis.

### R10. Partitions of ω (Chapter 12, the dual Ramsey theory)

- A partition of a set is a family of nonempty, pairwise disjoint blocks covering it: Mathlib
  `Setoid.IsPartition (c : Set (Set α))` **[v]** (`Mathlib/Order/Setoid/Partition.lean`). `(ω)^ω` (infinite
  partitions of ω), `((ω))` (partitions of some `n ∈ ω`), `(ω)^n`, `(X)^ω`, the coarsening order `X ⊑ Y` (the book:
  `X` is coarser than `Y`), `⊓`, `⊔`, `S ≼ X`, `Min(X)`, `Dom(S)`, segmented partitions: glossary definitions on
  `Set (Set ℕ)` with these Mathlib bridges.
- **Watch the direction** of `⊑` (coarser-than) against Mathlib's `Setoid` order (`≤` = finer). The glossary states
  a bridge lemma for each.

### R11. Groups, rotations, paradoxical decompositions (Chapter 7)

- `ℝ³` is `EuclideanSpace ℝ (Fin 3)`; `S²` is `Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1`; the closed unit
  ball `B₁` is `Metric.closedBall 0 1`. `SO(3)` is `Matrix.specialOrthogonalGroup (Fin 3) ℝ` **[v]** acting on
  `EuclideanSpace ℝ (Fin 3)` (glossary fixes the action). Congruence/isometries of `ℝ³`:
  `EuclideanSpace ℝ (Fin 3) ≃ᵢ EuclideanSpace ℝ (Fin 3)` (`IsometryEquiv`), as a group.
- "`A ≃_n B`" (equidecomposable with `n` pieces) is a glossary definition faithful to the book (a partition into
  `n` pieces moved by `n` isometries onto a partition of `B`); Mathlib's `Equidecomp` **[v]**
  (`Mathlib/Algebra/Group/Action/Equidecomp.lean`) is a bijection-based notion without a piece count; bridge where
  provable. Free groups: Mathlib `FreeGroup` **[v]**.
- The group `H` generated by the two named rotations is a **named object** (R14): define the two matrices and `H`
  in the glossary, typed.

### R12. Topologies (Chapter 10, 12)

- The Ellentuck topology lives on a **type synonym**, never as an instance on `Set ℕ`: glossary
  `def Halbeisen.EllentuckSpace := {x : Set ℕ // x.Infinite}` with `instance : TopologicalSpace EllentuckSpace :=
  TopologicalSpace.generateFrom {Ellentuck neighbourhoods}` and a typed map `toEllentuck`. The other topology on
  `[ω]^ω` used in Chapter 10 (subspace of Cantor space `ℕ → Fin 2` / `Set ℕ`) is a different synonym. Any
  statement mentioning openness, the Baire property, meagreness, … names the synonym, so the instance is the
  intended one. (Engelking lesson: a type ascription does not change which instance Lean uses.)
- `[s, x]^ω` (for `s ∈ fin(ω)`, `x ∈ [ω]^ω`, `max s < min x`) is a glossary definition; "completely Ramsey",
  "Ramsey null", "Ramsey property", "doughnut property" likewise, on `Set (Set ℕ)`.
- The dual Ellentuck topology on `(ω)^ω` (Chapter 12) likewise on its own type synonym.

### R13. Mathlib theorems that are results of the book

Where Mathlib already has a result of the book (Rasiowa–Sikorski, Hales–Jewett `Combinatorics.Line.exists_mono_in_high_dimension`
**[v]**, van der Waerden's generalisation `Combinatorics.exists_mono_homothetic_copy` **[v]**, Hindman
`Hindman.FP_partition_regular` **[v]**, König's lemma `exists_seq_covby_of_forall_covby_finite` **[v]**,
Schröder–Bernstein `Function.Embedding.schroeder_bernstein` **[v]**, Cantor `Cardinal.cantor` **[v]**,
`κ·κ = κ` `Cardinal.mul_eq_self` **[v]**, König's inequality `Cardinal.sum_lt_prod` **[v]**,
`Cardinal.isRegular_succ` **[v]**, Cantor normal form `Ordinal.CNF` **[v]**, Dirichlet's theorem on primes in
arithmetic progressions `Nat.forall_exists_prime_gt_and_eq_mod` **[v]**), the item is **still stated in the
book's form** (the book's `HJ(n, r)` with its own lines, the book's finite van der Waerden, etc.). Its proof may
use the Mathlib theorem. The docstring says which Mathlib result it corresponds to.

### R14. Named objects are typed

Every object the book names and reuses (ω₁, `c`, each cardinal characteristic, `Fn(I, J)`, the Fréchet filter, the
Ellentuck space, the group `H` and its two generators, each forcing poset of Chapters 22–27, `R₀`, the colouring
used in a counterexample that later items cite, …) gets **one** glossary definition with an explicit type, and
statements refer to that definition, never to "some object with the same description". Items whose claim is about a
specific named object state it about that object, not as `∃ X, …`.

### R15. Book conventions to apply silently

- "Infinite set" for a subset of ω means `Set.Infinite`; "countable" in the book means **finite or countably
  infinite** (Mathlib `Set.Countable` **[v]**); "countably infinite" is `Countable ∧ Infinite`.
- "Uncountable family" means `¬ F.Countable`.
- `xᶜ := ω \ x` is Mathlib's `xᶜ` on `Set ℕ`. `s̄ = ⋃ s = max s` for nonempty `s ∈ fin(ω)` and `n⁺ = n + 1`
  (Chapter 11 notation): glossary.
- "`f` dominates `g`" and "`<*`" follow R4. "`x` splits `y`" follows the book's exact clauses.
- Book "colouring with `r` colours" = function into `Fin r` (R3).
- A proof "by the Infinite Pigeon-Hole Principle" corresponds to Mathlib's `Finite.exists_infinite_fiber` **[v]**.

### R16. Chapter 3's two levels: pure sets (`ZFSet`) and types (`Ordinal`, `Cardinal`, `Type u`)

Chapter 3 builds set theory from the axioms, so some of its statements are about the membership structure of
particular sets, which R1–R15 (where ω is `ℕ` and an ordinal is an element of `Ordinal`) cannot express. Such
statements are stated on Mathlib's model of ZFC, `ZFSet.{u}` **[v]** (`Mathlib/SetTheory/ZFC/`).

- **The test.** Would the claim stay true, with the same meaning, if every set in it were replaced by an isomorphic
  copy (a bijective copy for cardinality claims, an order-isomorphic copy for order types)? **Yes → type level**:
  R1–R15 unchanged (`Cardinal`, `Ordinal`, `α : Type u`, `A : Set α`, Basic's notions). **No → set level**: the
  claim is about *which set* something is (`∅ ∈ α`, `α ∉ α`, `x = ⋃{x}`, `⟨x,y⟩ = {{x},{x,y}}`, `TC(S)`, `V_α`, the
  Scott cardinal `{∅}`), about classes ("Ω is not a set", "the cardinals form a proper class"), or is an axiom,
  schema, induction or recursion principle over all sets. Plain number facts (ℕ, ℚ, ℝ) are type level.
- **Consequences.** Set level: the ZFC axioms (definition items, R18), Russell's paradox, the ordinals as von
  Neumann sets (3.0–3.3, 3.19, 3.20, the order type as a set), ω as a set and its construction, transfinite
  induction and recursion over Ω (3.4, 3.5, 3.7), images under class functions (3.6), TC (3.10), foundation and its
  consequences, `V_α` and `V` (3.11), the Scott cardinal, the proper-class claims. Type level: ordinal arithmetic
  (`+`, `·`, exponentiation and their examples, 3.8, 3.9: Mathlib's `Ordinal` operations, R17), cardinality and
  everything from 3.13 on except the set-level items just listed (R6, Basic). **Ω** in a set-level item is the class
  `{x : ZFSet | x.IsOrdinal}`; elsewhere it stays `Ordinal.{u}` (Basic's convention).
- **The table.** `pipeline/ch03-levels.md` gives the level and Lean shape of every in-scope statement of Chapter 3
  and, for every definition id, its glossary part and whether Basic already covers it. Translators of Chapter 3
  follow it; a disagreement with it is a `reading_choice` flag, never a silent change.
- **Basic re-use.** The type-level notions of pp. 54–58 and 67–83 (functions, relations, finite, countable,
  sequences, `[S]^n`, cardinality, cardinal arithmetic, cofinality) are already in `Glossary/Basic.lean`; the
  Chapter 3 glossary points to them and adds a set-level counterpart only where a set-level item needs one.

### R17. The set-level vocabulary (verified at the pin; the glossary adds the rest with bridges)

Checked by grep in `HB/build/.lake/packages/mathlib/Mathlib/SetTheory/ZFC/` and by elaborating each name in a
scratch file with `scripts/check.sh` (2026-12-05; deprecated names, which warn and fail `check.sh`, are marked).
Use these; never re-define them.

| Book | Lean **[v]** | Notes |
|---|---|---|
| set, `x ∈ y`, `⊆`, `∅`, `{x}`, `{x, y}`, `⋃x`, `⋂x`, `x ∪ y`, `x ∩ y`, `x \ y`, `P(x)`, `{z ∈ x : φ}` | `ZFSet.{u}`, `∈`, `⊆`, `∅`, `{x}`, `{x, y}`, `ZFSet.sUnion` (`⋃₀`), `ZFSet.sInter` (`⋂₀`, junk `∅` for `x = ∅`: `ZFSet.mem_sInter` needs `x.Nonempty`), `∪`, `∩`, `\`, `ZFSet.powerset`, `ZFSet.sep` | extensionality `ZFSet.ext`; `ZFSet.insert_eq : insert x y = {x} ∪ y` |
| `⟨x, y⟩ := {{x},{x,y}}`, `A × B` | `ZFSet.pair` (exactly Kuratowski: `ZFSet.coe_pair`), `ZFSet.pair_inj`, `ZFSet.prod`, `ZFSet.mem_prod` | |
| `f ∈ ^A B` (a function as a set of pairs) | `ZFSet.IsFunc A B f`, `ZFSet.funs A B`, `ZFSet.mem_funs` | |
| image of a set under a class function; a set indexed by a type | `ZFSet.range (f : ι → ZFSet.{u})` with `[Small.{u} ι]`, `ZFSet.iUnion`; `ZFSet.image f` needs `[Definable₁ f]` (for an arbitrary `f`: `Classical.allZFSetDefinable`) — prefer `ZFSet.range (fun x : A => F x)` | the type `↥A` of members of a set is `Small.{u}` (`ZFSet.small_coe`) |
| transitive set | `ZFSet.IsTransitive` | |
| ordinal (transitive, well-ordered by `∈`) | `ZFSet.IsOrdinal` (structure: transitive + `∈`-transitive), `ZFSet.isOrdinal_iff_isWellOrder` | the glossary bridges the book's own wording (ordered by `∈`, `∈`-minimal) |
| Ω is not a set (Burali-Forti) | `ZFSet.isOrdinal_notCMem_univ` | |
| ordinal as set ↔ Mathlib ordinal | `Ordinal.toZFSet : Ordinal.{u} → ZFSet.{u}`, `ZFSet.rank`, `Ordinal.toZFSetIso : Ordinal ≃o {x // x.IsOrdinal}`, `ZFSet.isOrdinal_iff_mem_range_toZFSet`, `ZFSet.IsOrdinal.toZFSet_rank_eq`, `Ordinal.rank_toZFSet`, `Ordinal.toZFSet_mem_toZFSet_iff`, `Ordinal.toZFSet_add_one : toZFSet (o+1) = insert (toZFSet o) (toZFSet o)` | the dictionary between the levels |
| rank, `V_α`, `V` | `ZFSet.rank`, `ZFSet.vonNeumann` (scoped notation `V_`), `ZFSet.mem_vonNeumann`, `vonNeumann_zero`, `vonNeumann_add_one` (`vonNeumann_succ` is deprecated), `vonNeumann_of_isSuccPrelimit`, `isTransitive_vonNeumann`, `vonNeumann_strictMono`, `Ordinal.toZFSet_subset_vonNeumann`, `ZFSet.exists_mem_vonNeumann`, `ZFSet.iUnion_vonNeumann : ⋃ o, (V_ o : ZFClass) = univ` | Mathlib indexes `V_` by `Ordinal` |
| foundation, `∈`-induction | `ZFSet.regularity`, `ZFSet.mem_wf`, `ZFSet.inductionOn`, `ZFSet.mem_irrefl`, `ZFSet.mem_asymm` | |
| ω as a set | `ZFSet.omega` (the set of finite von Neumann ordinals) | **no** lemma `ZFSet.omega = toZFSet ω` at the pin |
| class, proper class | `ZFClass.{u}` (`= Set ZFSet.{u}`), membership `x ∈ C`; "`C` is a set" is `C ᶜ∈ Set.univ` (`ZFClass.CMem`, scoped notation `ᶜ∈`, `ZFClass.cmem_univ : A ᶜ∈ univ ↔ ∃ x : ZFSet, ↑x = A`) | **`Class` is deprecated (since 2026-09-25): never use it** (a deprecation warning fails `check.sh`) |
| cardinality of a set | `ZFSet.card : ZFSet.{u} → Cardinal.{u}`, `ZFSet.cardinalMk_coe_sort : #↥x = lift (card x)`, `Ordinal.card_toZFSet`, `ZFSet.card_powerset` | |
| choice on sets | `ZFSet.choice`, `ZFSet.choice_isFunc`, `ZFSet.choice_cmem` | |
| limit ordinal **including 0** (the book's) / non-zero limit | `Order.IsSuccPrelimit` / `Order.IsSuccLimit` on `Ordinal`; `Ordinal.isSuccPrelimit_zero` | `Ordinal.IsLimit` no longer exists |
| ordinal `+`, `·`, exponentiation | Mathlib's on `Ordinal`; clause lemmas `Ordinal.mul_succ`, `Ordinal.opow_zero`, `Ordinal.opow_add_one` (`opow_succ` is deprecated), `Ordinal.opow_limit`, `Ordinal.isNormal_add_right`, `Ordinal.isNormal_mul_right` with `Order.IsNormal.apply_of_isSuccLimit`; examples `Ordinal.one_add_omega0`, `Ordinal.natCast_mul_omega0`, `Ordinal.opow_omega0` | |
| `κ` is a cardinal (initial ordinal) | `Ordinal.IsInitial` (`o.card.ord = o`) | |

**The glossary defines** (namespace `Halbeisen`, set-level names under `Halbeisen.ZFSet`), each with the bridge
named, proved (H4):
1. the book's ordinal vocabulary: `∈`-minimal element, ordered by `∈`, well-ordered by `∈` (with the review's
   reading of 3.D.class_omega), and `isOrdinal_iff : x.IsOrdinal ↔ x.IsTransitive ∧ WellOrderedByMem x`;
2. `succ x := insert x x` with `succ x = x ∪ {x}` and `(o + 1).toZFSet = succ o.toZFSet`; successor and limit
   ordinals as the book defines them (**∅ is a limit**), with `IsLimitOrdinal x ↔ x.IsOrdinal ∧
   Order.IsSuccPrelimit x.rank`; inductive sets;
3. naturals as sets: `ofNat n := (n : Ordinal).toZFSet`, `mem_omega_iff : x ∈ ZFSet.omega ↔ ∃ n : ℕ, x = ofNat n`,
   `ofNat_mem_ofNat : ofNat m ∈ ofNat n ↔ m < n` (3.D.less_than_omega), and **`omega_eq : ZFSet.omega =
   (ω : Ordinal).toZFSet`** (not in Mathlib) — the book's characterisation of ω (least inductive set containing ∅,
   least non-zero limit) is item 3.S.omega_construction and is *not* proved in the glossary;
4. functions as sets: `IsFunction f` (some `IsFunc A B f`), `dom f`, application `app f x` (the unique `y` with
   `pair x y ∈ f`, junk `∅`), `graph A g := ZFSet.range (fun x : A => pair x (g x))` for `g : ZFSet → ZFSet`,
   `restrict G α := graph α G` (the book's `G|α`), and the bridge `IsFunc A B f ↔ ∃ g : ↥A → ↥B, f = graph …`
   (functions as sets ↔ Lean functions between member types);
5. the recursion operator `transfiniteRec (F : ZFSet → ZFSet) : ZFSet → ZFSet` by `∈`-recursion
   (`ZFSet.mem_wf.fix`) with `transfiniteRec_eq : transfiniteRec F x = F (restrict (transfiniteRec F) x)` (checked:
   `WellFounded.fix_eq` then `rfl`); the named class functions of the book (`F` of 3.D.class_function_cumulative_
   hierarchy, `F_S` of 3.D.transitive_closure) as typed definitions (R14), and `G_S := transfiniteRec F_S`;
6. `TC S`, the book's informal definition (intersection of all transitive supersets), realised as
   `(⋃ n : ℕ, sUnion^[n] S).sep (fun x => ∀ T, S ⊆ T → T.IsTransitive → x ∈ T)` with `mem_TC` (3.10 itself,
   `G_S(ω) = TC S`, is the item);
7. `vLevel α := V_ α.rank` (the book indexes by set-ordinals) with `vLevel o.toZFSet = V_ o` and the book's three
   clauses; the class `V : ZFClass := ⋃ α ∈ Ω, vLevel α` with `V = Set.univ` from `ZFSet.iUnion_vonNeumann`;
8. classes: `IsSet C : Prop := ∃ x : ZFSet, (x : ZFClass) = C` (↔ `C ᶜ∈ univ`), `Omega : ZFClass`, the class of
   cardinals `IsCardinal x := x.IsOrdinal ∧ x.rank.IsInitial`;
9. equinumerous sets `Equinumerous x y := Nonempty (↥x ≃ ↥y)` ↔ `card x = card y`; the Scott cardinal
   `scottCard A` (members of the first `V_β` that contains a set equinumerous with `A`; non-emptiness from
   `exists_mem_vonNeumann`, so no junk);
10. the ZFC axioms as named `Prop`s (R18), each proved true of `ZFSet` from the Mathlib lemma above.

### R18. Axioms, schemas, classes and class functions: the arbitrary-predicate reading

The book's "for every first-order formula φ" is read as "for every Lean predicate": a formula `φ(x, p₁…pₙ)` becomes
`φ : ZFSet.{u} → Prop` (parameters are captured by the closure, so no parameter variables), a binary formula
`ZFSet.{u} → ZFSet.{u} → Prop`. A **class** is a `ZFClass.{u}`; a **class function** is a total
`F : ZFSet.{u} → ZFSet.{u}`; a class function "defined on Ω" (or on a class `D`) is still total, and only its values
on `D` are ever mentioned. This makes the schema statements stronger than the book's (every Lean predicate, not only
definable ones); each in-scope item was checked to stay true (table in `ch03-levels.md`). Rules that keep it sound:

- **Uniqueness is on the domain.** "There is a unique class function `G` on Ω with …" is `∃ G, P G ∧ ∀ G', P G' →
  ∀ α, α.IsOrdinal → G' α = G α`, never `G' = G` (false for total functions). Same for any partial class function.
- **`G|α` is a set**: `restrict G α` (R17), never a Lean restriction, so that `F` can be applied to it.
- **The book's limit ordinals include ∅** (3.D.successor_limit). Transfinite induction 3.4 stated with Mathlib's
  `Order.IsSuccLimit` loses its base case and becomes false (the empty class satisfies both hypotheses): use the
  glossary's `IsLimitOrdinal` / `Order.IsSuccPrelimit`. Where the book says "non-empty limit", say so.
- **No axiom as a hypothesis.** Every ZF(C) axiom is a theorem about `ZFSet`, so "Axiom X implies Y", "with
  Foundation, …" or "Separation is derivable from Replacement" stated as `X → Y` has an idle hypothesis. State the
  mathematical content instead (the conclusion `Y`, or the set identity the derivation rests on, e.g. for
  3.S.separation_from_replacement `⋃₀ F_ψ[x] = {z ∈ x | ψ z}` for the book's `F_ψ`), and leave derivability and
  provability claims to `deferred_parts` (`DEFERRED_META`, already so classified).
- **Axioms are definition items.** Each axiom is `def Halbeisen.ZFAx.<name> : Prop` (Extensionality, EmptySet,
  Pairing, Union, Infinity, Separation, PowerSet, Replacement and its stronger form, Foundation, Choice, Mirimanoff's
  Regularity), universe-polymorphic, with a glossary theorem that it holds in `ZFSet` (for Regularity **no** such
  glossary theorem: it is the content of 3.S.foundation_implies_regularity). Docstrings say "the Axiom of …"
  mid-sentence (H5: no line starts with the word "axiom").
- **Statements of the forms used in Chapter 3** (exact shapes): Separation `∀ (φ : ZFSet.{u} → Prop) (x : ZFSet.{u}),
  ∃ y, ∀ z, z ∈ y ↔ z ∈ x ∧ φ z`; Replacement `∀ (φ : ZFSet.{u} → ZFSet.{u} → Prop) (A : ZFSet.{u}), (∀ x ∈ A, ∃! y,
  φ x y) → ∃ B, ∀ x ∈ A, ∃ y ∈ B, φ x y`, stronger form with `∀ y, y ∈ B ↔ ∃ x ∈ A, φ x y`; 3.6 `∀ (F : ZFSet.{u} →
  ZFSet.{u}) (A : ZFSet.{u}), ∃ B, ∀ y, y ∈ B ↔ ∃ x ∈ A, F x = y`; 3.7 `∀ F : ZFSet.{u} → ZFSet.{u}, ∃ G : ZFSet.{u}
  → ZFSet.{u}, (∀ α, α.IsOrdinal → G α = F (restrict G α)) ∧ ∀ G', (∀ α, α.IsOrdinal → G' α = F (restrict G' α)) →
  ∀ α, α.IsOrdinal → G' α = G α`; 3.5 `∀ φ : ZFSet.{u} → Prop, (∀ α, α.IsOrdinal → (∀ β ∈ α, φ β) → φ α) → ∀ α,
  α.IsOrdinal → φ α`; a proper class: `¬ IsSet C` (or `¬ ∃ x : ZFSet, ∀ y, y ∈ x ↔ y ∈ C`).
- **Sequences and functions in set-level items** are Lean functions: an infinite descending sequence is
  `f : ℕ → ZFSet.{u}` with `∀ n, f (n+1) ∈ f n`; a bijection between sets `α`, `β` is `↥α ≃ ↥β`; a relation on a set
  `A` is a Lean relation on `↥A` (Basic's `IsWellOrderingOn` / Mathlib `IsWellOrder`). Functions-as-sets
  (`IsFunc`, `app`) are used only where the book's function is itself a member of a set (`^A B`, a choice function
  `f ∈ ^F(⋃F)`, `G|α`, the argument of `F`).
- **Lean details** (each found by elaborating the shapes above, 2026-12-05): a case split on an arbitrary predicate
  (`if ψ z then {z} else ∅`) needs `open scoped Classical in` before the declaration (never a `[DecidablePred ψ]`
  hypothesis, which changes the statement); a numeral base needs its type (`(2 : Cardinal.{u}) ^ κ`,
  `(2 : Ordinal.{u}) ^ ω`); "`C` is not a set" for `C = Ω` follows from `ZFSet.isOrdinal_notCMem_univ` via
  `⟨x, hx, trivial⟩`, so `IsSet C := ∃ x : ZFSet, (x : ZFClass) = C` is the right shape.

### R19. Universes for the set level

Set-level items are universe-polymorphic in `ZFSet.{u}` (declare `universe u`), with classes `ZFClass.{u}`,
predicates `ZFSet.{u} → Prop` and class functions `ZFSet.{u} → ZFSet.{u}` **in the same universe** (a class function
into another universe would break Replacement). The bridges fix the matching universes: `Ordinal.toZFSet :
Ordinal.{u} → ZFSet.{u}`, `ZFSet.rank : ZFSet.{u} → Ordinal.{u}`, `ZFSet.card : ZFSet.{u} → Cardinal.{u}`. The member
type `↥x` lives in `Type (u+1)` (it is `Small.{u}`), so `#↥x : Cardinal.{u+1}`: compare cardinalities of sets with
`ZFSet.card` or `Cardinal.lift` (U5), never with a bare `#↥x` against a `Cardinal.{u}`. A family of sets indexed by a
Lean type needs `[Small.{u} ι]` (`ℕ` and `↥x` are). Never pin `u = 0`.

---

## 2. Universes (U)

- **U1.** Objects built on ω live in `Type` (universe 0): `ℕ`, `Set ℕ`, `ℕ → ℕ`, `Filter ℕ`, `Ultrafilter ℕ`,
  the cardinal characteristics (`Cardinal.{0}`), `𝔠` and `ℵ₁` compared with them (`Cardinal.{0}`).
- **U2.** General statements about arbitrary sets, cardinals or ordinals ("for any set `A`", "for all cardinals
  `κ, μ`", Δ-system lemma, Ramsey's original theorem for an arbitrary infinite set) are universe-polymorphic:
  `{α : Type u}`, `Cardinal.{u}`, `Ordinal.{u}`. Never pin `Type` in a general theorem.
- **U3.** Martin's Axiom and its variants quantify over posets `P : Type` (universe 0). Every poset the book feeds
  to MA is built from ℕ, reals, finite sets and ordinals below `𝔠⁺`, so this is enough for the book; the
  docstring of the MA definition says so. A theorem with hypothesis `MA` takes `Halbeisen.MA` (universe 0).
- **U4.** Existence statements produce objects in the universe of the data (Engelking D6): "there is a set …"
  about subsets of ω produces a `Set ℕ`; about a type `α : Type u` produces something in `Type u`.
- **U5.** When a statement compares cardinals from different universes, use `Cardinal.lift` explicitly; never
  rely on unification to pick a universe.

---

## 3. Classification of segmented items (C)

Every segmented item gets exactly one class and, unless `IN_SCOPE`, a one-line reason. Classification is done by
the segmenter (Haiku), checked by the segment checker (Haiku) and reviewed per chapter by Opus (the gate: a wrong
class propagates). Definitions are classified too: an in-scope definition goes to the glossary; a deferred one does
not.

**C0. The test.** Read the item as a statement of ordinary mathematics inside ZFC, with choice available, as Lean
does (classical logic, `Classical.choice`). Then:

- **`IN_SCOPE`** — it can be stated in Lean + Mathlib without a model of set theory, a formal proof system, or a
  forcing language, **and** read in ZFC it is a true statement with mathematical content (it is not vacuous and
  not merely "AC holds"). Includes: everything in Chapters 4, 7, 9–12, 14 that is about sets of naturals, reals,
  colourings, families, filters, posets, trees; MA-hypothesis theorems (R9); cardinal arithmetic of Chapter 3;
  examples and counterexamples with a definite claim; claims the book "leaves to the reader".
- **`DEFERRED_CHOICE`** — its point is what holds *without* AC, and in Lean it would be trivial, vacuous or
  meaningless. Concretely, any of:
  (a) it is an implication or equivalence between choice principles or their weak forms (AC, PIT, UT, `C(ℵ₀, n)`,
      KL, RPP, CaCP, `Pₙ`, …), all of which are provable in Lean, so the claim holds trivially;
  (b) its hypothesis is refutable in ZFC (e.g. "if ℝ is a countable union of countable sets, then …"), so it is
      vacuous;
  (c) it is about objects that exist only without AC (Dedekind-finite infinite sets, amorphous sets, sets that
      cannot be well-ordered, a model's cardinal `m` of the atoms);
  (d) it is a ZF cardinal relation whose ZFC reading is an immediate consequence of "every infinite cardinal is an
      aleph" (e.g. `fin(m) < 2^m` for infinite `m`: in ZFC `fin(m) = m < 2^m`) — the reason says "trivial under AC".
  A ZF-chapter statement whose ZFC reading still has real content is **not** deferred (see C2).
- **`DEFERRED_META`** — it is about models, provability, forcing extensions or consistency: statements of the form
  "ZF ⊢ …", "`M ⊨ φ`", "in the model `V^F`", "is consistent with ZFC", "is independent", "is not provable in PA",
  permutation models and atoms, anything mentioning names, `⊩`, generic extensions `V[G]`, "forcing with `P`
  adds …", "`P` preserves …", properness, Axiom A, "Sacks property of a forcing" when defined through the
  extension, reflection, absoluteness, inner models, `L`.
- **`NO_FORMAL_CONTENT`** — motivation, history, heuristics, notes, an open problem ("it is not known whether …"),
  a pointer to the literature, an exercise without a definite claim, a figure.
- **`DEFERRED_ERRATUM`** — assigned only by an Opus gate (classification review, statement review, triage), never
  by a segmenter: the claim is believed false or garbled as written and more than one intended reading is
  plausible, or the only repair would restate another item (E1). `class_reason` is "suspected erratum, intended
  meaning unclear"; the item carries an `erratum` record (§9) and is listed for the owner.

**C1. Mixed items.** If an item makes several claims of different classes, the class is that of its in-scope part
(`IN_SCOPE`) and `deferred_parts` lists the other claims with their classes and reasons. The translator states
only the in-scope claims and the report lists the deferred parts.

**C2. Borderline policy (worked examples from the book).**

| Item | Class | Why |
|---|---|---|
| Thm 4.0 (Ramsey), Prop 4.1, Cor 4.2–4.5, Thm 4.6, Prop 4.7 | `IN_SCOPE` | plain combinatorics |
| Cor 4.5 (large homogeneous sets) | `IN_SCOPE` | the statement is plain; its unprovability in PA (Notes) is `DEFERRED_META` and is not an item |
| Ch. 4 unnumbered: "with AC there is a 2-colouring of `[ω]^ω` with no infinite homogeneous set" | `IN_SCOPE` | true in ZFC, real content |
| Ch. 4 unnumbered: Ramsey's original theorem (arbitrary infinite set `A`) | `IN_SCOPE` | true in ZFC (the book proves it from AC + Thm 4.0) |
| Ch. 4 unnumbered: Ramsey's original theorem is not provable without some choice | `DEFERRED_META` | about provability in ZF |
| Ch. 4 example: a specific colouring and a specific homogeneous set (mod-3 calculation) | `IN_SCOPE` | definite arithmetic claim |
| Ch. 4 example: "we do not know which of `H₀`, `H₁` is infinite" (Wieferich primes) | `NO_FORMAL_CONTENT` | open problem |
| Thm 3.14 (Cantor–Bernstein), Thm 3.18 (Cantor), Thm 3.25 (`ω_α · ω_β = max`), Thm 3.30 (König–Jourdain–Zermelo) | `IN_SCOPE` | substantive cardinal arithmetic with AC available |
| Thm 3.12 (every set of a model `M` of ZF lies in some `V_α^M`), Gödel's `L`, consistency of ZF | `DEFERRED_META` | about models |
| Thm 5.19 (`2^m ≤ m² → m ≤ 4`) | `IN_SCOPE` | in ZFC still needs the finite cases and `m² = m < 2^m` for infinite `m` |
| Lemma 5.24 (a divisibility lemma) | `IN_SCOPE` | number theory |
| Thm 5.20 (`fin(m) < 2^m` for infinite `m`) | `DEFERRED_CHOICE` | (d): trivial under AC |
| Prop 5.11 (if ℝ is a countable union of countable sets …) | `DEFERRED_CHOICE` | (b): hypothesis refutable in ZFC |
| Thm 6.0 (equivalent forms of AC), Prop 6.5 (AC ⇒ PIT), Thm 6.13 (`C(ℵ₀,∞) ⇒ RPP ⇒ KL ⇒ C(ℵ₀,n)`) | `DEFERRED_CHOICE` | (a) |
| Ch. 7 Hausdorff's paradox, Robinson's 5-piece decomposition, "not with 4 pieces" | `IN_SCOPE` | geometry with AC |
| Ch. 7 "neither decomposition is provable without AC" | `DEFERRED_META` | |
| Ch. 8 permutation models, Props 8.4–8.32, Lemma 8.19 (a colouring of `[A]²` in a model) | `DEFERRED_META` | about models with atoms |
| Thm 9.0–9.18 (relations between cardinal characteristics) | `IN_SCOPE` | ZFC theorems about `Cardinal.{0}` |
| "it is consistent that `b < d`" (Ch. 9 remarks, Part III/IV) | `DEFERRED_META` | consistency |
| Prop 11.8 (if `p = c` there is a Ramsey ultrafilter) | `IN_SCOPE` | hypothesis is a plain cardinal equation |
| Prop 14.0, Lemma 14.2 (Δ-system), Cor 14.3, Fact 14.1, Fact 14.4, Thm 14.5 (`MA(σ-centred) ⇒ p = c`) | `IN_SCOPE` | posets; MA as hypothesis |
| "MA is consistent with ZFC + ¬CH" | `DEFERRED_META` | |
| Ch. 15–27: definition of a forcing poset (Cohen, Sacks, Mathias, Laver, Miller, Silver) | `IN_SCOPE` (definition) | it is a poset |
| Ch. 15–27: lemma purely about the poset or its trees (fusion lemmas, "the poset is σ-closed/ccc/not ccc", a dense-embedding computation, a combinatorial property of perfect trees) | `IN_SCOPE` | no model needed |
| Ch. 15–27: "forcing with `P` adds a dominating real", "`P` is proper", "`V[G] ⊨ …`", anything with names or `⊩` | `DEFERRED_META` | |
| Ch. 20: a Suslin line exists iff a Suslin tree exists | `IN_SCOPE` | a ZFC equivalence of two `Prop`s |
| Ch. 20: Suslin's hypothesis is independent | `DEFERRED_META` | |

**C3. What the reviewer (Opus) checks.** For each item: the class; that a `DEFERRED_*` reason really names a model,
provability, or choice-triviality ground (not "hard to formalise" — difficulty is never a reason); that
`IN_SCOPE` items are statable without a model; that `deferred_parts` of mixed items are complete; and that no
in-scope claim is hiding in a `NO_FORMAL_CONTENT` paragraph. It returns overrides with a reason each.

**C4. Related Results** use the same classes with prefix `RR_`: `RR_IN_SCOPE` (translated as a `Prop` definition,
no proof), `RR_DEFERRED_CHOICE`, `RR_DEFERRED_META`, `RR_NO_FORMAL_CONTENT` (including open problems and pure
literature pointers), `RR_DEFERRED_ERRATUM`. An RR whose statement needs notions not in any glossary is still `RR_IN_SCOPE`; its file may
carry `-- LOCAL DEF` definitions (F6).

---

## 4. Item ids and file layout (F)

**F1. Item ids** (in `items/chNN.json`):

| What | Id | Lean file (under `lean/Textbooks/`) |
|---|---|---|
| numbered result (shared counter per chapter, from 0) | `4.0`, `4.7`, `14.5` | `Halbeisen/Ch04/I4_0.lean` |
| unnumbered statement in the main text (claim made in prose, example's claim, unnamed proposition, a theorem stated without number) | `4.S.<slug>` | `Halbeisen/Ch04/S_<slug>.lean` |
| unnumbered definition / notation | `4.D.<slug>` | none of its own: it goes into the chapter glossary |
| Related Result (global numbering 0–206) | `RR.<n>` (e.g. `RR.7`) | `Halbeisen/Ch04/RR007.lean` (chapter where it appears; 3 digits) |

`<slug>`: lower-case ASCII letters, digits and underscores only, starting with a letter, unique within the chapter,
descriptive (`ramsey_original`, `large_colouring_counterexample`). Lower case only, so macOS case-insensitivity
cannot cause clashes. "Claim n" inside a proof is part of that proof, never an item. Exercises at chapter ends are
not items (the book has none numbered; "left to the reader" claims in the text are items or parts of items).

**F2. Glossary:** `Halbeisen/Glossary/Basic.lean` (standing notation of Chapter 3 and §1 of this file, written in the
pilot), `Halbeisen/Glossary/ChNN.lean` per chapter (split into `Halbeisen/Glossary/ChNN/<Topic>.lean` imported by
`ChNN.lean` if it exceeds ~600 lines), umbrella `Halbeisen/Glossary.lean`. The plain-English doc for chapter `NN`
is `HB/glossary/chNN.md` (untracked; it paraphrases the book's definitions).

**Split glossaries (2026-12-05).** A chapter with more than 35 in-scope definition/notation ids (`GLOSSARY_SPLIT_ABOVE`
in `scripts/hb_common.py`) is written in **parts**, because one writer and one reviewer handled 11–45 entries well
and Chapter 3 has 104. `hb_worklist.py glossary --chapter N` then adds `"parts": [{k, title, first, last, def_ids,
pages, done}]`: consecutive in page order, never straddling a layer or topic boundary listed in
`GLOSSARY_LAYERS` (Chapter 3: pp. 44–53 set level, 54–66 functions/recursion/V, 67– cardinals), a layer with more
than 40 ids (`GLOSSARY_PART_MAX`, `--part-max`) cut into equal parts at page boundaries. `scripts/hb_glossary.py
plan --chapter N` shows them. Part `K`:
- Lean `Halbeisen/Glossary/ChNN/PartK.lean`, module `Halbeisen.Glossary.ChNN.PartK`, importing the chapter's
  dependencies (`GLOSSARY_DEPS`) **and every earlier part**; title `# Halbeisen glossary, Chapter N, part K: <topic>`;
  never split further; nothing an earlier part defines is defined again (a notion an earlier part needs from a
  later id is defined in the earlier part and the later part's doc points to it);
- doc `HB/glossary/chNN.partK.md` (the standard headings: Conventions, Named objects, Summary, Entries), dropped
  conditions `HB/glossary/chNN.partK.dropped.json`, status `status/glossary/chNN.partK.json` and `.review.json`.
The chapter module `Halbeisen.Glossary.ChNN` is still the one every consumer imports: `Halbeisen/Glossary/ChNN.lean`
becomes an **umbrella generated by `hb_wire.py`** that imports the parts in order (H1 exceptions); no agent writes
it. After the last part, `scripts/hb_glossary.py combine --chapter N` writes the combined `HB/glossary/chNN.md`
(the parts' Conventions, Named objects and Summary merged, then every part's entries), `chNN.dropped.json` (the
union, each notion tagged with its part) and a roll-up `status/glossary/chNN.json`, so the statements stage, later
chapters and `hb_log.py` (which reads the parts' review files) need no change. A chapter at or below the threshold
is a single file exactly as before.

**F3. Umbrellas:** `Halbeisen/ChNN.lean` imports every item file of the chapter; `Halbeisen.lean` imports
`Halbeisen.Glossary` and every chapter umbrella. They are generated by `scripts/hb_wire.py`, never by agents.

**F4. Imports.** Item files import `Halbeisen.Glossary.ChNN` (the chapter glossary, which imports `Basic` and the
glossaries it needs) and, in the proof stage, the modules of earlier items they use (module name =
`Halbeisen.ChNN.I4_0` etc.). **Only items earlier in the book** (by chapter, then by position in
`items/chNN.json`). Glossary files import only `Mathlib` and earlier glossary files (a glossary part: also the
earlier parts of its chapter). Nothing imports
`TopologyByExample` or anything outside `Halbeisen`.

**F5. Plain Lean files.** No `module` keyword, no `public import`, no `@[expose]`: ordinary `import` lines.

**F6. One item per file**, one writer per file at any time. Definitions live only in the glossary, except
constructions local to one item's proof or statement, which go in the item file marked `-- LOCAL DEF` on the line
before, `private` when only the proof uses them.

---

## 5. Unproved propositions: three kinds (P)

Nothing is ever an `axiom`. An unproved statement is a `def … : Prop` with no proof obligation, in one of three
namespaces, and anything that uses it takes it as an explicit hypothesis.

| Kind | Namespace | When | Docstring starts |
|---|---|---|---|
| **Cited** | `Halbeisen.Cited.<name>` | the book states it without proof here, citing the literature or saying the proof is beyond its scope (`proof_status = cited_without_proof`); decided at segmentation, reviewed by Opus | "Halbeisen 4.7 (cited, not proved in the book)." |
| **Related Result** | `Halbeisen.RelatedResult.<name>` | every `RR_IN_SCOPE` Related Result | "Halbeisen, Related Result 7." |
| **Unproved** | `Halbeisen.Unproved.<name>` | an `IN_SCOPE` theorem the pipeline failed to prove after the Haiku rounds and the capped Opus finisher | "Halbeisen 4.6 (not yet proved by this formalization)." followed by the final label (L) |

- `<name>` is the descriptive name the theorem would have had (`Halbeisen.Unproved.ramsey_rado`).
- Each such `def` lives in the item's own file (`I4_6.lean`, `RR007.lean`).
- A theorem that needs one takes it as a hypothesis: `theorem foo (h : Halbeisen.Cited.erdos_rado) : …`. The
  docstring of `foo` says "assuming Halbeisen 4.x (cited)". Its proof uses `h`, not the `Cited`/`Unproved` name.
- "The book cites a later chapter" (forward reference to an in-scope result) is **not** Cited: the item waits for
  that result (label `NEEDS_LATER_RESULT`) and is retried after that chapter.
- Converting a theorem to an `Unproved` `def` changes the statements of its dependents (they gain a hypothesis).
  This is a logged statement change (D-log), done by the finisher's rewire stage, reviewed by Opus.
- `scripts/hb_report.py` lists all three kinds, per chapter, in `HB/reports/unproved.md`; the Lean tree keeps
  them visually separate by namespace.

---

## 6. Lean file conventions (H)

**H1. Header and module docstring — exact template** (Mathlib style: copyright, imports, docstring):

```lean
/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.0: Ramsey's theorem

<two to five sentences in our own words: what the item says, how the Lean renders the book's notions, any
convention or degenerate-case hypothesis (D7-style) and any Mathlib counterpart.>

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 4.0. <one-sentence paraphrase>. -/
theorem exists_infinite_homogeneous … := by
  …

end Halbeisen
```

Titles: `# Halbeisen 4.0: <name or short description>`, `# Halbeisen 4 (unnumbered): <description>`,
`# Halbeisen, Related Result 7: <description>`, `# Halbeisen glossary, Chapter 4: <topic>`. The `Authors:` line
names the human only. The disclosure paragraph is the module docstring's last paragraph, verbatim as above.

Exceptions (2026-12-05). The library root `lean/Textbooks/Halbeisen.lean` carries **no header and no docstring**, only
its `import` lines, like `Mathlib.lean` (`AGENTS.md`, "AI authorship": library-root import files have none). The
generated umbrella modules (`Halbeisen/Glossary.lean`, `Halbeisen/ChNN.lean`, and for a split glossary
`Halbeisen/Glossary/ChNN.lean`, all written by `scripts/hb_wire.py`) carry
the copyright header, but their docstring's last paragraph is the **generator disclosure** ("This file is generated by
`work/halbeisen/scripts/hb_wire.py`, a generator written by Claude … under the direction of David R. MacIver …")
instead of the hand-written one, wrapped at 100 columns; never edit them by hand.

**H2. Names.** Mathlib-style descriptive names (`exists_infinite_homogeneous`, `bounding_le_dominating`,
`aleph_one_le_pseudoIntersectionNumber`), in namespace `Halbeisen`, not the book number. They must be unique in
the whole book: `scripts/hb_dedupe.py` checks after every statement stage. Helper lemmas in proofs are `private`.

**H3. Docstrings.** Every declaration has one. It starts with the book reference:
`Halbeisen 4.0.` / `Halbeisen 4 (unnumbered: ramsey_original).` / `Halbeisen, Related Result 7.` /
`Halbeisen 4.D.homogeneous.` (glossary), then a paraphrase in our own words. Never paste the book's sentences.
Glossary docstrings also say whether the notion is `mathlib`, `variant` (with the bridge lemma's name) or `new`.

**H7. Copyright overlap check.** `python3 scripts/hb_overlap.py [FILE…]` compares every comment and docstring with
the transcriptions of the item's pages (a glossary file: its chapter's pages) and fails on a run of 9 or more
consecutive matching words (case, punctuation and LaTeX normalised; runs that are pure formula are ignored). It
prints file, line and run length, never the text. Translators, fixers, reviewers and glossary agents run it on
their own file; the coordinator runs it on the tree at the freeze and at the close of a chapter.

**H4. Glossary entries** come with a **Mathlib bridge lemma** wherever Mathlib has the notion (an `iff` or `=`
lemma, named `<notion>_iff_…`), proved, next to the definition. Every named object (R14) is a typed definition.

**H5. Banned in committed Lean:** `sorry` (except in the statement stage, where proofs are `by sorry` until the
proof stage), `axiom`, `native_decide`, `set_option maxHeartbeats`, `unsafe`, `implemented_by`, `@[extern]`,
metaprogramming that adds declarations, `debug.skipKernelTC`. `scripts/audit.py` enforces this. The audit scans comments and docstrings too: never
write `native_decide`, `maxHeartbeats`, `unsafe`, `implemented_by`, `extern`, `#eval` or `sorryAx` anywhere, even
in prose, and never start a line (also inside a docstring) with the word `axiom` — write "the Axiom of Choice"
mid-sentence or "choice principle" instead.

**H6. Compile check.** Agents compile one file with `scripts/check.sh <file>` (add `--allow-sorry` in the statement
stage) from `HB/`. The file is done when the check prints `CHECK OK` (no errors, no warnings). `CHECK IMPORT-FAIL`
(exit 3) means an imported file is broken, usually because another agent is editing it: wait and retry, never edit
that file. After the freeze, provers also run `python3 scripts/hb_freeze.py diff <file>` (statements unchanged;
no git needed). Never run `lake build`, `lake update` or any git command; never write under `lean/` outside
`lean/Textbooks/Halbeisen/`.

---

## 7. Statement fidelity (S)

- **S1. Book form.** State what the book states, with the book's quantifiers, hypotheses and conclusion, using the
  glossary. Do not generalise, specialise, weaken or strengthen. A more general Mathlib formulation may be
  *proved* and used, not substituted.
- **S2. Conventions are not mismatches.** R1–R15 and the chapter glossary's convention block are intended;
  comparators must not flag them.
- **S3. Degenerate cases (Engelking D7).** When a literal reading is false only in a case the book plainly ignores
  (an empty family, `r = 0`, `n = 0` with `[H]^0 = {∅}`, an empty index set), add the obvious hypothesis and say so in
  the docstring; the reviewer logs it. Conversely, never add a hypothesis the book does not need.
- **S4. Junk values.** Mathlib totalises (`sInf ∅ = 0` for cardinals, `n - m` truncated, division by zero, `min`
  of an empty set). A statement whose meaning depends on a junk value must state the side condition that makes it
  meaningful (e.g. the witnessing set is nonempty).
- **S5. Restricted fixer.** The statement fixer may change only what a comparator problem names. It may add a
  hypothesis only when the problem says the *book* has it and the Lean lacks it; it may never add a hypothesis "to be
  safe" or because a proof looks hard, never change a glossary file, never rename a declaration, and must record
  the old and new statement. Every fixer change is reviewed by Opus against the page image.
- **S6. Reviews look at the image.** Reviewers (Opus) and comparators check a statement against the page image
  (`HB/pages/pNNN.png`), not only the transcription: the transcription can still be wrong.
- **S7. Conditions a glossary notion drops, and explicit witnesses** (from the pilot audit).
  - When a glossary definition deliberately omits or weakens a condition the book's definition carries (pilot:
    "homogeneous" has no infiniteness condition, because the book also calls finite sets homogeneous), the
    glossary stage records it in `HB/glossary/chNN.dropped.json`
    (`{"chapter", "notions": [{"notion", "lean", "dropped", "restore"}]}`; `[]` if none; Basic:
    `basic.dropped.json`). The statements work-list embeds the lists of every glossary the chapter builds on in
    the prompts. Translators restore the condition wherever the book relies on it (a separate hypothesis or
    conclusion, e.g. `H.Infinite`), including claims that a specific named set has the property; comparators
    check every use of a listed notion explicitly and record each check.
  - A specific object the book exhibits (a particular colouring, set, sequence, graph — also after "for example"
    or "e.g.") is a claim about that object. The translator states it about the named object (a `-- LOCAL DEF`
    plus a theorem) and may in addition derive the existential; a bare `∃ X, …` where the book gives a witness is
    not faithful, and the comparator rejects it. (This extends R14 to objects named only once.)
- **S8. Which items the Opus statement gate sees.** The translator's flags carry a kind. The gate reviews an item
  when: the file does not compile; the fixer ran (any outcome); the comparator judged it unfaithful or was not
  confident; or the translator flagged `hypothesis_added` (S3 included), `hypothesis_removed`, `reading_choice`
  (the book's words admit readings that give different statements) or `suspected_erratum`. Routine flags
  (`local_def`, `convention`, `deferred_part`, `note`) and glossary-gap notes never trigger a review by
  themselves. In addition a deterministic sample of the remaining items is reviewed: those whose id hashes to 0
  modulo 4 (Related Results: modulo 2, because they have no proof stage that would expose a false statement); the
  hash is in `statements.js` and `scripts/hb_common.py`. The comparator also runs a degenerate-witness probe
  (empty set, singleton, constant or non-injective sequence, 0/1, a zero coordinate, `r = 0`, `n = 0`): a
  statement that a trivial object makes true for an unintended reason, or false, is a problem. (Pilot: the probe
  would have caught the two statements the comparator passed and Opus corrected.)

---

## 8. Errata and proof-stage labels (E, L)

**E1. Errata (Engelking D3, tightened after the pilot).** A reviewer who believes a sentence of the book is false or
garbled as written must first **write down at least two candidate intended readings** (consider the literature the
book cites and the standard variants of the notions involved, e.g. hereditary or "completely" versions), each with
a plausibility judgement.
- If exactly one reading is plausible **and** the repaired statement does not coincide with another item's statement
  (`scripts/hb_dedupe.py` reports duplicate statements), formalise that reading, say so in the docstring ("The
  book's statement omits …; we assume …"), and log an erratum: item, what the book says (paraphrased), the problem
  with a counterexample, the readings considered, what is formalised, who found it and how it was checked (Opus
  checks every counterexample on paper against the definitions actually used, and the wording against the page
  image).
- Otherwise **no repair is formalised**: the item gets no Lean file (the statement reviewer deletes the file it
  owns), is reclassified `DEFERRED_ERRATUM` / `RR_DEFERRED_ERRATUM` with reason "suspected erratum, intended
  meaning unclear" and an `erratum` record (`book_says`, `problem`, `readings` (≥ 2), `why_unclear`), and is listed
  with all readings in `HB/reports/errata-for-owner.md` (`scripts/hb_report.py errata`). Who does it: the
  classification review (an override of `class`, `class_reason`, `erratum` in `items/chNN.review.json`); the
  statement review (verdict `suspected_erratum` with the `erratum` object in its status file; the coordinator
  reruns `hb_items.py merge`, which applies it); and, in the later finisher pass, the Opus triage of a
  `STATEMENT_SUSPECT` label that turns out to be a book erratum does the same (verdict `suspected_erratum` and
  the `erratum` object in `status/proofs/<id>/triage.json`, which `hb_items.py merge` also applies; after the
  freeze this removal is a logged statement change). The owner settles the reading; the item is then rerun.
- Errata live in `DECISIONS-LOG.md` (generated) under "Errata".
- Pilot case: the Notes' remark on Ramsey sets and doughnuts was "repaired" by swapping the directions, which
  restated another item; a hereditary ("completely Ramsey" / Silver-measurable) reading was also plausible. Under
  this rule it is `DEFERRED_ERRATUM`.

**E2. Statement corrections** after the freeze (a mistranslation found in the proof stage) are logged likewise,
with the old and new statement; `scripts/audit.py <sha>` must report exactly the logged changes.

**L. Proof-stage labels.** A third-round prover (and the Opus finisher) that cannot prove a theorem leaves it
`sorry` and starts one line per theorem in its notes with exactly one of:
- `STATEMENT_SUSPECT <name>`: the Lean statement is false or does not say what the book says; **must** give a
  counterexample or a precise reason, checked against the glossary definitions the statement actually uses;
- `PROOF_GAP <name>`: the book's argument has a gap or error; say where;
- `NEEDS_LATER_RESULT <name>`: the proof needs a later result of the book (say which);
- `NEEDS_MATHLIB_INFRA <name>`: substantial missing library support (say what);
- `STUCK <name>`: none of the above; say what was tried.
Opus triages `STATEMENT_SUSPECT` and `PROOF_GAP` before any finisher attempt.

---

## 9. Item JSON schema (`items/chNN.json`)

A JSON array, book order. Each item:

```json
{
  "id": "4.0",                       // F1
  "kind": "theorem|lemma|proposition|corollary|fact|definition|notation|statement|example|remark|related_result",
  "title": "Ramsey's Theorem",       // named result or ""
  "pages": [98],                     // PDF page indices spanned by statement and proof
  "statement": "...",                // verbatim from the transcription (local only)
  "proof": "...",                    // verbatim proof, or ""
  "proof_status": "given|none_needed|left_to_reader|omitted_as_obvious|cited_without_proof|proved_later",
  "cited_source": "",                // for cited_without_proof / proved_later
  "defines": ["homogeneous"],        // terms introduced
  "refs": ["Theorem 4.0", "Proposition 8.9", "Related Result 0", "Chapter 18"],
  "class": "IN_SCOPE|DEFERRED_CHOICE|DEFERRED_META|NO_FORMAL_CONTENT|DEFERRED_ERRATUM|RR_IN_SCOPE|RR_DEFERRED_CHOICE|RR_DEFERRED_META|RR_NO_FORMAL_CONTENT|RR_DEFERRED_ERRATUM",
  "class_reason": "",                // one line; required unless IN_SCOPE / RR_IN_SCOPE
  "deferred_parts": [{"claim": "...", "class": "DEFERRED_META", "reason": "..."}],
  "erratum": {"book_says": "...", "problem": "...", "readings": ["...", "..."], "why_unclear": "..."},  // only *DEFERRED_ERRATUM
  "rr_number": null,                 // integer for Related Results
  "chunk": 1,                        // segment chunk that produced it
  "review": {"by": "opus", "changed_class_from": null, "note": ""}   // filled by the classification review
}
```

Ids are unique in the chapter; `rr_number`s are unique book-wide and contiguous.

---

## 10. Who may write what

- Transcribers/proofreaders: their page's `transcription/pNNN.md` only.
- Segmenters/checkers: their chunk files `items/chNN/chunkK.json`, `items/chNN/chunkK.missing.json`.
- Classification reviewer: `items/chNN.review.json`.
- Glossary agent: `lean/Textbooks/Halbeisen/Glossary/ChNN.lean` (and `ChNN/*.lean`), `HB/glossary/chNN.md`,
  `HB/glossary/chNN.dropped.json` (S7). For a split glossary (F2), the agent of part `K`: only
  `Glossary/ChNN/PartK.lean`, `HB/glossary/chNN.partK.md`, `HB/glossary/chNN.partK.dropped.json` and its status files
  (never `Glossary/ChNN.lean`, `chNN.md` or `chNN.dropped.json`, which scripts generate).
  Glossary reviewer (Opus): the same files, after the glossary agent finished.
- Statement translator/fixer/reviewer of item `X`: `X`'s Lean file and `status/statements/<X>.*.json`, one at a time.
  The reviewer may delete `X`'s Lean file (E1, suspected erratum with unclear meaning).
- Provers/finisher of item `X`: `X`'s Lean file and `status/proofs/<X>.*.json`.
- Every agent that works on item `X` writes its returned object to `status/<stage>/<X>/<step>.json` (stages
  `statements`, `proofs`; steps `translate`, `backtranslate`, `compare`, `fix`, `review`, `r1`–`r3`, `triage`,
  `retry`, `finish1`…, `rewire`, `rewire-review`); glossary agents to `status/glossary/chNN[.review].json`
  (split glossary: `status/glossary/chNN.partK[.review].json`). These
  files make every stage resumable without the workflow journal and feed `hb_worklist.py`, `hb_report.py` and
  `hb_log.py`.
- Scripts (`scripts/hb_*.py`, run by the coordinator): `items/chNN.json`, umbrellas, `status/` roll-ups, `reports/`,
  `DECISIONS-LOG.md`, and for a split glossary the combined `glossary/chNN.md`, `chNN.dropped.json`,
  `status/glossary/chNN.json` (`hb_glossary.py combine`).
- Nobody but the coordinator runs git. Nobody writes outside `lean/Textbooks/Halbeisen/` and `work/halbeisen/`.

---

## 11. Changes to this file and the generated log

- Item-level decisions (errata, post-freeze statement changes, degenerate-case hypotheses, glossary conventions
  adopted by a reviewer) are returned by reviewers as `decision_log` entries in their status JSON;
  `scripts/hb_log.py` collects them into `HB/pipeline/DECISIONS-LOG.md` (generated, sorted by chapter and item).
- Changes to this file: dated lines below.

- 2026-12-05: first version (pipeline design parcel).
- 2026-12-05 (post-pilot tune-up; evidence in `HB/notes/pipeline-design-notebook.md`, session 2, and the audit
  `HB/reports/pilot-ch04-statement-audit.md`):
  - S7 (new): glossary notions that drop a book condition are listed per chapter in `glossary/chNN.dropped.json`
    (written by the glossary agent, checked by the glossary review; Chapter 4 back-filled by hand: homogeneous
    drops "infinite"); translators restore the condition, comparators check every use. Why: the mod-3 example lost
    the infiniteness of its homogeneous set and the comparator passed it.
  - S7 (new): an explicit witness the book exhibits is stated about that object, the existential at most derived.
    Why: the parity counterexample was reduced to a bare existential and passed.
  - E1 rewritten: at least two candidate readings; no repair unless exactly one is plausible and it restates no
    other item; otherwise class `DEFERRED_ERRATUM` (new in C0, C4, §9), no Lean file, listed in
    `reports/errata-for-owner.md`. Segment review and statement review implement it; triage will (later pass).
    Why: the pilot's Notes erratum was repaired by a guess that duplicated another item.
  - H7 (new): copyright overlap check `scripts/hb_overlap.py` (runs of ≥ 9 words); agents run it on their file,
    the coordinator at freeze and close. Why: four near-verbatim docstrings got through the pilot.
  - H2: `scripts/hb_dedupe.py` also reports duplicate statements (normalised signatures), never fixing them.
  - S8 (new): the Opus statement gate fires on statement-changing events only (list in S8) plus a deterministic
    sample (1 in 4 items, 1 in 2 Related Results); translator flags carry a kind; the comparator adds a
    degenerate-witness probe and a confidence bit. Why: any flag triggered review (24/26 items, 11/11 RRs) while
    the two real misses were exactly the kind a probe finds.
  - Glossary gaps are returned by the statements workflow aggregated by notion (`glossary_gaps_recurring`: asked
    for by two or more items); RUNBOOK step 4 says what to do.
  - §0 / TRANSCRIPTION.md: transcription modes light / full / forcing (per chapter, `hb_common.py`); one image
    (300 dpi) per pass; printed page passed in args; the decoration check is folded into the proofread except in
    forcing mode (chapters 20 on); `uncertain` lists only unreadable symbols. Why: 32 pilot pages cost 96 agents
    and 7.3M tokens, the separate decoration pass corrected nothing, and 69 of 69 "uncertain" notes were routine.
  - Proof stage (one prompt line in `proofs.js`): a prover that completes a proof updates the docstrings — no
    "placeholder proof" / "not yet formalized" wording survives — and never writes `sorry` or a banned word in a
    comment. `scripts/audit.py` now reports `sorry` in comments/docstrings separately with file and line, and its
    freeze diff (like `hb_freeze.py` and `hb_dedupe.py`) masks comments and docstrings, nested ones included, on
    both sides. Why: a docstring line starting with "theorem" was read as a removed declaration.
- 2026-12-05 (pipeline scripts maintenance): H1 states the exceptions for the library root (no header) and for
  generated umbrella modules (generator disclosure, wrapped at 100 columns by `hb_wire.py`). Work-lists gained
  `--compact`, `-o FILE` and (transcribe) `--chapters`; the workflow scripts accept both shapes (`scripts/README.md`).
  `hb_freeze.py accept` takes several files and records a deleted file as removed. `hb_report.py errata` skips
  items now classed `*DEFERRED_ERRATUM` in section 2 and shows only the current `class_reason`; `hb_log.py` moves
  entries of reclassified or file-less items to a "Superseded" section.
- 2026-12-05 (Chapter 3 design parcel; evidence in `HB/notes/ch03-design-notebook.md`):
  - R16–R19 (new): Chapter 3's set level on Mathlib's `ZFSet` (test: is the claim invariant under isomorphic copies?
    no → `ZFSet`), the verified set-level vocabulary and the bridges the glossary must prove (R17), the
    arbitrary-predicate reading of schemas, classes and class functions with its soundness rules (uniqueness on the
    domain; `G|α` as a set; the book's limit ordinals include ∅; no ZF axiom as a Lean hypothesis; axioms as named
    `Prop`s proved true of `ZFSet`), and the universe policy (R19). Per-item levels: `pipeline/ch03-levels.md`.
    Why: the classification review moved Chapter 3's pure-set statements in scope on `ZFSet`, which §1 did not
    cover; Mathlib's old `Class` is deprecated at the pin (use `ZFClass`), `Ordinal.IsLimit` is gone, and two
    clause lemmas (`opow_succ`, `vonNeumann_succ`) are deprecated, so unguided agents would have produced
    warnings or a false transfinite-induction statement.
  - F2/F4/H1/§10: split glossaries. A chapter with more than 35 definition ids is written in consecutive parts
    `Glossary/ChNN/PartK.lean` (one Haiku writer and one Opus review each, in order; a part imports the earlier
    ones), with a generated umbrella `Glossary/ChNN.lean` (`hb_wire.py`) and a combined doc and dropped list
    (`hb_glossary.py combine`), so every consumer is unchanged. `hb_freeze.py` now snapshots `Glossary/ChNN/*.lean`
    (it missed subdirectory files before, also those of the old topic split). Why: Chapter 3 has 104 ids, the
    pilot's single agents handled 11–45.
  - 2026-12-05 (coordinator): Chapter 1 ("The Setting") previews results of Chapters 4, 9, 11, 12 and 14 (reaping
    families, hom, par, Ramsey ultrafilters, Martin's Axiom). It is formalized LAST, with those chapters' glossaries
    as dependencies (`GLOSSARY_DEPS[1]`), so that its statements use their definitions (no LOCAL DEF copies of
    notions a later glossary defines) and its proofs may cite their theorems. Forward restatements of a numbered
    later theorem (4.0, 12.0) are dropped as duplicates, as the Chapter 5 review does for recalls.
  - 2026-12-05 (coordinator): Theorem 3.8, ordinal exponentiation at base 0. The book's recursive clauses give
    `0 ^ λ = 1` for non-zero limit `λ`; Mathlib's `^` gives `0`. 3.8 is stated about the book's clauses (unique
    existence) with agreement with Mathlib's `^` for non-zero base; later items that use ordinal exponentiation
    with a base that may be `0` must say which operation they mean (`pipeline/ch03-levels.md`, row 3.8).
  - 2026-12-05 (coordinator): R9 clarified by the Chapter 6 glossary review. `Halbeisen.Compatible` takes the
    relation explicitly (Chapter 6, Part 1); later glossaries (14, 15, 18, 20-28) reuse it as `Compatible (· ≤ ·)`
    and reuse Chapter 6's antichain / chain / maximal-antichain notions; they do not define second copies. From
    Chapter 14 on `p ≤ q` means `q` is stronger, the same direction as Chapter 6.
- 2026-12-05 coordinator: glossaries of chapters 22-27 also import the chapter 15 glossary (forcing notions, chain conditions), to avoid local copies.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
