/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.HomotopyGroup
public import TopologyByExample.OpenProblems.DefinitionsExt
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.WeakHilbert

/-!
# Open Problems in Topology I (1990): General, Continua, Groups, Domains & Incomplete Spaces

This module exhaustively formalizes 120 genuinely open pure-topology problems from *Open Problems in
Topology* (J. van Mill and G. M. Reed, eds., North-Holland, 1990) that are not already present in
the existing 744-problem catalogue and have not been resolved through 2026:

* **Section 1 (Ch. 14, Collins–Reed–Roscoe)**: Condition `(G)` and dense point-countable pointed
  open covers; van Douwen's `K₀` problem for monotonically normal spaces.
* **Section 2 (Ch. 15, Fitzpatrick–Zhou; Ch. 16, Kunen)**: Separation axioms in CDH spaces, Jones
  groups, open connected subsets of CDH spaces and continua, and Kunen's Classes 2 and 3 for
  zero-dimensional compacta and compact `F`-spaces.
* **Section 3 (Ch. 17, Michael)**: Compact-covering and inductively perfect maps with compact
  fibers, planar projection test cases, and continuous selections for codimension-one / finite-
  codimension linear subspaces, convex `G_δ` targets, and complete metrizable TVS targets.
* **Section 4 (Ch. 18, Pol)**: Mrówka's `ind = 0` square problem, homogeneous compacta with
  `ind < Ind`, cell-like dimension-raising maps on 2-dimensional compacta and `I⁴, I⁵, I⁶`,
  projection decompositions of countable-dimensional sets, squares without 1-dimensional subsets,
  de Groot–Nishiura compactness degree `cmp(J_n)`, de Groot's metric dimension conjecture,
  zero-dimensional and Cantor-fiber maps (Pol, Buła), and transfinite small inductive dimension.
* **Section 5 (Ch. 19, Cook–Ingram–Lelek; Ch. 20, Rogers)**: Periodic points of tree-like continua,
  positive-span planar copies, atriodic simple-4-od-like continua, spans of nested simple closed
  curves, span vs. symmetric and surjective span, planar tree-like homeomorphism FPP, Bell–
  Sieklucki tree-like boundary, hereditarily indecomposable tree-like FPP, hyperspace FPP,
  hereditarily equivalent span/FPP, Type 2 homogeneous curves, Jones aposyndetic decompositions,
  continuous plane decompositions, and zero-dimensionality of `Homeo(P)`.
* **Section 6 (Ch. 21, Comfort)**: Comfort and García-Ferreira preorders on `ω*`, `p`-sequentiality
  in groups and homogeneous spaces, closed embeddings into Lindelöf groups, countably compact
  homogeneous squares, cellularity of Lindelöf groups, free countably compact abelian groups,
  pseudocompact density `d_P(K) = (log α)^ω`, Tkachenko's free abelian group on `𝔠` generators,
  compact images of `σ`-compact groups, Shakhmatov's group-topology posets, and Kowalsky's minimal
  field topology problem.
* **Section 7 (Ch. 22, Lawson–Mislove)**: Core-compact function spaces into L-domains, Jung's
  finitely separated vs. finitely continuous DCPO problem, Cartesian closed subcategories, and
  Polish spaces as patch spectra of distributive continuous lattices.
* **Section 8 (Ch. 25, Dobrowolski–Mogilski)**: Homeomorphism extension on `Z`-sets and compacta,
  absorbing sets without group structure, `σ`-compact convex sets, linear spaces, contractible
  metric groups, pre-Hilbert space classification and products, and Borel filter spaces `c_ℱ`.

Resolved 1990–2026 landmarks (including Hoehn 2011, Hoehn–Oversteegen 2016, Levin–Sternfeld 1997,
Solecki 2002, Zelmanov 1992, Uspenskij 1994, Leiderman–Morris–Pestov 1997, Shkarin 1999,
Megrelishvili 2006, Dikranjan–Shakhmatov 2014/2016, Comfort–van Mill 2007, Hrušák–van Mill–
Ramos-García–Shelah 2021, Peng–Wu 2022, Robbie–Svetlichny 1996, Dow–Pearl 1997, Cauty 1994,
Ageev 2006, and Banakh–Dobrowolski–Marciszewski on Borel pre-Hilbert `Z_σ` spaces) are excluded.

Every auxiliary helper predicate is declared as an `abbrev`, so every `def` in this module
corresponds one-to-one with a curated open problem.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

universe u v

/-! ### Auxiliary Domain Predicates (`abbrev`) -/

/-- A space `X` admits a family `W` satisfying Collins–Roscoe condition `(G)`: every point `x` has
a countable family `W x` of subsets containing `x` such that for every open `U ∋ x` there is an
open `V ∋ x` such that every `y ∈ V` has some `A ∈ W y` with `x ∈ A ⊆ U`. -/
abbrev HasConditionG (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ W : X → Set (Set X),
    (∀ x : X, (W x).Countable ∧ ∀ A ∈ W x, x ∈ A) ∧
    ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, ∃ A ∈ W y, x ∈ A ∧ A ⊆ U

/-- A space `X` has a *dense, point-countable, pointed open cover* (Moody–Reed–Roscoe–Collins). -/
abbrev HasDensePointCountablePointedOpenCover (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ P : Set (X × Set X),
    (∀ p ∈ P, IsOpen p.2) ∧
    (⋃ p ∈ P, p.2) = univ ∧
    (∀ y : X, {p ∈ P | y ∈ p.2}.Countable) ∧
    ∀ y : X, y ∈ closure {x : X | ∃ U : Set X, (x, U) ∈ P ∧ y ∈ U}

/-- A space `X` is a *`K₀`-space* (van Douwen) if for every closed subspace `F ⊆ X` there is a
function `κ` mapping open subsets of `F` to open subsets of `X` with `κ(∅) = ∅`, `κ(U) ∩ F = U`,
and `κ(U ∩ V) = κ(U) ∩ κ(V)` for open `U, V`. -/
abbrev IsKZeroSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F →
    ∃ κ : Set ↥F → Set X,
      (∀ U : Set ↥F, IsOpen U → IsOpen (κ U) ∧ (Subtype.val : ↥F → X) ⁻¹' (κ U) = U) ∧
      κ ∅ = ∅ ∧
      ∀ U V : Set ↥F, IsOpen U → IsOpen V → κ (U ∩ V) = κ U ∩ κ V

/-- A continuous surjection `f : X → Y` is *countable-compact-covering* if every countable compact
subset of `Y` is the image of some compact subset of `X`. -/
abbrev IsCountableCompactCoveringMap {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧
    ∀ K : Set Y, IsCompact K → K.Countable → ∃ L : Set X, IsCompact L ∧ f '' L = K

/-- A set-valued map `φ : X → Set Y` is *lower semicontinuous (l.s.c.)* if the preimage
`{x | (φ x ∩ V).Nonempty}` is open in `X` for every open `V ⊆ Y`. -/
abbrev IsLowerSemicontinuousMulti {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (φ : X → Set Y) : Prop :=
  ∀ V : Set Y, IsOpen V → IsOpen {x : X | (φ x ∩ V).Nonempty}

/-- A subset `S` of a real vector space `Y` is *convex*. -/
abbrev IsRealConvex {Y : Type u} [AddCommGroup Y] [Module ℝ Y] (S : Set Y) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → t • x + (1 - t) • y ∈ S

/-- A real vector space `Y` is *infinite-dimensional* (no finite subset spans `Y`). -/
abbrev IsInfiniteDimRealSpace (Y : Type u) [AddCommGroup Y] [Module ℝ Y] : Prop :=
  ∀ F : Finset Y, ∃ y : Y, ∀ c : F → ℝ, y ≠ Finset.univ.sum (fun v : F => c v • v.val)

/-- A compact subset `K` of the Hilbert cube `ℕ → unitInterval` is *cell-like* if it is nonempty
and contracts to a point inside every open neighborhood of `K`. -/
abbrev IsCellLikeInHilbertCube (K : Set (ℕ → unitInterval)) : Prop :=
  IsCompact K ∧ K.Nonempty ∧
    ∀ U : Set (ℕ → unitInterval), IsOpen U → K ⊆ U →
      ∃ (x₀ : ℕ → unitInterval) (H : ↥K × unitInterval → ℕ → unitInterval),
        x₀ ∈ U ∧ Continuous H ∧ (∀ p, H p ∈ U) ∧
        (∀ x : ↥K, H (x, 0) = x.val) ∧ (∀ x : ↥K, H (x, 1) = x₀)

/-- A metric compactum `C` is *cell-like* if it embeds as a cell-like subset of the Hilbert cube. -/
abbrev IsCellLikeCompactum (C : Type u) [TopologicalSpace C] : Prop :=
  ∃ e : C → (ℕ → unitInterval), IsEmbedding e ∧ IsCellLikeInHilbertCube (range e)

/-- A continuous surjection `f : X → Y` between compacta is *cell-like* if every fiber is a
cell-like compactum. -/
abbrev IsCellLikeMap {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧ ∀ y : Y, IsCellLikeCompactum (f ⁻¹' {y} : Set X)

/-- The de Groot–Nishiura compactness degree `cmp(X) ≤ n` (for `n : ℕ`), encoded via the least
closed relation `P : ℕ → Set X → Prop` with `P 0 S` for compact `S` (representing `cmp ≤ -1`) and
`P (k + 1) S` when every point and disjoint closed set in `S` are separated by a boundary in `P k`.
-/
abbrev CompactnessDegreeLe (n : ℕ) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ P : ℕ → Set X → Prop,
    (∀ S : Set X, IsCompact S → P 0 S) →
    (∀ (k : ℕ) (S : Set X),
      (∀ (x : X) (F : Set X), x ∈ S → IsClosed F → x ∉ F →
        ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Disjoint (S ∩ U) F ∧
          P k ((S ∩ closure (S ∩ U)) \ U)) →
      P (k + 1) S) →
    P (n + 1) univ

/-- The de Groot–Nishiura space `J_n = [0, 1]^{n+1} \ ({0} × (0, 1)^n)`. -/
abbrev deGrootSpace (n : ℕ) : Set (Fin (n + 1) → unitInterval) :=
  {x | ¬ ((x 0).val = 0 ∧ ∀ i : Fin n, 0 < (x i.succ).val ∧ (x i.succ).val < 1)}

/-- Transfinite small inductive dimension `trind(X) ≤ α` for an ordinal `α : Ordinal.{0}`, defined
as the least inductive relation on `Ordinal.{0} × Set X` closed under the Menger–Urysohn step. -/
abbrev TransfiniteSmallIndLe (α : Ordinal.{0}) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ P : Ordinal.{0} → Set X → Prop,
    (∀ (γ : Ordinal.{0}) (S : Set X),
      (∀ (x : X) (U : Set X), x ∈ S → IsOpen U → x ∈ U →
        ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
          (((S ∩ closure (S ∩ V)) \ V = ∅) ∨
            ∃ β : Ordinal.{0}, β < γ ∧ P β ((S ∩ closure (S ∩ V)) \ V))) →
      P γ S) →
    P α univ

/-- A metric continuum `X` is *tree-like* if every finite open cover admits a finite open refinement
whose nerve is a finite tree. -/
abbrev IsTreeLikeContinuum (X : Type) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧
    ∀ (k : ℕ) (W : Fin k → Set X), (∀ i, IsOpen (W i)) → (⋃ i, W i = univ) →
      ∃ (m : ℕ) (U : Fin m → Set X), 0 < m ∧
        (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ ∃ i, U j ⊆ W i) ∧ (⋃ j, U j = univ) ∧
        (∀ a b c : Fin m, a ≠ b → b ≠ c → a ≠ c → U a ∩ U b ∩ U c = ∅) ∧
        (∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
          p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
          ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty) ∧
        {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard = m - 1

/-- The standard simple triod `T ⊆ ℝ × ℝ`. -/
abbrev simpleTriodSet : Set (ℝ × ℝ) :=
  {p | (0 ≤ p.1 ∧ p.1 ≤ 1 ∧ p.2 = 0) ∨
       (-1 ≤ p.1 ∧ p.1 ≤ 0 ∧ p.2 = 0) ∨
       (p.1 = 0 ∧ 0 ≤ p.2 ∧ p.2 ≤ 1)}

/-- The standard simple 4-od `X₄ ⊆ ℝ × ℝ` (four unit segments joined at the origin). -/
abbrev simpleFourOdSet : Set (ℝ × ℝ) :=
  {p | (-1 ≤ p.1 ∧ p.1 ≤ 1 ∧ p.2 = 0) ∨ (p.1 = 0 ∧ -1 ≤ p.2 ∧ p.2 ≤ 1)}

/-- A metric continuum `X` is `K`-like if for every `ε > 0` there is a continuous surjection
`f : X → K` whose fibers all have diameter `< ε`. -/
abbrev IsKLikeContinuum (K : Type) [TopologicalSpace K] (X : Type) [MetricSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ ε : ℝ, 0 < ε →
    ∃ f : X → K, Continuous f ∧ Surjective f ∧
      ∀ y : K, ∀ x₁ x₂ : X, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε

/-- A metric continuum `X` has span at least `ε` (`σ(X) ≥ ε`, witness form). -/
abbrev HasContinuumSpanGe {X : Type} [MetricSpace X] (ε : ℝ) : Prop :=
  ∃ Z : Set (X × X), IsCompact Z ∧ IsConnected Z ∧ Z.Nonempty ∧
    Prod.fst '' Z = Prod.snd '' Z ∧ ∀ p ∈ Z, ε ≤ dist p.1 p.2

/-- A metric continuum `X` has symmetric span at least `ε` (`s(X) ≥ ε`, witness form). -/
abbrev HasContinuumSymmetricSpanGe {X : Type} [MetricSpace X] (ε : ℝ) : Prop :=
  ∃ Z : Set (X × X), IsCompact Z ∧ IsConnected Z ∧ Z.Nonempty ∧
    (∀ p : X × X, p ∈ Z ↔ (p.2, p.1) ∈ Z) ∧ ∀ p ∈ Z, ε ≤ dist p.1 p.2

/-- A metric continuum `X` has *positive span* (`σ(X) > 0`). -/
abbrev HasContinuumPositiveSpan (X : Type) [MetricSpace X] : Prop :=
  ∃ ε : ℝ, 0 < ε ∧ HasContinuumSpanGe (X := X) ε

/-- A metric continuum `X` has *span zero* (`σ(X) = 0`). -/
abbrev HasContinuumSpanZero (X : Type) [MetricSpace X] : Prop :=
  ¬ HasContinuumPositiveSpan X

/-- The Menger universal curve `M₁³ ⊆ [0, 1]³` (ternary Menger sponge). -/
abbrev mengerCurveSet : Set (Fin 3 → ℝ) :=
  {p | (∀ i, 0 ≤ p i ∧ p i ≤ 1) ∧
    ∀ k : ℕ, ∀ i j : Fin 3, i ≠ j →
      ¬ ((∃ m : ℕ, (3 * (m : ℝ) + 1) / (3 : ℝ) ^ (k + 1) < p i ∧
            p i < (3 * (m : ℝ) + 2) / (3 : ℝ) ^ (k + 1)) ∧
         (∃ m : ℕ, (3 * (m : ℝ) + 1) / (3 : ℝ) ^ (k + 1) < p j ∧
            p j < (3 * (m : ℝ) + 2) / (3 : ℝ) ^ (k + 1)))}

/-- The solenoid associated with a sequence of winding degrees `m : ℕ → ℕ` (with `m k ≥ 2`). -/
abbrev SolenoidSpace (m : ℕ → ℕ) : Type :=
  {x : ℕ → Circle // ∀ k : ℕ, (x (k + 1)) ^ (m k) = x k}

/-- A *Type 2 curve* (Rogers) is a 1-dimensional aposyndetic homogeneous metric continuum that is
not locally connected. -/
abbrev IsTypeTwoCurve (X : Type) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ CoveringDimLe 1 X ∧ ¬ CoveringDimLe 0 X ∧
    IsHomogeneousSpace X ∧ IsAposyndeticContinuum X ∧ ¬ LocallyConnectedSpace X

/-- A continuous surjection `f : X → Y` is a *covering map* if every point of `Y` has an open
neighborhood `U` whose preimage is homeomorphic over `U` to `U × F` for a discrete space `F`. -/
abbrev IsCoveringMap {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧
    ∀ y : Y, ∃ (U : Set Y) (F : Type u) (_ : TopologicalSpace F),
      IsOpen U ∧ y ∈ U ∧ DiscreteTopology F ∧
      ∃ h : ↥(f ⁻¹' U) ≃ₜ ↥U × F, ∀ x : ↥(f ⁻¹' U), (h x).1.val = f x.val

/-- A *continuous decomposition* of `X` onto a Hausdorff quotient `Y` is represented by a continuous
open closed surjection `π : X → Y` with compact fibers. -/
abbrev IsContinuousDecomposition {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (π : X → Y) : Prop :=
  T2Space Y ∧ Continuous π ∧ IsOpenMap π ∧ IsClosedMap π ∧ Surjective π ∧
    ∀ y : Y, IsCompact (π ⁻¹' {y})

/-- The group of self-homeomorphisms of `X` with the compact-open (birestricted) topology. -/
abbrev HomeoGroup (X : Type u) [TopologicalSpace X] : Type u :=
  {p : C(X, X) × C(X, X) //
    (∀ x : X, p.1 (p.2 x) = x) ∧ (∀ x : X, p.2 (p.1 x) = x)}

/-- A space `X` is *`p`-compact* (Bernstein) for `p ∈ ω*` if every sequence in `X` has a `p`-limit
in `X`. -/
abbrev IsPCompact (p : BetaNatRemainder) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ s : ℕ → X, ∃ y : X, Tendsto s (p.val : Filter ℕ) (𝓝 y)

/-- A space `X` is *`p`-sequential* (Kombarov) for `p ∈ ω*` if every subset closed under `p`-limits
of sequences is closed. -/
abbrev IsPSequential (p : BetaNatRemainder) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X,
    (∀ s : ℕ → X, ∀ y : X, (∀ n, s n ∈ F) → Tendsto s (p.val : Filter ℕ) (𝓝 y) → y ∈ F) →
    IsClosed F

/-- The Comfort space preorder `p ≤_{C,S} q`: every `q`-compact Tychonoff space is `p`-compact. -/
abbrev ComfortSpaceLe (p q : BetaNatRemainder) : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → IsPCompact q X → IsPCompact p X

/-- The Comfort group preorder `p ≤_{C,G} q`: every `q`-compact Hausdorff group is `p`-compact. -/
abbrev ComfortGroupLe (p q : BetaNatRemainder) : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsPCompact q G → IsPCompact p G

/-- The García-Ferreira space preorder `p ≤_{GF,S} q`: every `p`-sequential Tychonoff space is
`q`-sequential. -/
abbrev SequentialSpaceLe (p q : BetaNatRemainder) : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → IsPSequential p X → IsPSequential q X

/-- The García-Ferreira group preorder `p ≤_{GF,G} q`: every `p`-sequential Hausdorff group is
`q`-sequential. -/
abbrev SequentialGroupLe (p q : BetaNatRemainder) : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsPSequential p G → IsPSequential q G

/-- A Hausdorff countably compact abelian topological group `G` with embedding `i : X → G` is a
*free `(CCAG, CCAG)`-group over `X`* (Comfort–van Mill) if every continuous map from `X` into any
countably compact Hausdorff abelian group `H` extends uniquely to a continuous homomorphism
`G →* H`. -/
abbrev IsFreeCCAGOver (X : Type) [TopologicalSpace X]
    (G : Type) [CommGroup G] [TopologicalSpace G] (i : X → G) : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧ CountablyCompactSpace G ∧ IsEmbedding i ∧
    ∀ (H : Type) [CommGroup H] [TopologicalSpace H],
      IsTopologicalGroup H → T2Space H → CountablyCompactSpace H →
      ∀ f : X → H, Continuous f →
        ∃! φ : G →* H, Continuous φ ∧ ∀ x : X, φ (i x) = f x

/-- Universal property of a free group `G` on a set `I` via `ι : I → G`. -/
abbrev IsFreeGroupOn (I : Type) (G : Type) [Group G] (ι : I → G) : Prop :=
  ∀ (H : Type) [Group H] (f : I → H), ∃! φ : G →* H, ∀ i : I, φ (ι i) = f i

/-- Universal property of a free abelian group `G` on a set `I` via `ι : I → G`. -/
abbrev IsFreeAbelianGroupOn (I : Type) (G : Type) [CommGroup G] (ι : I → G) : Prop :=
  ∀ (H : Type) [CommGroup H] (f : I → H), ∃! φ : G →* H, ∀ i : I, φ (ι i) = f i

/-- A *Hausdorff topological field* `(K, τ)`. -/
abbrev IsTopologicalField (K : Type u) [Field K] [TopologicalSpace K] : Prop :=
  T2Space K ∧
    Continuous (fun p : K × K => p.1 + p.2) ∧
    Continuous (fun x : K => -x) ∧
    Continuous (fun p : K × K => p.1 * p.2) ∧
    ContinuousOn (fun x : K => x⁻¹) {x : K | x ≠ 0}

/-- A poset `P` is a *directed complete partial order (DCPO)* if every nonempty directed subset has
a least upper bound. -/
abbrev IsDCPO (P : Type u) [PartialOrder P] : Prop :=
  ∀ D : Set P, D.Nonempty → DirectedOn (· ≤ ·) D → ∃ s : P, IsLUB D s

/-- The *way-below relation* `x ≪ y` in a poset `P`. -/
abbrev WayBelow {P : Type u} [PartialOrder P] (x y : P) : Prop :=
  ∀ D : Set P, D.Nonempty → DirectedOn (· ≤ ·) D → ∀ s : P, IsLUB D s → y ≤ s → ∃ d ∈ D, x ≤ d

/-- A poset `P` is a *continuous DCPO* if it is a DCPO and for every `x : P`, `{y | y ≪ x}` is
nonempty, directed, and has `x` as its least upper bound. -/
abbrev IsContinuousDCPO (P : Type u) [PartialOrder P] : Prop :=
  IsDCPO P ∧ ∀ x : P,
    {y : P | WayBelow y x}.Nonempty ∧
    DirectedOn (· ≤ ·) {y : P | WayBelow y x} ∧
    IsLUB {y : P | WayBelow y x} x

/-- A subset `U` of a poset `P` is *Scott open* if it is an upper set intersecting every nonempty
directed set whose supremum lies in `U`. -/
abbrev IsScottOpen {P : Type u} [PartialOrder P] (U : Set P) : Prop :=
  (∀ x ∈ U, ∀ y : P, x ≤ y → y ∈ U) ∧
    ∀ D : Set P, D.Nonempty → DirectedOn (· ≤ ·) D → ∀ s : P, IsLUB D s → s ∈ U → (D ∩ U).Nonempty

/-- A topology `t` on a poset `P` is its *Scott topology* if its open sets are the Scott open sets.
-/
abbrev IsScottTopology {P : Type u} [PartialOrder P] (t : TopologicalSpace P) : Prop :=
  ∀ U : Set P, @IsOpen P t U ↔ IsScottOpen U

/-- A map `f : P → Q` between posets is *Scott continuous* if it is monotone and preserves suprema
of nonempty directed subsets. -/
abbrev IsScottContinuous {P : Type u} {Q : Type v} [PartialOrder P] [PartialOrder Q]
    (f : P → Q) : Prop :=
  Monotone f ∧
    ∀ D : Set P, D.Nonempty → DirectedOn (· ≤ ·) D → ∀ s : P, IsLUB D s → IsLUB (f '' D) (f s)

/-- A DCPO `P` is *finitely continuous* (bifinite / RB) if there is a directed family of Scott
continuous self-maps with finite range whose pointwise supremum is the identity. -/
abbrev IsFinitelyContinuousDCPO (P : Type u) [PartialOrder P] : Prop :=
  IsDCPO P ∧ ∃ 𝒟 : Set (P → P), 𝒟.Nonempty ∧
    (∀ f ∈ 𝒟, IsScottContinuous f ∧ (range f).Finite) ∧
    (∀ f ∈ 𝒟, ∀ g ∈ 𝒟, ∃ h ∈ 𝒟, ∀ x : P, f x ≤ h x ∧ g x ≤ h x) ∧
    ∀ x : P, IsLUB {y : P | ∃ f ∈ 𝒟, f x = y} x

/-- A DCPO `P` with least element is *finitely separated* (FS-domain, Jung) if there is a directed
family of finitely separated Scott continuous self-maps with pointwise supremum the identity. -/
abbrev IsFinitelySeparatedDCPO (P : Type u) [PartialOrder P] : Prop :=
  IsDCPO P ∧ (∃ bot : P, ∀ x : P, bot ≤ x) ∧
    ∃ 𝒟 : Set (P → P), 𝒟.Nonempty ∧
      (∀ f ∈ 𝒟, IsScottContinuous f ∧
        ∃ M : Finset P, ∀ x : P, ∃ m ∈ M, f x ≤ m ∧ m ≤ x) ∧
      (∀ f ∈ 𝒟, ∀ g ∈ 𝒟, ∃ h ∈ 𝒟, ∀ x : P, f x ≤ h x ∧ g x ≤ h x) ∧
      ∀ x : P, IsLUB {y : P | ∃ f ∈ 𝒟, f x = y} x

/-- A *continuous L-domain* is a continuous DCPO in which every principal ideal `↓x` is a complete
lattice (every subset of `↓x` has a least upper bound within `↓x`). -/
abbrev IsContinuousLDomain (P : Type u) [PartialOrder P] : Prop :=
  IsContinuousDCPO P ∧ ∀ x : P, ∀ A : Set P, (∀ a ∈ A, a ≤ x) →
    ∃ s : P, s ≤ x ∧ (∀ a ∈ A, a ≤ s) ∧ ∀ u : P, u ≤ x → (∀ a ∈ A, a ≤ u) → s ≤ u

/-- A subset `E` of the separable Hilbert space `ℓ²(ℕ, ℝ)` is a *pre-Hilbert subspace* if it is a
real vector subspace. -/
abbrev IsPreHilbertSubspace (E : Set TopologyByExample.WeakHilbert.H) : Prop :=
  (0 : TopologyByExample.WeakHilbert.H) ∈ E ∧
    (∀ x ∈ E, ∀ y ∈ E, x + y ∈ E) ∧
    ∀ (c : ℝ) (x : TopologyByExample.WeakHilbert.H), x ∈ E → c • x ∈ E

/-- A metrizable space `X` is an *absolute retract (AR)* if it is nonempty and every continuous map
from a closed subset of a metrizable space into `X` extends continuously to the whole space. -/
abbrev IsAbsoluteRetract (X : Type) [TopologicalSpace X] : Prop :=
  MetrizableSpace X ∧ Nonempty X ∧
    ∀ (Z : Type) [TopologicalSpace Z], MetrizableSpace Z →
      ∀ A : Set Z, IsClosed A → ∀ f : ↥A → X, Continuous f →
        ∃ g : Z → X, Continuous g ∧ ∀ a : ↥A, g a.val = f a

/-- A closed subset `A` of a topological space `X` is a *`Z`-set* if for every open cover `𝒰` of
`X` there is a continuous map `f : X → X` avoiding `A` that is `𝒰`-close to the identity. -/
abbrev IsZSet {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  IsClosed A ∧ ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ f : X → X, Continuous f ∧ (∀ x : X, f x ∉ A) ∧
      ∀ x : X, ∃ U ∈ 𝒰, x ∈ U ∧ f x ∈ U

/-- A closed subset `A` of `X` is a *strong `Z`-set* if for every open cover `𝒰` of `X` there is a
continuous map `f : X → X` that is `𝒰`-close to the identity and satisfies `closure (range f) ∩ A =
∅`. -/
abbrev IsStrongZSet {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  IsClosed A ∧ ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ f : X → X, Continuous f ∧ Disjoint (closure (range f)) A ∧
      ∀ x : X, ∃ U ∈ 𝒰, x ∈ U ∧ f x ∈ U

/-- A topological space `X` is *`σ`-compact* if it is a countable union of compact subsets. -/
abbrev IsSigmaCompactSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ K : ℕ → Set X, (∀ n : ℕ, IsCompact (K n)) ∧ ⋃ n : ℕ, K n = univ

/-- The model space `σ = ℝ^∞_f ⊆ ℝ^ℕ` of eventually zero real sequences. -/
abbrev sigmaModel : Set (ℕ → ℝ) :=
  {x | ∃ N : ℕ, ∀ n : ℕ, N ≤ n → x n = 0}

/-- The model space `Σ = ⋃_k [-k, k]^ℕ ⊆ ℝ^ℕ` of bounded real sequences with the product topology.
-/
abbrev capSigmaModel : Set (ℕ → ℝ) :=
  {x | ∃ M : ℝ, ∀ n : ℕ, |x n| ≤ M}

/-- The filter-convergence linear subspace `c_ℱ ⊆ ℝ^ℕ` associated with a filter `ℱ` on `ℕ`. -/
abbrev filterSubspaceCF (ℱ : Filter ℕ) : Set (ℕ → ℝ) :=
  {x | ∀ ε : ℝ, 0 < ε → {n : ℕ | |x n| < ε} ∈ ℱ}

/-- A subset `S` of a real vector space `Y` is *linearly independent* over `ℝ`. -/
abbrev IsRealLinearlyIndependent {Y : Type u} [AddCommGroup Y] [Module ℝ Y] (S : Set Y) : Prop :=
  ∀ F : Finset Y, (∀ x ∈ F, x ∈ S) →
    ∀ c : F → ℝ, Finset.univ.sum (fun v : F => c v • v.val) = 0 → ∀ v : F, c v = 0

/-! ## Section 1: Point-Countable Covers and Monotone Normality (Ch. 14) -/

/-- Condition `(G)` and dense point-countable pointed open covers
[van-mill-reed-1990-open-problems, Ch. 14 (Collins–Reed–Roscoe), Problem 3 (?379), p. 247;
Type A (ZFC)]. Does every `T₁` space admitting a family `W` satisfying condition `(G)` have a
dense, point-countable, pointed open cover? -/
def CollinsReedRoscoeConditionGDensePointedCover : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T1Space X → HasConditionG X →
    HasDensePointCountablePointedOpenCover X

/-- van Douwen's `K₀` problem for monotonically normal spaces [van-mill-reed-1990-open-problems,
Ch. 14 (Collins–Reed–Roscoe), Section 3, p. 249; Type A (ZFC)]. Is every monotonically normal
space a `K₀`-space? -/
def VanDouwenMonotonicallyNormalIsKZero : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMonotonicallyNormal X → IsKZeroSpace X

/-! ## Section 2: Countably Dense Homogeneous Spaces and Homogeneous Compacta (Ch. 15–16) -/

/-- Regular `T₁` CDH spaces versus completely regular spaces [van-mill-reed-1990-open-problems,
Ch. 15 (Fitzpatrick–Zhou), Section 2, p. 254; Type A (ZFC)]. Is every regular `T₁` countably
dense homogeneous space completely regular (`T₃.₅`)? -/
def FitzpatrickZhouRegularCdhIsTychonoff : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
    IsCountablyDenseHomogeneous X → T35Space X

/-- Normal `T₁` CDH spaces versus hereditarily normal spaces [van-mill-reed-1990-open-problems,
Ch. 15 (Fitzpatrick–Zhou), Section 2, p. 254; Type A (ZFC)]. Is every normal `T₁` countably dense
homogeneous space completely (hereditarily) normal (`T₅`)? -/
def FitzpatrickZhouNormalCdhIsHereditarilyNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    IsCountablyDenseHomogeneous X → CompletelyNormalSpace X

/-- Normal `T₁` CDH spaces versus perfectly normal spaces [van-mill-reed-1990-open-problems,
Ch. 15 (Fitzpatrick–Zhou), Section 2, p. 254; Type A (ZFC)]. Is every normal `T₁` countably dense
homogeneous space perfectly normal (`T₆`)? -/
def FitzpatrickZhouNormalCdhIsPerfectlyNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    IsCountablyDenseHomogeneous X → PerfectlyNormalSpace X

/-- Heath's Jones-group CDH question [van-mill-reed-1990-open-problems, Ch. 15
(Fitzpatrick–Zhou), Section 3, pp. 254–255; Type A (ZFC)]. Does there exist a discontinuous
additive function `f : ℝ → ℝ` whose graph in `ℝ × ℝ` is connected and countably dense homogeneous?
-/
def HeathJonesGroupIsCdh : Prop :=
  ∃ f : ℝ → ℝ, (∀ x y : ℝ, f (x + y) = f x + f y) ∧ ¬ Continuous f ∧
    let G : Set (ℝ × ℝ) := {p | p.2 = f p.1}
    ConnectedSpace ↥G ∧ IsCountablyDenseHomogeneous ↥G

/-- Open connected subsets of connected CDH metric spaces [van-mill-reed-1990-open-problems,
Ch. 15 (Fitzpatrick–Zhou), Problem 2' (part 1, ?385), p. 256; Type A (ZFC)]. If `X` is a connected
countably dense homogeneous metrizable space and `U ⊆ X` is nonempty, open, and connected, must
`U` be homogeneous? -/
def FitzpatrickZhouOpenConnectedInCdhMetricHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X], MetrizableSpace X → ConnectedSpace X →
    IsCountablyDenseHomogeneous X →
    ∀ U : Set X, IsOpen U → IsConnected U → IsHomogeneousSpace ↥U

/-- Homogeneous open connected subsets of CDH metric spaces [van-mill-reed-1990-open-problems,
Ch. 15 (Fitzpatrick–Zhou), Problem 2' (part 2, ?385), p. 256; Type A (ZFC)]. If `X` is a connected
countably dense homogeneous metrizable space and `U ⊆ X` is an open, connected, homogeneous
subspace, must `U` be countably dense homogeneous? -/
def FitzpatrickZhouOpenConnectedHomogeneousInCdhMetricIsCdh : Prop :=
  ∀ (X : Type) [TopologicalSpace X], MetrizableSpace X → ConnectedSpace X →
    IsCountablyDenseHomogeneous X →
    ∀ U : Set X, IsOpen U → IsConnected U → IsHomogeneousSpace ↥U →
      IsCountablyDenseHomogeneous ↥U

/-- Open connected subsets of CDH metric continua [van-mill-reed-1990-open-problems, Ch. 15
(Fitzpatrick–Zhou), Problem 2' (continuum case, part 1, ?385), p. 256; Type A (ZFC)]. If `X` is a
countably dense homogeneous metric continuum and `U ⊆ X` is open and connected, must `U` be
homogeneous? -/
def FitzpatrickZhouOpenConnectedInCdhContinuumHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    IsCountablyDenseHomogeneous X →
    ∀ U : Set X, IsOpen U → IsConnected U → IsHomogeneousSpace ↥U

/-- Homogeneous open connected subsets of CDH metric continua [van-mill-reed-1990-open-problems,
Ch. 15 (Fitzpatrick–Zhou), Problem 2' (continuum case, part 2, ?385), p. 256; Type A (ZFC)]. If `X`
is a countably dense homogeneous metric continuum and `U ⊆ X` is open, connected, and homogeneous,
must `U` be countably dense homogeneous? -/
def FitzpatrickZhouOpenConnectedHomogeneousInCdhContinuumIsCdh : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    IsCountablyDenseHomogeneous X →
    ∀ U : Set X, IsOpen U → IsConnected U → IsHomogeneousSpace ↥U →
      IsCountablyDenseHomogeneous ↥U

/-- Kunen's Class 2 problem for zero-dimensional compacta [van-mill-reed-1990-open-problems, Ch. 16
(Kunen), Section 1, p. 265; Type A (ZFC)]. For every nonempty zero-dimensional compact Hausdorff
space `X`, does there exist a compact Hausdorff space `Y` such that `X × Y` is homogeneous? -/
def KunenEveryZdCompactumFactorOfHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X → CompactSpace X → T2Space X →
    ZeroDimensionalSpace X →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace (X × Y)

/-- Kunen's Class 3 problem for infinite compact `F`-spaces [van-mill-reed-1990-open-problems,
Ch. 16 (Kunen), Section 1, p. 265; Type A (ZFC)]. Does there exist an infinite compact Hausdorff
`F`-space that embeds as a retract of a compact Hausdorff homogeneous space? -/
def KunenCompactFSpaceRetractOfHomogeneous : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    Infinite X ∧ CompactSpace X ∧ T2Space X ∧ FSpace X ∧
    CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace Y ∧
    ∃ (i : X → Y) (r : Y → X), IsEmbedding i ∧ Continuous r ∧ ∀ x : X, r (i x) = x

/-! ## Section 3: Compact-Covering Maps and Continuous Selections (Ch. 17) -/

/-- Michael's Question 1.1(b): compact-covering maps with compact fibers
[van-mill-reed-1990-open-problems, Ch. 17 (Michael), Question 1.1(b) (?392), p. 273;
Type C (Consistency)]. Must every compact-covering continuous surjection with compact fibers from
a separable metrizable space onto a metrizable space be inductively perfect? -/
def MichaelCompactCoveringCompactFibersInductivelyPerfect : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    SeparableSpace X → MetrizableSpace X → MetrizableSpace Y →
    ∀ f : X → Y, IsCompactCoveringMap f → (∀ y : Y, IsCompact (f ⁻¹' {y})) →
      IsInductivelyPerfectMap f

/-- Michael's Remark 1.3 (part 1): countable-compact-covering projections in `I × I`
[van-mill-reed-1990-open-problems, Ch. 17 (Michael), Remark 1.3 (?392), p. 273; Type A (ZFC)].
If `X ⊆ [0, 1] × [0, 1]` has compact vertical fibers and the first projection `X → [0, 1]` is
countable-compact-covering, must it be compact-covering? -/
def MichaelSubspaceOfProductProjectionCountableCompactCovering : Prop :=
  ∀ X : Set (unitInterval × unitInterval),
    (∀ y : unitInterval, IsCompact {p : ↥X | p.val.1 = y}) →
    IsCountableCompactCoveringMap (fun p : ↥X => p.val.1) →
    IsCompactCoveringMap (fun p : ↥X => p.val.1)

/-- Michael's Remark 1.3 (part 2): compact-covering projections in `Y × I`
[van-mill-reed-1990-open-problems, Ch. 17 (Michael), Remark 1.3 (?392), p. 273;
Type C (Consistency)]. If `Y ⊆ [0, 1]`, `X ⊆ Y × [0, 1]` has compact vertical fibers, and the
first projection `X → Y` is compact-covering, must it be inductively perfect? -/
def MichaelSubspaceOfProductProjectionCompactCovering : Prop :=
  ∀ (Y : Set unitInterval) (X : Set (↥Y × unitInterval)),
    (∀ y : ↥Y, IsCompact {p : ↥X | p.val.1 = y}) →
    IsCompactCoveringMap (fun p : ↥X => p.val.1) →
    IsInductivelyPerfectMap (fun p : ↥X => p.val.1)

/-- Michael's Question 3.2 (codimension one): nonzero selections for l.s.c. hyperplane fields
[van-mill-reed-1990-open-problems, Ch. 17 (Michael), Question 3.2 (?395), p. 275; Type A (ZFC)].
Let `X` be paracompact Hausdorff, `Y` an infinite-dimensional Banach space, and `φ : X → Set Y`
l.s.c. with each `φ x` a closed linear subspace of codimension `1`. Must `φ` admit a nowhere-zero
continuous selection? -/
def MichaelSelectionCodimensionOneNonzero : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [NormedAddCommGroup Y] [NormedSpace ℝ Y],
    ParacompactSpace X → T2Space X → CompleteSpace Y → IsInfiniteDimRealSpace Y →
    ∀ φ : X → Set Y, IsLowerSemicontinuousMulti φ →
      (∀ x : X, ∃ L : Y →L[ℝ] ℝ, L ≠ 0 ∧ φ x = {y : Y | L y = 0}) →
      ∃ f : X → Y, Continuous f ∧ ∀ x : X, f x ∈ φ x ∧ f x ≠ 0

/-- Michael's Question 3.2 (finite codimension): nonzero selections for finite-codimension fields
[van-mill-reed-1990-open-problems, Ch. 17 (Michael), Question 3.2 (?395), p. 275; Type A (ZFC)].
Let `X` be paracompact Hausdorff, `Y` an infinite-dimensional Banach space, and `φ : X → Set Y`
l.s.c. with each `φ x` a closed linear subspace of finite codimension. Must `φ` admit a
nowhere-zero continuous selection? -/
def MichaelSelectionFiniteCodimensionNonzero : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [NormedAddCommGroup Y] [NormedSpace ℝ Y],
    ParacompactSpace X → T2Space X → CompleteSpace Y → IsInfiniteDimRealSpace Y →
    ∀ φ : X → Set Y, IsLowerSemicontinuousMulti φ →
      (∀ x : X, ∃ (n : ℕ) (L : Fin n → (Y →L[ℝ] ℝ)),
        φ x = {y : Y | ∀ i : Fin n, L i y = 0}) →
      ∃ f : X → Y, Continuous f ∧ ∀ x : X, f x ∈ φ x ∧ f x ≠ 0

/-- Michael's Remark 3.9: weak-`*`-to-norm continuous annihilator selection
[van-mill-reed-1990-open-problems, Ch. 17 (Michael), Remark 3.9, p. 276; Type A (ZFC)]. For every
infinite-dimensional Banach space `B`, does there exist a function `f : B* \ {0} → B \ {0}`,
continuous from the weak-`*` topology to the norm topology, satisfying `u (f u) = 0` for all
nonzero `u ∈ B*`? -/
def MichaelWeakStarNormNonzeroAnnihilatorSelection : Prop :=
  ∀ (B : Type) [NormedAddCommGroup B] [NormedSpace ℝ B],
    CompleteSpace B → IsInfiniteDimRealSpace B →
    let tWeakStar : TopologicalSpace (B →L[ℝ] ℝ) :=
      ⨅ b : B, TopologicalSpace.induced (fun u : B →L[ℝ] ℝ => u b) inferInstance
    let X : Type := {u : B →L[ℝ] ℝ // u ≠ 0}
    let tX : TopologicalSpace X := @instTopologicalSpaceSubtype (B →L[ℝ] ℝ) (· ≠ 0) tWeakStar
    ∃ f : X → B, @Continuous X B tX _ f ∧ ∀ u : X, f u ≠ 0 ∧ u.val (f u) = 0

/-- Michael's Question 3.3: continuous selections into a convex `G_δ` subset of a Banach space
[van-mill-reed-1990-open-problems, Ch. 17 (Michael), Question 3.3 (?396), p. 276; Type A (ZFC)].
Does Michael's Selection Theorem hold when `K` is a convex `G_δ` subset of a Banach space `Y` and
every `φ x` is nonempty, convex, and closed in `K`? -/
def MichaelSelectionConvexGDelta : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [NormedAddCommGroup Y] [NormedSpace ℝ Y],
    ParacompactSpace X → T2Space X → CompleteSpace Y →
    ∀ K : Set Y, IsRealConvex K → IsGδ K →
      ∀ φ : X → Set ↥K, IsLowerSemicontinuousMulti φ →
        (∀ x : X, (φ x).Nonempty ∧ IsClosed (φ x) ∧
          IsRealConvex ((Subtype.val : ↥K → Y) '' φ x)) →
        ∃ f : X → ↥K, Continuous f ∧ ∀ x : X, f x ∈ φ x

/-- Michael's Question 3.3 (compact metric domain): selections into a convex `G_δ` subset
[van-mill-reed-1990-open-problems, Ch. 17 (Michael), Question 3.3 & Remark 3.5 (?396), p. 276;
Type A (ZFC)]. Does Michael's Selection Theorem hold for compact metrizable `X` and a convex `G_δ`
subset `K` of a Banach space `Y`? -/
def MichaelSelectionConvexGDeltaCompactMetric : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [NormedAddCommGroup Y] [NormedSpace ℝ Y],
    CompactSpace X → MetrizableSpace X → CompleteSpace Y →
    ∀ K : Set Y, IsRealConvex K → IsGδ K →
      ∀ φ : X → Set ↥K, IsLowerSemicontinuousMulti φ →
        (∀ x : X, (φ x).Nonempty ∧ IsClosed (φ x) ∧
          IsRealConvex ((Subtype.val : ↥K → Y) '' φ x)) →
        ∃ f : X → ↥K, Continuous f ∧ ∀ x : X, f x ∈ φ x

/-- Michael's Question 3.4: continuous selections into non-locally-convex complete metrizable TVSs
[van-mill-reed-1990-open-problems, Ch. 17 (Michael), Question 3.4 (?397), p. 276; Type A (ZFC)].
Does Michael's Selection Theorem remain true if `Y` is only a complete metrizable (not necessarily
locally convex) real topological vector space and `K ⊆ Y` is closed and convex? -/
def MichaelSelectionCompleteMetrizableTvs : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [AddCommGroup Y] [Module ℝ Y] [TopologicalSpace Y],
    ParacompactSpace X → T2Space X →
    IsCompletelyMetrizableSpace Y →
    Continuous (fun p : Y × Y => p.1 + p.2) →
    Continuous (fun y : Y => -y) →
    Continuous (fun p : ℝ × Y => p.1 • p.2) →
    ∀ K : Set Y, IsClosed K → IsRealConvex K →
      ∀ φ : X → Set ↥K, IsLowerSemicontinuousMulti φ →
        (∀ x : X, (φ x).Nonempty ∧ IsClosed (φ x) ∧
          IsRealConvex ((Subtype.val : ↥K → Y) '' φ x)) →
        ∃ f : X → ↥K, Continuous f ∧ ∀ x : X, f x ∈ φ x

/-- Michael's Question 3.4 (compact metric domain): selections into complete metrizable TVSs
[van-mill-reed-1990-open-problems, Ch. 17 (Michael), Question 3.4 & Remark 3.5 (?397), p. 276;
Type A (ZFC)]. Does Michael's Selection Theorem hold for compact metrizable `X` and a closed convex
subset `K` of a complete metrizable (not necessarily locally convex) real topological vector space?
-/
def MichaelSelectionCompleteMetrizableTvsCompactMetric : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [AddCommGroup Y] [Module ℝ Y] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X →
    IsCompletelyMetrizableSpace Y →
    Continuous (fun p : Y × Y => p.1 + p.2) →
    Continuous (fun y : Y => -y) →
    Continuous (fun p : ℝ × Y => p.1 • p.2) →
    ∀ K : Set Y, IsClosed K → IsRealConvex K →
      ∀ φ : X → Set ↥K, IsLowerSemicontinuousMulti φ →
        (∀ x : X, (φ x).Nonempty ∧ IsClosed (φ x) ∧
          IsRealConvex ((Subtype.val : ↥K → Y) '' φ x)) →
        ∃ f : X → ↥K, Continuous f ∧ ∀ x : X, f x ∈ φ x

/-! ## Section 4: Dimension Theory, Compactness Degree, and Transfinite Dimension (Ch. 18) -/

/-- Mrówka's square dimension problem for `ind = 0` metrizable spaces
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Section 1, p. 282; Type A (ZFC)]. For every
metrizable space `X` with `ind(X) = 0` and every `n : ℕ`, does `Ind(X) ≤ n` imply
`Ind(X × X) ≤ n`? -/
def MrowkaMetricIndZeroSquareLargeInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X], MetrizableSpace X → SmallInductiveDimLe 0 X →
    ∀ n : ℕ, LargeInductiveDimLe n X → LargeInductiveDimLe n (X × X)

/-- Pol's Question 2.3: coincidence of `ind` and `Ind` for general homogeneous compacta
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Question 2.3 (?403), p. 282; Type A (ZFC)]. Does
there exist a homogeneous compact Hausdorff space `X` and `n : ℕ` with `ind(X) ≤ n` and
`¬ Ind(X) ≤ n`? -/
def PolHomogeneousCompactIndEqLargeInd : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ),
    CompactSpace X ∧ T2Space X ∧ IsHomogeneousSpace X ∧
    SmallInductiveDimLe n X ∧ ¬ LargeInductiveDimLe n X

/-- Pol's Problem 5: cell-like map of a 2-dimensional compactum onto an infinite-dimensional one
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Problem 5 (?407), p. 283; Type A (ZFC)]. Does there
exist a cell-like continuous surjection from a 2-dimensional metric compactum onto an
infinite-dimensional metric compactum? -/
def PolCellLikeMapTwoDimOntoInfiniteDim : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (f : X → Y),
    CompactSpace X ∧ MetrizableSpace X ∧ CompactSpace Y ∧ MetrizableSpace Y ∧
    CoveringDimLe 2 X ∧ (∀ n : ℕ, ¬ CoveringDimLe n Y) ∧ IsCellLikeMap f

/-- Pol's Problem 5 (4-cube case): cell-like dimension-raising map on `I⁴`
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Section 5 (?407), p. 283; Type A (ZFC)]. Does there
exist a cell-like continuous surjection from the 4-dimensional cube `[0, 1]⁴` onto an
infinite-dimensional metric compactum? -/
def PolCellLikeMapFourCubeOntoInfiniteDim : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (f : (Fin 4 → unitInterval) → Y),
    CompactSpace Y ∧ MetrizableSpace Y ∧ (∀ n : ℕ, ¬ CoveringDimLe n Y) ∧ IsCellLikeMap f

/-- Pol's Problem 5 (5-cube case): cell-like dimension-raising map on `I⁵`
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Section 5 (?407), p. 283; Type A (ZFC)]. Does there
exist a cell-like continuous surjection from the 5-dimensional cube `[0, 1]⁵` onto an
infinite-dimensional metric compactum? -/
def PolCellLikeMapFiveCubeOntoInfiniteDim : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (f : (Fin 5 → unitInterval) → Y),
    CompactSpace Y ∧ MetrizableSpace Y ∧ (∀ n : ℕ, ¬ CoveringDimLe n Y) ∧ IsCellLikeMap f

/-- Pol's Problem 5 (6-cube case): cell-like dimension-raising map on `I⁶`
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Section 5 (?407), p. 283; Type A (ZFC)]. Does there
exist a cell-like continuous surjection from the 6-dimensional cube `[0, 1]⁶` onto an
infinite-dimensional metric compactum? -/
def PolCellLikeMapSixCubeOntoInfiniteDim : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (f : (Fin 6 → unitInterval) → Y),
    CompactSpace Y ∧ MetrizableSpace Y ∧ (∀ n : ℕ, ¬ CoveringDimLe n Y) ∧ IsCellLikeMap f

/-- Pol's Question 6.1: projection decomposition of countable-dimensional sets in the Hilbert cube
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Question 6.1 (?409), p. 284; Type A (ZFC)]. Does
every countable-dimensional subset `E ⊆ [0, 1]^ℕ` admit a decomposition `E = E₀ ∪ ⋃_{j≥1} E_j`
with `dim E₀ ≤ 0`, `dim E_j ≤ 1`, and countable `j`-th coordinate projection `p_j(E_j)` for all
`j ≥ 1`? -/
def PolCountableDimHilbertCubeProjectionDecomposition : Prop :=
  ∀ E : Set (ℕ → unitInterval), IsCountableDimensional ↥E →
    ∃ (E₀ : Set (ℕ → unitInterval)) (Es : ℕ → Set (ℕ → unitInterval)),
      E = E₀ ∪ ⋃ j : ℕ, Es j ∧
      CoveringDimLe 0 ↥E₀ ∧
      ∀ j : ℕ, CoveringDimLe 1 ↥(Es j) ∧ ((fun x : ℕ → unitInterval => x j) '' Es j).Countable

/-- Pol's Problem 8: infinite-dimensional compactum whose square has no 1-dimensional subsets
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Problem 8 (?413), p. 285; Type A (ZFC)]. Does there
exist an infinite-dimensional metric compactum `X` whose square `X × X` contains no 1-dimensional
subset? -/
def PolInfiniteDimCompactumSquareNoOneDimSubsets : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ MetrizableSpace X ∧ (∀ n : ℕ, ¬ CoveringDimLe n X) ∧
    ∀ S : Set (X × X), ¬ (CoveringDimLe 1 ↥S ∧ ¬ CoveringDimLe 0 ↥S)

/-- Pol's Question 8.2: square creating a 1-dimensional subset from a space without one
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Question 8.2 (?415), p. 286; Type A (ZFC)]. Does
there exist an infinite-dimensional separable metrizable space `M` containing no 1-dimensional
subset whose square `M × M` does contain a 1-dimensional subset? -/
def PolInfiniteDimSeparableMetricNoOneDimSquareHasOneDim : Prop :=
  ∃ (M : Type) (_ : TopologicalSpace M),
    SeparableSpace M ∧ MetrizableSpace M ∧ (∀ n : ℕ, ¬ CoveringDimLe n M) ∧
    (∀ S : Set M, ¬ (CoveringDimLe 1 ↥S ∧ ¬ CoveringDimLe 0 ↥S)) ∧
    ∃ T : Set (M × M), CoveringDimLe 1 ↥T ∧ ¬ CoveringDimLe 0 ↥T

/-- Pol's Section 8 remark: finite-dimensional set in `I^∞ × I^∞` avoiding countable-dimensional
strips [van-mill-reed-1990-open-problems, Ch. 18 (Pol), Section 8, p. 286; Type A (ZFC)]. Does
there exist a finite-dimensional subset `E ⊆ I^∞ × I^∞` such that for every countable-dimensional
`C ⊆ I^∞`, the complement `E \ (C × I^∞ ∪ I^∞ × C)` has positive covering dimension? -/
def PolFiniteDimHilbertSquareAvoidingCountableDimStrips : Prop :=
  ∃ (E : Set ((ℕ → unitInterval) × (ℕ → unitInterval))) (n : ℕ),
    CoveringDimLe n ↥E ∧
    ∀ C : Set (ℕ → unitInterval), IsCountableDimensional ↥C →
      ¬ CoveringDimLe 0 ↥(E \ {p | p.1 ∈ C ∨ p.2 ∈ C})

/-- Pol's Problem 9 remark: homogeneous compacta containing all finite-dimensional cubes
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Section 9 (?416), p. 286; Type A (ZFC)]. If a
homogeneous metric compactum `X` contains a topological copy of every cube `[0, 1]^n`, must `X` be
strongly infinite-dimensional? -/
def PolHomogeneousCompactumContainingAllCubesStronglyInfDim : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X → IsHomogeneousSpace X →
    (∀ n : ℕ, ∃ e : (Fin n → unitInterval) → X, IsEmbedding e) →
    ¬ IsWeaklyInfiniteDimensional X

/-- de Groot–Nishiura compactness degree of punctured cubes `J_n`
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Problem 10 & Question 10.1 (?417–418), pp. 286–287;
Type A (ZFC)]. For `J_n = [0, 1]^{n+1} \ ({0} × (0, 1)^n)`, is the compactness degree `cmp(J_n)`
unbounded as `n → ∞`? -/
def DeGrootNishiuraCompactnessDegreeCubesUnbounded : Prop :=
  ∀ m : ℕ, ∃ n : ℕ, ¬ CompactnessDegreeLe m ↥(deGrootSpace n)

/-- de Groot's metric characterization of covering dimension [van-mill-reed-1990-open-problems,
Ch. 18 (Pol), Problem 12 & Question 12.1 (?421–422), p. 287; Type A (ZFC)]. For every metrizable
space `X` and `n : ℕ`, does `dim(X) ≤ n` hold if and only if `X` admits a compatible metric `d`
such that for every `x : X` and every `(n + 2)`-element subset `A ⊆ X \ {x}`, there are distinct
`a, b ∈ A` with `d(a, b) ≤ min_{c ∈ A} d(x, c)`? -/
def DeGrootMetricCharacterizationOfDimension : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (n : ℕ), MetrizableSpace X →
    (CoveringDimLe n X ↔
      ∃ (Y : Type) (_ : MetricSpace Y), Nonempty (X ≃ₜ Y) ∧
        ∀ (x : Y) (A : Finset Y), x ∉ A → A.card = n + 2 →
          ∃ a ∈ A, ∃ b ∈ A, a ≠ b ∧ ∀ c ∈ A, dist a b ≤ dist x c)

/-- Pol's Question 13.1: nonconstant interval function zero-dimensional on fibers
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Question 13.1 (?423), p. 288; Type A (ZFC)]. For
every continuous surjection `f : X → Y` between nondegenerate metric compacta with zero-dimensional
fibers, does there exist a nonconstant continuous `u : X → [0, 1]` whose image on every fiber is
zero-dimensional? -/
def PolZeroDimFiberMapNontrivialZeroDimRealFunction : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    Nontrivial X → CompactSpace X → MetrizableSpace X →
    CompactSpace Y → MetrizableSpace Y →
    ∀ f : X → Y, Continuous f → Surjective f →
      (∀ y : Y, CoveringDimLe 0 ↥(f ⁻¹' {y})) →
      ∃ u : X → unitInterval, Continuous u ∧ (∃ x₁ x₂ : X, u x₁ ≠ u x₂) ∧
        ∀ y : Y, CoveringDimLe 0 ↥(u '' (f ⁻¹' {y}))

/-- Buła's Question (Pol Question 13.2): interval surjection on Cantor fibers of an open map
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Question 13.2 (?424), p. 288; Type A (ZFC)]. For
every open continuous surjection `f : X → Y` between metric compacta whose fibers are all
homeomorphic to the Cantor set `ℕ → Bool`, does there exist a continuous `u : X → [0, 1]` mapping
every fiber onto `[0, 1]`? -/
def BulaOpenCantorFiberMapSurjectiveIntervalFunction : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    ∀ f : X → Y, Continuous f → IsOpenMap f → Surjective f →
      (∀ y : Y, Nonempty (↥(f ⁻¹' {y}) ≃ₜ (ℕ → Bool))) →
      ∃ u : X → unitInterval, Continuous u ∧ ∀ y : Y, u '' (f ⁻¹' {y}) = univ

/-- Pol's Question 14.1: universal compactum for transfinite small inductive dimension
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Question 14.1 (?425), p. 288; Type A (ZFC)]. For
every countable ordinal `α < ω₁`, does there exist a metric compactum `K_α` with `trind(K_α) ≤ α`
(and no strictly smaller bound) that contains topologically every metric compactum `X` with
`trind(X) ≤ α`? -/
def PolUniversalCompactumTransfiniteSmallInd : Prop :=
  ∀ α : Ordinal.{0}, α < (Ordinal.omega 1 : Ordinal.{0}) →
    ∃ (K : Type) (_ : TopologicalSpace K),
      CompactSpace K ∧ MetrizableSpace K ∧
      TransfiniteSmallIndLe α K ∧ (∀ β < α, ¬ TransfiniteSmallIndLe β K) ∧
      ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
        TransfiniteSmallIndLe α X → ∃ e : X → K, IsEmbedding e

/-- Luxemburg's conjecture (Pol Question 14.2): transfinite compactification bound
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Question 14.2 (?426), pp. 288–289; Type A (ZFC)].
Does every separable metrizable space `X` with `trind(X) = α + n` (`α` a countable limit ordinal,
`n : ℕ`) admit a metrizable compactification `Y` with `trind(Y) ≤ α + (2n + 1)`? -/
def LuxemburgTransfiniteCompactificationBound : Prop :=
  ∀ (α : Ordinal.{0}) (n : ℕ),
    α < (Ordinal.omega 1 : Ordinal.{0}) → (0 < α ∧ ∀ β < α, β + 1 < α) →
    ∀ (X : Type) [TopologicalSpace X], SeparableSpace X → MetrizableSpace X →
      TransfiniteSmallIndLe (α + (n : Ordinal.{0})) X →
      ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
        CompactSpace Y ∧ MetrizableSpace Y ∧ IsEmbedding e ∧ Dense (range e) ∧
        TransfiniteSmallIndLe (α + ((2 * n + 1 : ℕ) : Ordinal.{0})) Y

/-- Pol's Question 14.3: boundedness of transfinite small inductive dimension of fibers
[van-mill-reed-1990-open-problems, Ch. 18 (Pol), Question 14.3 (?427), p. 289; Type A (ZFC)]. If
`f : X → Y` is a continuous surjection between metric compacta whose fibers each have defined
transfinite small inductive dimension `< ω₁`, must their transfinite dimensions be bounded below
`ω₁`? -/
def PolTransfiniteFiberDimBounded : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    ∀ f : X → Y, Continuous f → Surjective f →
      (∀ y : Y, ∃ α : Ordinal.{0}, α < (Ordinal.omega 1 : Ordinal.{0}) ∧
        TransfiniteSmallIndLe α ↥(f ⁻¹' {y})) →
      ∃ γ : Ordinal.{0}, γ < (Ordinal.omega 1 : Ordinal.{0}) ∧
        ∀ y : Y, TransfiniteSmallIndLe γ ↥(f ⁻¹' {y})

/-! ## Section 5: Continuum Theory, Span, Tree-Like Curves, and Homogeneous Continua (Ch. 19–20) -/

/-- Cook–Ingram–Lelek Problem 2: periodic points of self-maps on tree-like continua
[van-mill-reed-1990-open-problems, Ch. 19 (Cook–Ingram–Lelek), Problem 2 (?429), p. 297;
Type A (ZFC)]. Does every continuous self-map of a tree-like metric continuum have a periodic
point? -/
def CookIngramLelekTreeLikePeriodicPoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsTreeLikeContinuum X →
    ∀ f : X → X, Continuous f → ∃ (x : X) (n : ℕ), 0 < n ∧ f^[n] x = x

/-- Oversteegen–Tymchatyn / Cook–Ingram–Lelek Problem 3: uncountably many disjoint planar copies of
a positive-span tree-like continuum [van-mill-reed-1990-open-problems, Ch. 19 (Cook–Ingram–Lelek),
Problem 3 (?430), p. 298; Type A (ZFC)]. Does there exist a tree-like metric continuum `M` with
positive span such that `ℝ × ℝ` contains uncountably many pairwise disjoint homeomorphic copies of
`M`? -/
def OversteegenTymchatynPositiveSpanUncountableDisjointPlane : Prop :=
  ∃ (M : Type) (_ : MetricSpace M),
    IsTreeLikeContinuum M ∧ HasContinuumPositiveSpan M ∧
    ∃ (ι : Type) (F : ι → Set (ℝ × ℝ)),
      ¬ Countable ι ∧ Pairwise (fun i j => Disjoint (F i) (F j)) ∧
      ∀ i : ι, Nonempty (↥(F i) ≃ₜ M)

/-- Cook–Ingram–Lelek Problem 5: atriodic simple-4-od-like continuum not simple-triod-like
[van-mill-reed-1990-open-problems, Ch. 19 (Cook–Ingram–Lelek), Problem 5 (?432), p. 299;
Type A (ZFC)]. Does there exist an atriodic simple-4-od-like metric continuum that is not
simple-triod-like? -/
def CookIngramLelekAtriodicSimpleFourOdNotTriodLike : Prop :=
  ∃ (X : Type) (_ : MetricSpace X),
    IsAtriodicContinuum X ∧ IsKLikeContinuum ↥simpleFourOdSet X ∧
    ¬ IsKLikeContinuum ↥simpleTriodSet X

/-- Young's variant of Cook–Ingram–Lelek Problem 5: simple-4-od-like continuum whose proper
subcontinua are arcs [van-mill-reed-1990-open-problems, Ch. 19 (Cook–Ingram–Lelek), Problem 5
discussion, p. 299; Type A (ZFC)]. Does there exist a simple-4-od-like metric continuum that is
not simple-triod-like and whose every proper nondegenerate subcontinuum is an arc? -/
def YoungProperSubcontinuaArcsSimpleFourOdNotTriodLike : Prop :=
  ∃ (X : Type) (_ : MetricSpace X),
    IsKLikeContinuum ↥simpleFourOdSet X ∧ ¬ IsKLikeContinuum ↥simpleTriodSet X ∧
    ∀ K : Set X, IsCompact K → IsConnected K → K.Nontrivial → K ≠ univ →
      Nonempty (↥K ≃ₜ unitInterval)

/-- Cook–Ingram–Lelek Problem 6 (Houston Problem 173): spans of nested simple closed curves in the
plane [van-mill-reed-1990-open-problems, Ch. 19 (Cook–Ingram–Lelek), Problem 6 (?433), p. 299;
Type A (ZFC)]. Do there exist two simple closed curves `J₁, J₂ ⊆ ℝ × ℝ` such that `J₁` lies in the
bounded complementary domain of `J₂`, yet `σ(J₁) > σ(J₂)`? -/
def CookIngramLelekNestedSimpleClosedCurvesSpan : Prop :=
  ∃ J₁ J₂ : Set (EuclideanSpace ℝ (Fin 2)),
    Nonempty (↥J₁ ≃ₜ Circle) ∧ Nonempty (↥J₂ ≃ₜ Circle) ∧
    (∃ (U B : Set (EuclideanSpace ℝ (Fin 2))), IsOpen U ∧ IsConnected U ∧ IsCompact B ∧
      U ⊆ J₂ᶜ ∧ U ⊆ B ∧
      (∀ W : Set (EuclideanSpace ℝ (Fin 2)), IsConnected W → U ⊆ W → W ⊆ J₂ᶜ → W = U) ∧ J₁ ⊆ U) ∧
    ∃ ε : ℝ, 0 < ε ∧ HasContinuumSpanGe (X := ↥J₁) ε ∧ ¬ HasContinuumSpanGe (X := ↥J₂) ε

/-- Cook–Ingram–Lelek Problem 7: equality of span and symmetric span for plane continua
[van-mill-reed-1990-open-problems, Ch. 19 (Cook–Ingram–Lelek), Problem 7 (?434), p. 299;
Type A (ZFC)]. For every continuum `M` in the Euclidean plane, does its span `σ(M)` equal its
symmetric span `s(M)`? -/
def CookIngramLelekPlaneContinuumSpanEqualsSymmetricSpan : Prop :=
  ∀ K : Set (EuclideanSpace ℝ (Fin 2)), IsMetricContinuum ↥K →
    ∀ ε : ℝ, 0 < ε → HasContinuumSpanGe (X := ↥K) ε →
      ∀ δ : ℝ, 0 < δ → δ < ε → HasContinuumSymmetricSpanGe (X := ↥K) δ

/-- Cook–Ingram–Lelek Problem 10: tree-like continuum with no chainable monotone image of a
subcontinuum [van-mill-reed-1990-open-problems, Ch. 19 (Cook–Ingram–Lelek), Problem 10 (?437),
p. 300; Type A (ZFC)]. Does there exist a tree-like metric continuum `M` such that no monotone
continuous image of any nondegenerate subcontinuum of `M` is chainable? -/
def CookIngramLelekTreeLikeNoChainableMonotoneSubcontinuumImage : Prop :=
  ∃ (M : Type) (_ : TopologicalSpace M),
    IsTreeLikeContinuum M ∧
    ∀ K : Set M, IsCompact K → IsConnected K → K.Nontrivial →
      ∀ (Y : Type) [MetricSpace Y] (f : ↥K → Y), IsMonotoneMap f → ¬ IsChainableContinuum Y

/-- Lelek's Problem 11 (Houston Problem 83): `σ(X) ≤ 2 σ*(X)` for connected metric spaces
[van-mill-reed-1990-open-problems, Ch. 19 (Cook–Ingram–Lelek), Problem 11 (?438), p. 300;
Type A (ZFC)]. Does every connected metric space `X` satisfy `σ(X) ≤ 2 σ*(X)`? -/
def LelekSpanAtMostTwiceSurjectiveSpan : Prop :=
  ∀ (X : Type) [MetricSpace X], ConnectedSpace X →
    ∀ ε : ℝ, 0 < ε →
      (∃ Z : Set (X × X), IsConnected Z ∧ Z.Nonempty ∧
        Prod.fst '' Z = Prod.snd '' Z ∧ ∀ p ∈ Z, ε ≤ dist p.1 p.2) →
      ∀ δ : ℝ, 0 < δ → δ < ε / 2 →
        ∃ W : Set (X × X), IsConnected W ∧ W.Nonempty ∧
          Prod.fst '' W = univ ∧ Prod.snd '' W = univ ∧ ∀ p ∈ W, δ ≤ dist p.1 p.2

/-- Rogers Question 4: fixed-point property for homeomorphisms of planar tree-like continua
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 4 (?442), p. 306; Type A (ZFC)]. Does
every planar tree-like metric continuum have the fixed-point property for self-homeomorphisms? -/
def RogersPlanarTreeLikeHomeoFPP : Prop :=
  ∀ K : Set (ℝ × ℝ), IsTreeLikeContinuum ↥K → HasFixedPointPropertyForHomeos ↥K

/-- Rogers Question 5: tree-like improvement of the Bell–Sieklucki theorem
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 5 (?443), p. 306; Type A (ZFC)]. If
`K ⊆ ℝ × ℝ` is a nonseparating plane continuum admitting a fixed-point-free continuous map
`f : K → K`, must the boundary `frontier K` contain an `f`-invariant indecomposable tree-like
subcontinuum? -/
def RogersBellSiekluckiTreeLikeBoundary : Prop :=
  ∀ K : Set (ℝ × ℝ), IsNonseparatingPlaneContinuum K →
    ∀ f : ↥K → ↥K, Continuous f → (∀ x : ↥K, f x ≠ x) →
      ∃ L : Set ↥K,
        IsCompact L ∧ IsConnected L ∧ L.Nontrivial ∧
        (Subtype.val : ↥K → ℝ × ℝ) '' L ⊆ frontier K ∧
        f '' L ⊆ L ∧ IsIndecomposableContinuum ↥L ∧ IsTreeLikeContinuum ↥L

/-- Rogers Question 7: fixed-point property for hereditarily indecomposable tree-like continua
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 7 (?445), p. 306; Type A (ZFC)]. Does
every hereditarily indecomposable tree-like metric continuum have the fixed-point property? -/
def RogersHereditarilyIndecomposableTreeLikeFPP : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsTreeLikeContinuum X → IsHereditarilyIndecomposable X → HasFixedPointProperty X

/-- Rogers Question 8: fixed-point property for `C(X)` of tree-like continua
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 8 (?446), p. 307; Type A (ZFC)]. If
`X` is a tree-like metric continuum, must its subcontinuum hyperspace `C(X)` have the fixed-point
property? -/
def RogersTreeLikeSubcontinuaHyperspaceFPP : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsTreeLikeContinuum X → HasFixedPointProperty (SubcontinuaHyperspace X)

/-- Rogers Question 9 (tree-like case): fixed-point property for `2^X` of tree-like continua
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 9 (?447), p. 307; Type A (ZFC)]. If
`X` is a tree-like metric continuum, must its Vietoris hyperspace `2^X` have the fixed-point
property? -/
def RogersTreeLikeVietorisHyperspaceFPP : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsTreeLikeContinuum X → HasFixedPointProperty (VietorisHyperspace X)

/-- Rogers Question 11: span zero for hereditarily equivalent continua
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 11 (?449), p. 307; Type A (ZFC)]. Does
every hereditarily equivalent metric continuum have span zero? -/
def RogersHereditarilyEquivalentSpanZero : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsMetricContinuum X → IsHereditarilyEquivalent X → HasContinuumSpanZero X

/-- Rogers Question 12: fixed-point property for hereditarily equivalent continua
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 12 (?450), p. 307; Type A (ZFC)]. Does
every hereditarily equivalent metric continuum have the fixed-point property? -/
def RogersHereditarilyEquivalentFPP : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsHereditarilyEquivalent X → HasFixedPointProperty X

/-- Rogers Question 15: Type 2 curves as Cantor-set bundles over the Menger universal curve
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 15 (?453), p. 308; Type A (ZFC)]. Is
every Type 2 curve (aposyndetic, homogeneous, non-locally-connected 1-dimensional metric continuum)
the total space of a locally trivial fiber bundle over the Menger universal curve with Cantor-set
fibers? -/
def RogersTypeTwoCurveCantorBundleOverMenger : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsTypeTwoCurve X →
    ∃ π : X → ↥mengerCurveSet, Continuous π ∧ Surjective π ∧
      ∀ y : ↥mengerCurveSet, ∃ U : Set ↥mengerCurveSet, IsOpen U ∧ y ∈ U ∧
        ∃ h : ↥(π ⁻¹' U) ≃ₜ ↥U × (ℕ → Bool), ∀ x : ↥(π ⁻¹' U), (h x).1.val = π x.val

/-- Rogers Question 16 (part 1): Type 2 curves as inverse limits of Menger universal curves
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 16 (?454), p. 308; Type A (ZFC)]. Is
every Type 2 curve homeomorphic to the inverse limit of a sequence of copies of the Menger
universal curve with continuous surjective bonding maps? -/
def RogersTypeTwoCurveInverseLimitMenger : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsTypeTwoCurve X →
    ∃ f : ℕ → ↥mengerCurveSet → ↥mengerCurveSet,
      (∀ n : ℕ, Continuous (f n) ∧ Surjective (f n)) ∧
      Nonempty (X ≃ₜ {x : ℕ → ↥mengerCurveSet // ∀ n : ℕ, f n (x (n + 1)) = x n})

/-- Rogers Question 16 (part 3): Type 2 curves as inverse limits of Menger curves via covering maps
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 16 (?454), p. 308; Type A (ZFC)]. Is
every Type 2 curve homeomorphic to the inverse limit of a sequence of Menger universal curves with
covering maps as bonding maps? -/
def RogersTypeTwoCurveInverseLimitMengerCoverings : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsTypeTwoCurve X →
    ∃ f : ℕ → ↥mengerCurveSet → ↥mengerCurveSet,
      (∀ n : ℕ, IsCoveringMap (f n)) ∧
      Nonempty (X ≃ₜ {x : ℕ → ↥mengerCurveSet // ∀ n : ℕ, f n (x (n + 1)) = x n})

/-- Rogers Question 17: presence of arcs in Type 2 curves [van-mill-reed-1990-open-problems,
Ch. 20 (Rogers), Question 17 (?455), p. 308; Type A (ZFC)]. Does every Type 2 curve contain an
embedded arc? -/
def RogersTypeTwoCurveContainsArc : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsTypeTwoCurve X →
    ∃ e : unitInterval → X, IsEmbedding e

/-- Rogers Question 18: retraction of Type 2 curves onto solenoids
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 18 (?456), p. 308; Type A (ZFC)].
Does every Type 2 curve admit a continuous retraction onto some solenoid? -/
def RogersTypeTwoCurveRetractsOntoSolenoid : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsTypeTwoCurve X →
    ∃ (m : ℕ → ℕ), (∀ k : ℕ, 2 ≤ m k) ∧
      ∃ (i : SolenoidSpace m → X) (r : X → SolenoidSpace m),
        IsEmbedding i ∧ Continuous r ∧ ∀ s : SolenoidSpace m, r (i s) = s

/-- Rogers Question 22: solenoid decomposition of homogeneous indecomposable curves with essential
map to `S¹` [van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 22 (?460), p. 309;
Type A (ZFC)]. If `X` is a homogeneous indecomposable metric curve admitting a non-nullhomotopic
continuous map onto `S¹` (i.e., nontrivial first Čech cohomology) and `X` is not a solenoid, must
`X` admit a continuous decomposition into tree-like homogeneous curves whose quotient is a
solenoid? -/
def RogersHomogeneousIndecomposableCurveSolenoidDecomposition : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → CoveringDimLe 1 X → ¬ CoveringDimLe 0 X →
    IsHomogeneousSpace X → IsIndecomposableContinuum X →
    (∃ g : X → Circle, Continuous g ∧
      ¬ ∃ (c : Circle) (H : X × unitInterval → Circle), Continuous H ∧
        (∀ x, H (x, 0) = g x) ∧ (∀ x, H (x, 1) = c)) →
    (¬ ∃ m : ℕ → ℕ, (∀ k : ℕ, 2 ≤ m k) ∧ Nonempty (X ≃ₜ SolenoidSpace m)) →
    ∃ (m : ℕ → ℕ) (π : X → SolenoidSpace m),
      (∀ k : ℕ, 2 ≤ m k) ∧ IsContinuousDecomposition π ∧
      ∀ y : SolenoidSpace m,
        IsTreeLikeContinuum ↥(π ⁻¹' {y}) ∧ IsHomogeneousSpace ↥(π ⁻¹' {y})

/-- Rogers Question 24: weak chainability of tree-like homogeneous curves
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 24 (?462), p. 309; Type A (ZFC)]. Is
every tree-like homogeneous metric continuum weakly chainable? -/
def RogersTreeLikeHomogeneousWeaklyChainable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsTreeLikeContinuum X → IsHomogeneousSpace X → IsWeaklyChainableContinuum X

/-- Rogers Question 25: span zero for tree-like homogeneous curves
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 25 (?463), p. 309; Type A (ZFC)].
Does every tree-like homogeneous metric continuum have span zero? -/
def RogersTreeLikeHomogeneousSpanZero : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsTreeLikeContinuum X → IsHomogeneousSpace X → HasContinuumSpanZero X

/-- Rogers Question 27: aposyndesis of higher-dimensional decomposable homogeneous continua
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 27 (?465), p. 309; Type A (ZFC)]. Is
every decomposable homogeneous metric continuum of covering dimension greater than `1` aposyndetic?
-/
def RogersDecomposableHomogeneousDimGtOneAposyndetic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsDecomposableContinuum X → IsHomogeneousSpace X →
    ¬ CoveringDimLe 1 X → IsAposyndeticContinuum X

/-- Rogers Question 28: hereditary indecomposability of Jones aposyndetic decomposition elements
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 28 (?466), p. 309; Type A (ZFC)]. For
every decomposable, non-aposyndetic homogeneous metric continuum `X`, must every element `L_x` of
its Jones aposyndetic decomposition be hereditarily indecomposable? -/
def RogersJonesDecompositionElementsHereditarilyIndecomposable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsDecomposableContinuum X → IsHomogeneousSpace X →
    ¬ IsAposyndeticContinuum X →
    ∀ x : X,
      let L : Set X :=
        {y : X | ¬ ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ y ∉ K ∧ x ∈ interior K}
      IsHereditarilyIndecomposable ↥L

/-- Rogers Question 29 (part 1): can the Jones aposyndetic decomposition raise covering dimension?
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 29 (?467), p. 309; Type A (ZFC)]. Does
there exist a decomposable homogeneous metric continuum `X` of finite dimension `n` whose Jones
aposyndetic decomposition quotient `Y` has `dim(Y) > n`? -/
def RogersJonesDecompositionRaisesDim : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (π : X → Y) (n : ℕ),
    IsMetricContinuum X ∧ IsDecomposableContinuum X ∧ IsHomogeneousSpace X ∧
    IsMetricContinuum Y ∧ IsContinuousDecomposition π ∧
    (∀ x y : X, π x = π y ↔
      ¬ ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ y ∉ K ∧ x ∈ interior K) ∧
    CoveringDimLe n X ∧ ¬ CoveringDimLe n Y

/-- Rogers Question 29 (part 2): can the Jones aposyndetic decomposition lower covering dimension?
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 29 (?467), p. 309; Type A (ZFC)]. Does
there exist a decomposable homogeneous metric continuum `X` whose Jones aposyndetic decomposition
quotient `Y` satisfies `dim(Y) ≤ n` while `¬ dim(X) ≤ n`? -/
def RogersJonesDecompositionLowersDim : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (π : X → Y) (n : ℕ),
    IsMetricContinuum X ∧ IsDecomposableContinuum X ∧ IsHomogeneousSpace X ∧
    IsMetricContinuum Y ∧ IsContinuousDecomposition π ∧
    (∀ x y : X, π x = π y ↔
      ¬ ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ y ∉ K ∧ x ∈ interior K) ∧
    CoveringDimLe n Y ∧ ¬ CoveringDimLe n X

/-- Rogers Question 33: continuous decomposition of the plane into nonseparating continua
[van-mill-reed-1990-open-problems, Ch. 20 (Rogers), Question 33 (?471), p. 310; Type A (ZFC)]. If
`π : ℝ × ℝ → Y` is a continuous decomposition of the plane whose fibers are nondegenerate
nonseparating plane continua, must some fiber be hereditarily indecomposable? -/
def RogersContinuousPlaneDecompositionHereditarilyIndecomposable : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] (π : ℝ × ℝ → Y),
    IsContinuousDecomposition π →
    (∀ y : Y, IsNonseparatingPlaneContinuum (π ⁻¹' {y}) ∧ (π ⁻¹' {y}).Nontrivial) →
    ∃ y : Y, IsHereditarilyIndecomposable ↥(π ⁻¹' {y})

/-- Rogers, Question 35 (OPIT I, Ch. 20, p. 310). Is the homeomorphism group of the pseudo-arc
infinite-dimensional? -/
def RogersPseudoArcHomeoGroupInfiniteDimensional : Prop :=
  ∀ n : ℕ, ¬ CoveringDimLe n (HomeoGroup TopologyByExample.PseudoArcConstruction.Space)

/-! ## Section 6: Topological Groups, Ultrafilter Compactness, and Fields (Ch. 21) -/

/-- Comfort's Question 1A.6: does equality of Comfort preorders imply closed embedding into
`q`-compact groups? [van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1A.6 (?480),
p. 318; Type B (Conditional)]. Does `≤_{C,S} = ≤_{C,G}` on `ω*` imply that for every `q ∈ ω*`,
every `q`-compact Tychonoff space embeds as a closed subspace of a `q`-compact Hausdorff group? -/
def ComfortSpaceOrderEqGroupOrderImpliesClosedEmbedding : Prop :=
  (∀ p q : BetaNatRemainder, ComfortGroupLe p q → ComfortSpaceLe p q) →
    ∀ (q : BetaNatRemainder) (X : Type) [TopologicalSpace X], T35Space X → IsPCompact q X →
      ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
        IsTopologicalGroup G ∧ T2Space G ∧ IsPCompact q G ∧ ∃ f : X → G, IsClosedEmbedding f

/-- García-Ferreira / Comfort Question 1A.7: equivalence of minimality in Comfort preorders
[van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1A.7 (?481), p. 319; Type A (ZFC)].
For every `p ∈ ω*`, are `≤_{C,S}`-minimality, `≤_{C,G}`-minimality, and `=_{C,S}`-equivalence to a
`≤_{RK}`-minimal ultrafilter equivalent? -/
def GarciaFerreiraMinimalComfortOrderEquivalence : Prop :=
  ∀ p : BetaNatRemainder,
    let minCS : Prop := ∀ r : BetaNatRemainder, ComfortSpaceLe r p → ComfortSpaceLe p r
    let minCG : Prop := ∀ r : BetaNatRemainder, ComfortGroupLe r p → ComfortGroupLe p r
    let eqRKMin : Prop := ∃ q : BetaNatRemainder,
      ComfortSpaceLe p q ∧ ComfortSpaceLe q p ∧
      ∀ r : BetaNatRemainder, IsRudinKeislerBelow r.val q.val → IsRudinKeislerBelow q.val r.val
    (minCS ↔ minCG) ∧ (minCG ↔ eqRKMin)

/-- García-Ferreira / Comfort Question 1A.8: Martin's Axiom and downward-directedness of `≤_{C,G}`
[van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1A.8 (?482), p. 319;
Type C (Consistency)]. Does Martin's Axiom imply that `ω*` is not downward directed under the
Comfort group preorder `≤_{C,G}`? The source asks this under MA; the statement here drops that
hypothesis, so a proof from it shows the statement consistent. -/
def GarciaFerreiraMaNotDownwardDirectedGroupOrder : Prop :=
  ¬ ∀ p q : BetaNatRemainder, ∃ r : BetaNatRemainder, ComfortGroupLe r p ∧ ComfortGroupLe r q

/-- Comfort's Question 1A.10(a): closed embedding of `ω ∪ {p}` into a `p`-sequential group
[van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1A.10(a) (?484), p. 320;
Type A (ZFC)]. For every `p ∈ ω*`, does `ω ∪ {p}` (as a subspace of `βℕ`) embed as a closed
subspace of some `p`-sequential Hausdorff topological group? -/
def ComfortOmegaUnionPEmbedsClosedInPSequentialGroup : Prop :=
  ∀ p : BetaNatRemainder,
    let S : Set (Ultrafilter ℕ) := {U | U = p.val ∨ ∃ n : ℕ, U = pure n}
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ IsPSequential p G ∧
      ∃ f : ↥S → G, IsClosedEmbedding f

/-- Comfort's Question 1A.10(b): closed embedding of `p`-sequential spaces in `p`-sequential groups
[van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1A.10(b) (?484), p. 320;
Type A (ZFC)]. For every `p ∈ ω*`, does every `p`-sequential Tychonoff space embed as a closed
subspace of some `p`-sequential Hausdorff topological group? -/
def ComfortEveryPSequentialSpaceEmbedsClosedInPSequentialGroup : Prop :=
  ∀ (p : BetaNatRemainder) (X : Type) [TopologicalSpace X], T35Space X → IsPSequential p X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ IsPSequential p G ∧
      ∃ f : X → G, IsClosedEmbedding f

/-- Comfort's Question 1A.11: does `≤_{GF,S} = ≤_{GF,G}` imply closed embedding of `ω ∪ {p}`?
[van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1A.11 (?485), p. 320;
Type B (Conditional)]. Does equality of the `p`-sequential space and group preorders on `ω*` imply
that for every `p ∈ ω*`, `ω ∪ {p}` embeds as a closed subspace of a `p`-sequential Hausdorff group?
-/
def ComfortSequentialOrderEqImpliesOmegaUnionPEmbedding : Prop :=
  (∀ p q : BetaNatRemainder, SequentialGroupLe p q → SequentialSpaceLe p q) →
    ∀ p : BetaNatRemainder,
      let S : Set (Ultrafilter ℕ) := {U | U = p.val ∨ ∃ n : ℕ, U = pure n}
      ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
        IsTopologicalGroup G ∧ T2Space G ∧ IsPSequential p G ∧
        ∃ f : ↥S → G, IsClosedEmbedding f

/-- Comfort's Question 1A.13(a): `p`-sequentiality of countably tight homogeneous spaces
[van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1A.13(a) (?487), p. 320;
Type A (ZFC)]. Must every homogeneous Tychonoff space of countable tightness be `p`-sequential for
some `p ∈ ω*`? -/
def ComfortHomogeneousCountablyTightIsPSequential : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsHomogeneousSpace X → CountablyTightSpace X →
    ∃ p : BetaNatRemainder, IsPSequential p X

/-- Comfort's Question 1A.13(b): `p`-sequentiality of countably tight compact homogeneous spaces
[van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1A.13(b) (?487), p. 320;
Type A (ZFC)]. Must every compact Hausdorff homogeneous space of countable tightness be
`p`-sequential for some `p ∈ ω*`? -/
def ComfortCompactHomogeneousCountablyTightIsPSequential : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → IsHomogeneousSpace X → CountablyTightSpace X →
    ∃ p : BetaNatRemainder, IsPSequential p X

/-- Comfort's Question 1A.16(a): finite productivity of `p`-sequential topological groups
[van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1A.16 (?490), p. 322;
Type C (Consistency)]. Is it consistent with ZFC that there exists `p ∈ ω*` for which the product
of any two `p`-sequential Hausdorff topological groups is `p`-sequential? -/
def ComfortPSequentialGroupsClosedUnderFiniteProducts : Prop :=
  ∃ p : BetaNatRemainder, ∀ (G H : Type) [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsPSequential p G →
    IsTopologicalGroup H → T2Space H → IsPSequential p H →
    IsPSequential p (G × H)

/-- Comfort's Question 1A.16(b): countable productivity of `p`-sequential topological groups
[van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1A.16 (?490), p. 322;
Type C (Consistency)]. Is it consistent with ZFC that there exists `p ∈ ω*` for which every
countable product of `p`-sequential Hausdorff topological groups is `p`-sequential? -/
def ComfortPSequentialGroupsClosedUnderCountableProducts : Prop :=
  ∃ p : BetaNatRemainder, ∀ (G : ℕ → Type) [∀ n, Group (G n)] [∀ n, TopologicalSpace (G n)],
    (∀ n, IsTopologicalGroup (G n) ∧ T2Space (G n) ∧ IsPSequential p (G n)) →
    IsPSequential p (∀ n : ℕ, G n)

/-- Arhangel'skii / Comfort Question 1B.1(b): closed embedding of every Lindelöf space in a
Lindelöf group [van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1B.1(b) (?491),
p. 323; Type A (ZFC)]. Does every Lindelöf Tychonoff space embed as a closed subspace of some
Lindelöf Hausdorff topological group? -/
def ArhangelskiiEveryLindelofClosedInLindelofGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → LindelofSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ LindelofSpace G ∧
      ∃ f : X → G, IsClosedEmbedding f

/-- Comfort's Question 1B.4(a): countably compact homogeneous space with non-CC square in ZFC
[van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1B.4(a) (?494), p. 323;
Type A (ZFC)]. Does there exist in ZFC a countably compact homogeneous Tychonoff space `X` whose
square `X × X` is not countably compact? -/
def ComfortCountablyCompactHomogeneousNonCCSquareZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ IsHomogeneousSpace X ∧ CountablyCompactSpace X ∧
    ¬ CountablyCompactSpace (X × X)

/-- Comfort's Question 1B.4(b): countably compact homogeneous space with non-pseudocompact square
in ZFC [van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1B.4(b) (?494), p. 323;
Type A (ZFC)]. Does there exist in ZFC a countably compact homogeneous Tychonoff space `X` whose
square `X × X` is not pseudocompact? -/
def ComfortCountablyCompactHomogeneousNonPseudocompactSquareZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ IsHomogeneousSpace X ∧ CountablyCompactSpace X ∧
    ¬ PseudocompactSpace (X × X)

/-- Comfort's Question 1B.7: cellularity bound `c(G) ≤ ℵ₁` for Lindelöf topological groups
[van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1B.7 (?497), p. 325;
Type C (Consistency)]. Does every Lindelöf Hausdorff topological group `G` satisfy `c(G) ≤ ℵ₁`? -/
def ComfortLindelofGroupCellularityLeAlephOne : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → LindelofSpace G → topCellularity G ≤ ℵ₁

/-- Comfort–van Mill Question 1B.8 (part 1): existence of some space with a free
`(CCAG, CCAG)`-group [van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1B.8 (?498),
p. 325; Type A (ZFC)]. Does there exist a nonempty Tychonoff space `X` admitting a free
`(CCAG, CCAG)`-group over `X`? -/
def ComfortVanMillFreeCountablyCompactAbelianGroupSomeSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ T35Space X ∧
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G) (i : X → G),
      IsFreeCCAGOver X G i

/-- Comfort–van Mill Question 1B.8 (part 2): every nonempty Tychonoff space admits a free
`(CCAG, CCAG)`-group [van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1B.8 (?498),
p. 325; Type A (ZFC)]. Does every nonempty Tychonoff space `X` admit a free `(CCAG, CCAG)`-group
over `X`? -/
def ComfortVanMillFreeCountablyCompactAbelianGroupAllSpaces : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X → T35Space X →
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G) (i : X → G),
      IsFreeCCAGOver X G i

/-- Comfort–van Mill Question 1B.9: closed embedding into a free `(CCAG, CCAG)`-group
[van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 1B.9 (?499), p. 325; Type A (ZFC)].
Does every countably compact Tychonoff space `X` admit a free `(CCAG, CCAG)`-group `G` over `X` in
which `X` embeds as a closed subspace? -/
def ComfortVanMillFreeCountablyCompactAbelianGroupClosed : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → CountablyCompactSpace X →
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G) (i : X → G),
      IsFreeCCAGOver X G i ∧ IsClosedEmbedding i

/-- Comfort's Question 2A.1(b): precompact abelian torsion group of size `2^{<α}` with no proper
dense subgroup [van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 2A.1(b) (?500),
p. 327; Type C (Consistency)]. For every uncountable limit cardinal `α`, does there exist a
precompact Hausdorff abelian torsion group `G` with `w(G) = |G| = 2^{<α}` and no proper dense
subgroup? -/
def ComfortPrecompactAbelianTorsionNoProperDenseSubgroupTwoLtAlpha : Prop :=
  ∀ α : Cardinal.{0}, ℵ₀ < α → (∀ κ : Cardinal.{0}, κ < α → Order.succ κ < α) →
    let twoLtAlpha : Cardinal.{0} :=
      sSup {μ : Cardinal.{0} | ∃ κ : Cardinal.{0}, κ < α ∧ μ = (2 : Cardinal.{0}) ^ κ}
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsPrecompactGroup G ∧ T2Space G ∧
      (∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) ∧
      topWeight G = twoLtAlpha ∧ #G = twoLtAlpha ∧
      ∀ H : Subgroup G, Dense (H : Set G) → (H : Set G) = univ

/-- Comfort–Robertson Question 2B.3: pseudocompact density formula `d_P(K) = (log w(K))^ω` in ZFC
[van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 2B.3 (?503), p. 328;
Type C (Consistency)]. Is it a theorem of ZFC that for every infinite compact Hausdorff group `K`,
the least cardinality `d_P(K)` of a dense pseudocompact subgroup equals `(log w(K))^ℵ₀`? -/
def ComfortRobertsonPseudocompactDensityFormulaZfc : Prop :=
  ∀ (K : Type) [Group K] [TopologicalSpace K],
    IsTopologicalGroup K → T2Space K → CompactSpace K → Infinite K →
    let dP : Cardinal.{0} :=
      sInf {κ : Cardinal.{0} | ∃ G : Subgroup K,
        Dense (G : Set K) ∧ PseudocompactSpace (G : Set K) ∧ #(G : Set K) = κ}
    let logW : Cardinal.{0} :=
      sInf {κ : Cardinal.{0} | topWeight K ≤ (2 : Cardinal.{0}) ^ κ}
    dP = logW ^ (ℵ₀ : Cardinal.{0})

/-- Comfort's Question 2B.4 (extension variant): containing a dense pseudocompact subgroup inside a
dense countably compact subgroup of the same size [van-mill-reed-1990-open-problems, Ch. 21
(Comfort), Question 2B.4 (?504), p. 328; Type A (ZFC)]. If `G` is a dense pseudocompact subgroup of
a compact Hausdorff group `K`, must `K` contain a dense countably compact subgroup `C ⊇ G` with
`#C ≤ #G`? -/
def ComfortDensePseudocompactContainedInDenseCCSubgroup : Prop :=
  ∀ (K : Type) [Group K] [TopologicalSpace K],
    IsTopologicalGroup K → T2Space K → CompactSpace K →
    ∀ G : Subgroup K, Dense (G : Set K) → PseudocompactSpace (G : Set K) →
      ∃ C : Subgroup K, G ≤ C ∧ Dense (C : Set K) ∧
        CountablyCompactSpace (C : Set K) ∧ #(C : Set K) ≤ #(G : Set K)

/-- Tkachenko / Comfort Question 3C.1: countably compact topology on the free abelian group on `𝔠`
generators in ZFC [van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 3C.1 (?508),
p. 330; Type C (Consistency)]. Does the free abelian group on `𝔠`-many generators admit a countably
compact Hausdorff topological group topology in ZFC? -/
def TkachenkoFreeAbelianContinuumCountablyCompactZfc : Prop :=
  ∀ (G : Type) [CommGroup G] (ι : ℝ → G), IsFreeAbelianGroupOn ℝ G ι →
    ∃ t : TopologicalSpace G,
      @IsTopologicalGroup G t _ ∧ @T2Space G t ∧ @CountablyCompactSpace G t

/-- Tkachenko / Comfort Question 3H.1 (general `α`): density of compact images of `σ`-compact
groups of weight `≤ 2^α` [van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 3H.1 (?518),
p. 333; Type A (ZFC)]. If `α` is an infinite cardinal and a compact Hausdorff space `X` of weight
`≤ 2^α` is a continuous image of a `σ`-compact Hausdorff topological group, must `d(X) ≤ α`? -/
def TkachenkoCompactImageSigmaCompactGroupWeightTwoPowAlpha : Prop :=
  ∀ (α : Cardinal.{0}) (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G],
    ℵ₀ ≤ α → CompactSpace X → T2Space X → topWeight X ≤ (2 : Cardinal.{0}) ^ α →
    IsTopologicalGroup G → T2Space G → IsSigmaCompactSpace G →
    (∃ f : G → X, Continuous f ∧ Surjective f) → topDensity X ≤ α

/-- Tkachenko / Comfort Question 3H.1 (`w(X) ≤ α⁺` case): density of compact images of `σ`-compact
groups of weight `≤ α⁺` [van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 3H.1 (?518),
p. 333; Type A (ZFC)]. If `α` is an infinite cardinal and a compact Hausdorff space `X` of weight
`≤ α⁺` is a continuous image of a `σ`-compact Hausdorff topological group, must `d(X) ≤ α`? -/
def TkachenkoCompactImageSigmaCompactGroupWeightAlphaPlus : Prop :=
  ∀ (α : Cardinal.{0}) (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G],
    ℵ₀ ≤ α → CompactSpace X → T2Space X → topWeight X ≤ Order.succ α →
    IsTopologicalGroup G → T2Space G → IsSigmaCompactSpace G →
    (∃ f : G → X, Continuous f ∧ Surjective f) → topDensity X ≤ α

/-- Shakhmatov / Comfort Question 3I.2: posets of group topologies on free vs. free abelian groups
[van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Question 3I.2 (?520), p. 335; Type A (ZFC)].
For every index set `I` of cardinality at least `2`, are the posets of Hausdorff group topologies
on the free group `F(I)` and the free abelian group `FA(I)` non-isomorphic? -/
def ShakhmatovFreeGroupVsFreeAbelianTopologyPoset : Prop :=
  ∀ (I F FA : Type) [Group F] [CommGroup FA] (ι₁ : I → F) (ι₂ : I → FA),
    Nontrivial I → IsFreeGroupOn I F ι₁ → IsFreeAbelianGroupOn I FA ι₂ →
    ¬ ∃ e : {t : TopologicalSpace F // @IsTopologicalGroup F t _ ∧ @T2Space F t} ≃
        {t : TopologicalSpace FA // @IsTopologicalGroup FA t _ ∧ @T2Space FA t},
      ∀ t₁ t₂, t₁.val ≤ t₂.val ↔ (e t₁).val ≤ (e t₂).val

/-- Kowalsky / Comfort Questions 3M.1 & 3M.2: local boundedness of minimal Hausdorff field
topologies [van-mill-reed-1990-open-problems, Ch. 21 (Comfort), Questions 3M.1–3M.2 (?524–525),
p. 337; Type A (ZFC)]. Must every minimal nondiscrete Hausdorff field topology on a commutative
field `K` be locally bounded? -/
def KowalskyMinimalFieldTopologyLocallyBounded : Prop :=
  ∀ (K : Type) [Field K] [t : TopologicalSpace K],
    IsTopologicalField K → ¬ DiscreteTopology K →
    (∀ t' : TopologicalSpace K, t ≤ t' → @IsTopologicalField K _ t' → t' = t) →
    ∃ B : Set K, IsOpen B ∧ (0 : K) ∈ B ∧
      ∀ U : Set K, IsOpen U → (0 : K) ∈ U →
        ∃ V : Set K, IsOpen V ∧ (0 : K) ∈ V ∧ ∀ v ∈ V, ∀ b ∈ B, v * b ∈ U

/-! ## Section 7: Non-Hausdorff Domain Theory and Patch Topologies (Ch. 22) -/

/-- Lawson–Mislove Problem 532 (part 1): function spaces from core-compact spaces into continuous
L-domains [van-mill-reed-1990-open-problems, Ch. 22 (Lawson–Mislove), Problem 532, p. 359;
Type A (ZFC)]. If `X` is a core-compact space and `P` is a continuous L-domain with its Scott
topology, must the pointwise-ordered function space `[X → P]` be a continuous DCPO? -/
def LawsonMisloveFunctionSpaceCoreCompactIntoLDomain : Prop :=
  ∀ (X P : Type) [TopologicalSpace X] [PartialOrder P] (tP : TopologicalSpace P),
    IsCoreCompactSpace X → IsContinuousLDomain P → IsScottTopology tP →
    IsContinuousDCPO {f : X → P // @Continuous X P _ tP f}

/-- Lawson–Mislove Problem 532 (part 2): compact core-compact test spaces for continuous `[X → P]`
[van-mill-reed-1990-open-problems, Ch. 22 (Lawson–Mislove), Problem 532, p. 359; Type A (ZFC)].
If `P` is a DCPO with Scott topology `tP` such that `[X → P]` is a continuous DCPO for every
compact core-compact space `X`, must `[X → P]` be a continuous DCPO for every core-compact space
`X`? -/
def LawsonMisloveCompactCoreCompactSameLDomainClass : Prop :=
  ∀ (P : Type) [PartialOrder P] (tP : TopologicalSpace P),
    IsDCPO P → IsScottTopology tP →
    (∀ (X : Type) [TopologicalSpace X], CompactSpace X → IsCoreCompactSpace X →
      IsContinuousDCPO {f : X → P // @Continuous X P _ tP f}) →
    ∀ (X : Type) [TopologicalSpace X], IsCoreCompactSpace X →
      IsContinuousDCPO {f : X → P // @Continuous X P _ tP f}

/-- Jung's FS = RB problem (Lawson–Mislove Problem 537): finitely separated vs. finitely continuous
DCPOs [van-mill-reed-1990-open-problems, Ch. 22 (Lawson–Mislove), Problem 537, p. 363;
Type A (ZFC)]. Is every finitely separated DCPO (FS-domain) finitely continuous (bifinite / RB)? -/
def JungFinitelySeparatedEqualsFinitelyContinuous : Prop :=
  ∀ (P : Type) [PartialOrder P], IsFinitelySeparatedDCPO P → IsFinitelyContinuousDCPO P

/-- Lawson–Mislove Problems 538–539: maximal Cartesian closed dichotomy for countably based
continuous DCPOs with least element [van-mill-reed-1990-open-problems, Ch. 22 (Lawson–Mislove),
Problems 538–539, p. 364; Type A (ZFC)]. If `P` is a countably based continuous DCPO with least
element such that `[P → P]` is a continuous DCPO, must `P` be either finitely separated or a
continuous L-domain? -/
def LawsonMisloveCountablyBasedFsLargestCcc : Prop :=
  ∀ (P : Type) [PartialOrder P],
    IsContinuousDCPO P → (∃ bot : P, ∀ x : P, bot ≤ x) →
    (∃ B : Set P, B.Countable ∧ ∀ x : P,
      {b ∈ B | WayBelow b x}.Nonempty ∧
      DirectedOn (· ≤ ·) {b ∈ B | WayBelow b x} ∧
      IsLUB {b ∈ B | WayBelow b x} x) →
    IsContinuousDCPO {f : P → P // IsScottContinuous f} →
    IsFinitelySeparatedDCPO P ∨ IsContinuousLDomain P

/-- Lawson–Mislove Problem 541: Polish spaces as patch-topology spectra of distributive continuous
lattices [van-mill-reed-1990-open-problems, Ch. 22 (Lawson–Mislove), Problem 541, p. 367;
Type A (ZFC)]. Is every Polish space homeomorphic to the spectrum of some distributive continuous
lattice equipped with its patch topology? -/
def LawsonMisloveEveryPolishSpaceIsDistributiveContinuousSpectrumPatch : Prop :=
  ∀ (X : Type) [TopologicalSpace X], PolishSpace X →
    ∃ (L : Type) (_ : CompleteLattice L),
      (∀ a b c : L, a ⊓ (b ⊔ c) = (a ⊓ b) ⊔ (a ⊓ c)) ∧
      IsContinuousDCPO L ∧
      let SpecL : Type := {p : L // p ≠ ⊤ ∧ ∀ a b : L, a ⊓ b ≤ p → a ≤ p ∨ b ≤ p}
      let tHK : TopologicalSpace SpecL :=
        TopologicalSpace.generateFrom
          {U : Set SpecL | ∃ a : L, U = {p : SpecL | ¬ (a ≤ p.val)}}
      let tDual : TopologicalSpace SpecL :=
        TopologicalSpace.generateFrom
          {U : Set SpecL | ∃ K : Set SpecL,
            @IsCompact SpecL tHK K ∧ @IsSaturatedSet SpecL tHK K ∧ U = Kᶜ}
      let tPatch : TopologicalSpace SpecL :=
        TopologicalSpace.generateFrom
          ({U : Set SpecL | @IsOpen SpecL tHK U} ∪ {U : Set SpecL | @IsOpen SpecL tDual U})
      Nonempty (@Homeomorph X SpecL _ tPatch)

/-! ## Section 8: Incomplete Metric Spaces, Absorbing Sets, and Filter Spaces (Ch. 25) -/

/-- Dobrowolski–Mogilski Question 4.7: extending homeomorphisms between `Z`-sets in Borel
pre-Hilbert spaces [van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 4.7
(?565), p. 418; Type A (ZFC)]. For every infinite-dimensional Borel pre-Hilbert subspace `E` of
`ℓ²(ℕ, ℝ)`, does every homeomorphism between two `Z`-sets of `E` extend to a self-homeomorphism of
`E`? -/
def DobrowolskiMogilskiHomeoBetweenZSetsExtendsPreHilbert : Prop :=
  ∀ E : Set TopologyByExample.WeakHilbert.H,
    IsPreHilbertSubspace E →
    (∀ F : Finset TopologyByExample.WeakHilbert.H, (∀ v ∈ F, v ∈ E) →
      ∃ y ∈ E, ∀ c : F → ℝ, y ≠ Finset.univ.sum (fun v : F => c v • v.val)) →
    (∀ 𝒮 : Set (Set TopologyByExample.WeakHilbert.H),
      (∀ U, IsOpen U → U ∈ 𝒮) → (∀ A ∈ 𝒮, Aᶜ ∈ 𝒮) →
      (∀ f : ℕ → Set TopologyByExample.WeakHilbert.H,
        (∀ n, f n ∈ 𝒮) → (⋃ n, f n) ∈ 𝒮) → E ∈ 𝒮) →
    ∀ (A B : Set ↥E) (h : ↥A ≃ₜ ↥B), IsZSet A → IsZSet B →
      ∃ H : ↥E ≃ₜ ↥E, ∀ a : ↥A, H a.val = (h a).val

/-- Dobrowolski–Mogilski Question 4.8: extending homeomorphisms between compacta in metric linear
spaces [van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 4.8 (?566),
p. 418; Type A (ZFC)]. For every infinite-dimensional separable metrizable (not necessarily locally
convex) real topological vector space `E`, does every homeomorphism between two compact subsets of
`E` extend to a self-homeomorphism of `E`? -/
def DobrowolskiMogilskiHomeoBetweenCompactaExtendsMetricLinear : Prop :=
  ∀ (E : Type) [AddCommGroup E] [Module ℝ E] [TopologicalSpace E],
    SeparableSpace E → MetrizableSpace E → IsInfiniteDimRealSpace E →
    Continuous (fun p : E × E => p.1 + p.2) →
    Continuous (fun x : E => -x) →
    Continuous (fun p : ℝ × E => p.1 • p.2) →
    ∀ (A B : Set E) (h : ↥A ≃ₜ ↥B), IsCompact A → IsCompact B →
      ∃ H : E ≃ₜ E, ∀ a : ↥A, H a.val = (h a).val

/-- Postcompose a based cube loop with a continuous map. -/
def mapAbsorberLoop {N A B : Type} [TopologicalSpace A] [TopologicalSpace B] {a : A}
    (e : C(A, B)) (p : GenLoop N A a) : GenLoop N B (e a) :=
  ⟨e.comp p.val, fun x hx ↦ congrArg e (p.property x hx)⟩

/-- The inclusion of the absorbing set induces bijections on path components and based homotopy
classes in every open subset of the ambient product. -/
abbrev HasLocallyHomotopyNegligibleComplement (X : Set (ℕ → ℝ)) : Prop :=
  ∀ U : Set (ℕ → ℝ), IsOpen U →
    let e : C(↥(U ∩ X), ↥U) := ⟨fun a ↦ ⟨a.val, a.property.1⟩,
      continuous_subtypeVal.subtype_mk _⟩
    (∀ z : U, ∃ a : ↥(U ∩ X), Joined (e a) z) ∧
    (∀ a b : ↥(U ∩ X), Joined (e a) (e b) → Joined a b) ∧
    ∀ (a : ↥(U ∩ X)) (n : ℕ),
      (∀ q : GenLoop (Fin (n + 1)) ↥U (e a), ∃ p : GenLoop (Fin (n + 1)) ↥(U ∩ X) a,
        GenLoop.Homotopic (mapAbsorberLoop e p) q) ∧
      ∀ p q : GenLoop (Fin (n + 1)) ↥(U ∩ X) a,
        GenLoop.Homotopic (mapAbsorberLoop e p) (mapAbsorberLoop e q) → GenLoop.Homotopic p q

/-- Dobrowolski–Mogilski, Question 4.9 (OPIT I, Ch. 25, p. 418).
Can an infinite-dimensional absorbing set in the countable product of lines fail to admit a
compatible topological group operation? -/
def DobrowolskiMogilskiAbsorbingSetNoGroupStructure : Prop :=
  ∃ (𝒞 : ∀ (Y : Type) [TopologicalSpace Y], Prop) (X : Set (ℕ → ℝ)),
    (∀ (A : Type) [TopologicalSpace A], 𝒞 A → SeparableSpace A ∧ MetrizableSpace A) ∧
    (∀ (A B : Type) [TopologicalSpace A] [TopologicalSpace B], 𝒞 A →
      Nonempty (A ≃ₜ B) → 𝒞 B) ∧
    (∀ (A : Type) [TopologicalSpace A], 𝒞 A → ∀ S : Set A, IsClosed S → 𝒞 ↥S) ∧
    (∀ (A : Type) [TopologicalSpace A] (S T : Set A), IsClosed S → IsClosed T →
      S ∪ T = univ → 𝒞 ↥S → 𝒞 ↥T → 𝒞 A) ∧
    (∀ n : ℕ, ¬ CoveringDimLe n ↥X) ∧ IsAbsoluteRetract ↥X ∧
    (∃ Z : ℕ → Set ↥X, (∀ n, IsStrongZSet (Z n)) ∧ ⋃ n, Z n = univ) ∧
    (∃ F : ℕ → Set ↥X, (∀ n, IsClosed (F n) ∧ 𝒞 ↥(F n)) ∧ ⋃ n, F n = univ) ∧
    (∀ (A : Type) [TopologicalSpace A] (K : Set A) (f : A → ↥X) (𝒰 : Set (Set ↥X)),
      𝒞 A → IsClosed K → Continuous f →
      (IsEmbedding (fun x : ↥K => f x.val) ∧ IsZSet (range (fun x : ↥K => f x.val))) →
      (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ g : A → ↥X, IsEmbedding g ∧ IsZSet (range g) ∧
        (∀ x : ↥K, g x.val = f x.val) ∧
        ∀ x : A, ∃ U ∈ 𝒰, f x ∈ U ∧ g x ∈ U) ∧
    HasLocallyHomotopyNegligibleComplement X ∧ ¬ ∃ (_ : Group ↥X), IsTopologicalGroup ↥X

/-- Dobrowolski–Mogilski Question 4.12: representing linear absorbing sets of `ℝ^ℕ` inside `ℓ²`
[van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 4.12 (?570), p. 419;
Type A (ZFC)]. Is every real linear subspace `Y ⊆ ℝ^ℕ` that is an absorbing set homeomorphic to a
pre-Hilbert subspace of `ℓ²(ℕ, ℝ)`? -/
def DobrowolskiMogilskiLinearAbsorbingInRInfEmbedsInHilbert : Prop :=
  ∀ Y : Set (ℕ → ℝ),
    (0 ∈ Y ∧ (∀ x ∈ Y, ∀ y ∈ Y, x + y ∈ Y) ∧ ∀ (c : ℝ) (x : ℕ → ℝ), x ∈ Y → c • x ∈ Y) →
    (∃ Z : ℕ → Set ↥Y, (∀ n, IsStrongZSet (Z n)) ∧ ⋃ n, Z n = univ) →
    (∀ (C : Set ↥Y) (K : Set ↥C) (f : ↥C → ↥Y) (𝒰 : Set (Set ↥Y)),
      IsClosed C → IsClosed K → Continuous f →
      (IsEmbedding (fun x : ↥K => f x.val) ∧ IsZSet (range (fun x : ↥K => f x.val))) →
      (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ g : ↥C → ↥Y, IsEmbedding g ∧ IsZSet (range g) ∧
        (∀ x : ↥K, g x.val = f x.val) ∧
        ∀ x : ↥C, ∃ U ∈ 𝒰, f x ∈ U ∧ g x ∈ U) →
    ∃ E : Set TopologyByExample.WeakHilbert.H,
      IsPreHilbertSubspace E ∧ Nonempty (↥Y ≃ₜ ↥E)

/-- Dobrowolski–Mogilski Question 5.1: `(ℛ_ω)_σ` convex subsets of complete metric linear spaces
[van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 5.1 (?571), p. 419;
Type A (ZFC)]. Is every infinite-dimensional convex subset `W` of a complete separable metrizable
real topological vector space that is a countable union of finite-dimensional compacta homeomorphic
to `σ`? -/
def DobrowolskiMogilskiSigmaCompactConvexInCompleteLinearHomeoSigma : Prop :=
  ∀ (E : Type) [AddCommGroup E] [Module ℝ E] [TopologicalSpace E],
    SeparableSpace E → IsCompletelyMetrizableSpace E →
    Continuous (fun p : E × E => p.1 + p.2) →
    Continuous (fun x : E => -x) →
    Continuous (fun p : ℝ × E => p.1 • p.2) →
    ∀ W : Set E, IsRealConvex W → (∀ n : ℕ, ¬ CoveringDimLe n ↥W) →
      (∃ K : ℕ → Set E, (∀ n, IsCompact (K n) ∧ ∃ d : ℕ, CoveringDimLe d ↥(K n)) ∧
        W = ⋃ n, K n) →
      Nonempty (↥W ≃ₜ ↥sigmaModel)

/-- Dobrowolski–Mogilski Question 5.2: `ℛ`-universal `σ`-compact AR metric linear spaces
[van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 5.2 (?572), p. 419;
Type A (ZFC)]. Is every `σ`-compact separable metrizable real topological vector space that is an
absolute retract and contains copies of all metric compacta homeomorphic to `Σ`? -/
def DobrowolskiMogilskiRUniversalSigmaCompactArLinearHomeoCapSigma : Prop :=
  ∀ (E : Type) [AddCommGroup E] [Module ℝ E] [TopologicalSpace E],
    SeparableSpace E → MetrizableSpace E → IsSigmaCompactSpace E → IsAbsoluteRetract E →
    Continuous (fun p : E × E => p.1 + p.2) →
    Continuous (fun x : E => -x) →
    Continuous (fun p : ℝ × E => p.1 • p.2) →
    (∀ (K : Type) [TopologicalSpace K], CompactSpace K → MetrizableSpace K →
      ∃ e : K → E, IsEmbedding e) →
    Nonempty (E ≃ₜ ↥capSigmaModel)

/-- Dobrowolski–Mogilski Question 5.4: finite convex hulls as strong `Z`-sets in a countable convex
hull [van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 5.4 (?574), p. 419;
Type A (ZFC)]. If `W` is the infinite-dimensional convex hull of a sequence `(x_i)` in a separable
metrizable real topological vector space, must the convex hull of `{x_0, ..., x_n}` be a strong
`Z`-set in `W` for every `n : ℕ`? -/
def DobrowolskiMogilskiCountableConvexHullStrongZSets : Prop :=
  ∀ (E : Type) [AddCommGroup E] [Module ℝ E] [TopologicalSpace E],
    SeparableSpace E → MetrizableSpace E →
    Continuous (fun p : E × E => p.1 + p.2) →
    Continuous (fun x : E => -x) →
    Continuous (fun p : ℝ × E => p.1 • p.2) →
    ∀ x : ℕ → E,
      let W : Set E := ⋂₀ {C : Set E | IsRealConvex C ∧ range x ⊆ C}
      (∀ d : ℕ, ¬ CoveringDimLe d ↥W) →
      ∀ n : ℕ,
        let Fn : Set E := ⋂₀ {C : Set E | IsRealConvex C ∧ ∀ i ≤ n, x i ∈ C}
        IsStrongZSet ((Subtype.val : ↥W → E) ⁻¹' Fn)

/-- Dobrowolski–Mogilski Question 5.7: `(ℛ_ω)_σ` contractible metric groups
[van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 5.7 (?577), p. 420;
Type A (ZFC)]. Is every infinite-dimensional contractible separable metrizable Hausdorff
topological group that is a countable union of finite-dimensional compacta homeomorphic to `σ`? -/
def DobrowolskiMogilskiCountableUnionFiniteDimContractibleGroupHomeoSigma : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → SeparableSpace G → MetrizableSpace G →
    (∃ (x₀ : G) (H : G × unitInterval → G), Continuous H ∧
      (∀ x, H (x, 0) = x) ∧ (∀ x, H (x, 1) = x₀)) →
    (∀ n : ℕ, ¬ CoveringDimLe n G) →
    (∃ K : ℕ → Set G, (∀ n, IsCompact (K n) ∧ ∃ d : ℕ, CoveringDimLe d ↥(K n)) ∧
      ⋃ n, K n = univ) →
    Nonempty (G ≃ₜ ↥sigmaModel)

/-- Dobrowolski–Mogilski Question 5.8: does every infinite-dimensional `(ℛ_ω)_σ` contractible
metric group contain a 2-disk? [van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski),
Question 5.8 (?578), p. 420; Type A (ZFC)]. Must every infinite-dimensional contractible separable
metrizable Hausdorff topological group that is a countable union of finite-dimensional compacta
contain an embedded copy of `[0, 1] × [0, 1]`? -/
def DobrowolskiMogilskiContractibleGroupContainsDisk : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → SeparableSpace G → MetrizableSpace G →
    (∃ (x₀ : G) (H : G × unitInterval → G), Continuous H ∧
      (∀ x, H (x, 0) = x) ∧ (∀ x, H (x, 1) = x₀)) →
    (∀ n : ℕ, ¬ CoveringDimLe n G) →
    (∃ K : ℕ → Set G, (∀ n, IsCompact (K n) ∧ ∃ d : ℕ, CoveringDimLe d ↥(K n)) ∧
      ⋃ n, K n = univ) →
    ∃ e : unitInterval × unitInterval → G, IsEmbedding e

/-- Dobrowolski–Mogilski Question 5.9: contractible additive subgroup of `ℓ²` generated by a
linearly independent arc [van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski),
Question 5.9 (?579), p. 420; Type A (ZFC)]. If `A ⊆ ℓ²(ℕ, ℝ)` is a linearly independent embedded
arc and the additive subgroup `G` generated by `A` is contractible, must `G` be homeomorphic to
`σ`? -/
def DobrowolskiMogilskiGroupGeneratedByLinearlyIndepArcHomeoSigma : Prop :=
  ∀ A : Set TopologyByExample.WeakHilbert.H,
    Nonempty (↥A ≃ₜ unitInterval) → IsRealLinearlyIndependent A →
    let G : Set TopologyByExample.WeakHilbert.H :=
      ⋂₀ {S : Set TopologyByExample.WeakHilbert.H |
        (0 : TopologyByExample.WeakHilbert.H) ∈ S ∧
        (∀ x ∈ S, ∀ y ∈ S, x + y ∈ S) ∧ (∀ x ∈ S, -x ∈ S) ∧ A ⊆ S}
    (∃ (x₀ : ↥G) (H : ↥G × unitInterval → ↥G), Continuous H ∧
      (∀ x, H (x, 0) = x) ∧ (∀ x, H (x, 1) = x₀)) →
    Nonempty (↥G ≃ₜ ↥sigmaModel)

/-- Dobrowolski–Mogilski Question 5.11: `ℛ`-universal `σ`-compact AR metric groups
[van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 5.11 (?581), p. 420;
Type A (ZFC)]. Is every `σ`-compact separable metrizable Hausdorff topological group that is an
absolute retract and contains copies of all metric compacta homeomorphic to `Σ`? -/
def DobrowolskiMogilskiRUniversalSigmaCompactArGroupHomeoCapSigma : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → SeparableSpace G → MetrizableSpace G →
    IsSigmaCompactSpace G → IsAbsoluteRetract G →
    (∀ (K : Type) [TopologicalSpace K], CompactSpace K → MetrizableSpace K →
      ∃ e : K → G, IsEmbedding e) →
    Nonempty (G ≃ₜ ↥capSigmaModel)

/-- Dobrowolski–Mogilski Question 5.12: contractible additive subgroup of `ℓ²` generated by a
linearly independent Hilbert cube [van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski),
Question 5.12 (?582), p. 420; Type A (ZFC)]. If `K ⊆ ℓ²(ℕ, ℝ)` is a linearly independent embedded
Hilbert cube and the additive subgroup `G` generated by `K` is contractible, must `G` be
homeomorphic to `Σ`? -/
def DobrowolskiMogilskiGroupGeneratedByLinearlyIndepHilbertCubeHomeoCapSigma : Prop :=
  ∀ K : Set TopologyByExample.WeakHilbert.H,
    Nonempty (↥K ≃ₜ (ℕ → unitInterval)) → IsRealLinearlyIndependent K →
    let G : Set TopologyByExample.WeakHilbert.H :=
      ⋂₀ {S : Set TopologyByExample.WeakHilbert.H |
        (0 : TopologyByExample.WeakHilbert.H) ∈ S ∧
        (∀ x ∈ S, ∀ y ∈ S, x + y ∈ S) ∧ (∀ x ∈ S, -x ∈ S) ∧ K ⊆ S}
    (∃ (x₀ : ↥G) (H : ↥G × unitInterval → ↥G), Continuous H ∧
      (∀ x, H (x, 0) = x) ∧ (∀ x, H (x, 1) = x₀)) →
    Nonempty (↥G ≃ₜ ↥capSigmaModel)

/-- Dobrowolski–Mogilski Question 5.14: continuum-many topological types of `σ`-compact pre-Hilbert
spaces [van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 5.14 (?584),
p. 421; Type A (ZFC)]. Do there exist continuum-many pairwise non-homeomorphic `σ`-compact
pre-Hilbert subspaces of `ℓ²(ℕ, ℝ)`? -/
def DobrowolskiMogilskiContinuumManySigmaCompactPreHilbert : Prop :=
  ∃ E : ℝ → Set TopologyByExample.WeakHilbert.H,
    (∀ r : ℝ, IsPreHilbertSubspace (E r) ∧ IsSigmaCompactSpace ↥(E r)) ∧
    ∀ r₁ r₂ : ℝ, r₁ ≠ r₂ → ¬ Nonempty (↥(E r₁) ≃ₜ ↥(E r₂))

/-- Dobrowolski–Mogilski Question 5.15: transfinite compact-cover invariant `γ` for `σ`-compact
pre-Hilbert spaces [van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 5.15
(?585), p. 421; Type A (ZFC)]. If two `σ`-compact pre-Hilbert subspaces `E, F` of `ℓ²(ℕ, ℝ)` have
the same transfinite compact-cover ordinal `γ(E) = γ(F)`, must `E` and `F` be homeomorphic? -/
def DobrowolskiMogilskiTransfiniteCompactaOrdDeterminesPreHilbert : Prop :=
  ∀ E F : Set TopologyByExample.WeakHilbert.H,
    IsPreHilbertSubspace E → IsSigmaCompactSpace ↥E →
    IsPreHilbertSubspace F → IsSigmaCompactSpace ↥F →
    (∀ α : Ordinal.{0}, α < (Ordinal.omega 1 : Ordinal.{0}) →
      ((∃ K : ℕ → Set ↥E, (∀ n, IsCompact (K n) ∧ ∃ β < α, TransfiniteSmallIndLe β ↥(K n)) ∧
          ⋃ n, K n = univ) ↔
       (∃ K : ℕ → Set ↥F, (∀ n, IsCompact (K n) ∧ ∃ β < α, TransfiniteSmallIndLe β ↥(K n)) ∧
          ⋃ n, K n = univ))) →
    Nonempty (↥E ≃ₜ ↥F)

/-- Dobrowolski–Mogilski Question 5.16 (part 1): interval-product closure of compacta in
`σ`-compact pre-Hilbert spaces [van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski),
Question 5.16 (?586), p. 421; Type A (ZFC)]. For every infinite-dimensional `σ`-compact
pre-Hilbert subspace `E` of `ℓ²(ℕ, ℝ)` and every compact `C ⊆ E`, does `C × [0, 1]` embed into
`E`? -/
def DobrowolskiMogilskiSigmaCompactPreHilbertProductWithReal : Prop :=
  ∀ E : Set TopologyByExample.WeakHilbert.H,
    IsPreHilbertSubspace E → IsSigmaCompactSpace ↥E →
    (∀ F : Finset TopologyByExample.WeakHilbert.H, (∀ v ∈ F, v ∈ E) →
      ∃ y ∈ E, ∀ c : F → ℝ, y ≠ Finset.univ.sum (fun v : F => c v • v.val)) →
    ∀ C : Set ↥E, IsCompact C → ∃ e : ↥C × unitInterval → ↥E, IsEmbedding e

/-- Dobrowolski–Mogilski Question 5.16 (part 2): binary product closure of compacta in `σ`-compact
pre-Hilbert spaces [van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 5.16
(?586), p. 421; Type A (ZFC)]. For every infinite-dimensional `σ`-compact pre-Hilbert subspace `E`
of `ℓ²(ℕ, ℝ)` and any compact `C, D ⊆ E`, does `C × D` embed into `E`? -/
def DobrowolskiMogilskiSigmaCompactPreHilbertProductWithSelf : Prop :=
  ∀ E : Set TopologyByExample.WeakHilbert.H,
    IsPreHilbertSubspace E → IsSigmaCompactSpace ↥E →
    (∀ F : Finset TopologyByExample.WeakHilbert.H, (∀ v ∈ F, v ∈ E) →
      ∃ y ∈ E, ∀ c : F → ℝ, y ≠ Finset.univ.sum (fun v : F => c v • v.val)) →
    ∀ C D : Set ↥E, IsCompact C → IsCompact D → ∃ e : ↥C × ↥D → ↥E, IsEmbedding e

/-- Dobrowolski–Mogilski Question 5.17: `σ`-compact linear subspaces of `ℝ^ℕ` as pre-Hilbert spaces
[van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 5.17 (?587), p. 421;
Type A (ZFC)]. Is every `σ`-compact real linear subspace `E ⊆ ℝ^ℕ` homeomorphic to a pre-Hilbert
subspace of `ℓ²(ℕ, ℝ)`? -/
def DobrowolskiMogilskiSigmaCompactSubspaceRInfinityHomeoPreHilbert : Prop :=
  ∀ E : Set (ℕ → ℝ),
    (0 ∈ E ∧ (∀ x ∈ E, ∀ y ∈ E, x + y ∈ E) ∧ ∀ (c : ℝ) (x : ℕ → ℝ), x ∈ E → c • x ∈ E) →
    IsSigmaCompactSpace ↥E →
    ∃ V : Set TopologyByExample.WeakHilbert.H,
      IsPreHilbertSubspace V ∧ Nonempty (↥E ≃ₜ ↥V)

/-- Dobrowolski–Mogilski Question 5.19: extending homeomorphisms between finite-dimensional compacta
in `σ`-compact metric linear spaces [van-mill-reed-1990-open-problems, Ch. 25
(Dobrowolski–Mogilski), Question 5.19 (?589), p. 421; Type A (ZFC)]. In every infinite-dimensional
`σ`-compact separable metrizable (not necessarily locally convex) real topological vector space `E`,
does every homeomorphism between two finite-dimensional compact subsets extend to `E`? -/
def DobrowolskiMogilskiHomeoFiniteDimCompactaExtendsSigmaCompactLinear : Prop :=
  ∀ (E : Type) [AddCommGroup E] [Module ℝ E] [TopologicalSpace E],
    SeparableSpace E → MetrizableSpace E → IsSigmaCompactSpace E → IsInfiniteDimRealSpace E →
    Continuous (fun p : E × E => p.1 + p.2) →
    Continuous (fun x : E => -x) →
    Continuous (fun p : ℝ × E => p.1 • p.2) →
    ∀ (A B : Set E) (n : ℕ) (h : ↥A ≃ₜ ↥B),
      IsCompact A → IsCompact B → CoveringDimLe n ↥A → CoveringDimLe n ↥B →
      ∃ H : E ≃ₜ E, ∀ a : ↥A, H a.val = (h a).val

/-- Dobrowolski–Mogilski Question 6.12: countable power stability of filter spaces `c_ℱ`
[van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 6.12 (?601), p. 423;
Type A (ZFC)]. For every free filter `ℱ` on `ℕ` (containing all cofinite sets), is the linear
subspace `c_ℱ ⊆ ℝ^ℕ` homeomorphic to its countable power `(c_ℱ)^ℕ`? -/
def DobrowolskiMogilskiFilterSpaceHomeoCountablePower : Prop :=
  ∀ ℱ : Filter ℕ, ℱ.NeBot → ℱ ≤ cofinite →
    Nonempty (↥(filterSubspaceCF ℱ) ≃ₜ (ℕ → ↥(filterSubspaceCF ℱ)))

/-- Dobrowolski–Mogilski Question 6.13: Wadge-equivalent filters yield homeomorphic `c_ℱ`
[van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 6.13 (?602),
pp. 423–424; Type A (ZFC)]. If two proper filters `ℱ₁, ℱ₂` on `ℕ` are Wadge-equivalent as subsets
of the Cantor space `ℕ → Bool`, must `c_{ℱ₁}` and `c_{ℱ₂}` be homeomorphic? -/
def DobrowolskiMogilskiWadgeEquivalentFiltersHomeoCF : Prop :=
  ∀ ℱ₁ ℱ₂ : Filter ℕ, ℱ₁.NeBot → ℱ₂.NeBot → ℱ₁ ≤ cofinite → ℱ₂ ≤ cofinite →
    let S₁ : Set (ℕ → Bool) := {s | {n : ℕ | s n = true} ∈ ℱ₁}
    let S₂ : Set (ℕ → Bool) := {s | {n : ℕ | s n = true} ∈ ℱ₂}
    (∃ f₁ f₂ : (ℕ → Bool) → (ℕ → Bool),
      Continuous f₁ ∧ Continuous f₂ ∧ f₁ ⁻¹' S₁ = S₂ ∧ f₂ ⁻¹' S₂ = S₁) →
    Nonempty (↥(filterSubspaceCF ℱ₁) ≃ₜ ↥(filterSubspaceCF ℱ₂))

/-- Dobrowolski–Mogilski Question 6.17: retract absorption by countable powers of first-category
pre-Hilbert spaces [van-mill-reed-1990-open-problems, Ch. 25 (Dobrowolski–Mogilski), Question 6.17
(?606), p. 424; Type A (ZFC)]. If `E` is a first-category pre-Hilbert subspace of `ℓ²(ℕ, ℝ)` and
`X` is a retract of `E`, must `X × E^ℕ` be homeomorphic to `E^ℕ`? -/
def DobrowolskiMogilskiFirstCategoryPreHilbertRetractCountablePower : Prop :=
  ∀ E : Set TopologyByExample.WeakHilbert.H,
    IsPreHilbertSubspace E → IsMeagre (univ : Set ↥E) →
    ∀ (X : Type) [TopologicalSpace X] (i : X → ↥E) (r : ↥E → X),
      IsEmbedding i → Continuous r → (∀ x : X, r (i x) = x) →
      Nonempty ((X × (ℕ → ↥E)) ≃ₜ (ℕ → ↥E))

end TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
