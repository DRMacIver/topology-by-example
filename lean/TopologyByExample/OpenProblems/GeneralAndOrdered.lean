/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.Metacompactness

/-!
# Open Problems in General and Ordered Topology

This module formalizes 76 open problems across general topology, ordered spaces, generalized
metric spaces, covering properties, function extensions, resolvability, quasi-uniformities,
and non-Hausdorff domain theory, drawn from:

* *Open Problems in Topology II* (E. Pearl, ed., 2007): Ch. 1 (Bennett–Lutzer, GO-spaces and
  LOTS), Ch. 2 (Bonanzinga–Matveev, star-covering properties and property (a)), Ch. 4
  (Liu–Tanaka, `k`-networks, weak bases, and symmetrizable spaces), Ch. 5 (Ohta–Yamazaki,
  `C`- and `C*`-embedding), Ch. 6 (Kubiś–Okunev–Szeptycki, `LΣ(κ)`-spaces), Ch. 7 (Pavlov,
  resolvability), Ch. 13 (Eisworth, surviving D-space variants), Ch. 15 (Gruenhage,
  `M₃ = M₁` and stratifiable spaces), Ch. 63 (Galway Topology Colloquium, countable
  paracompactness, Dowker squares, and sharp bases), and Ch. 64 (Künzi, quasi-uniformities).
* *Open Problems in Topology* (J. van Mill and G. M. Reed, eds., 1990): Ch. 12 (the class
  `MOBI`), Ch. 13 (Bennett–Lutzer, perfect ordered spaces), Ch. 14 (Collins–Roscoe, the
  point-countable base problem and acyclic monotone normality), Ch. 17 (Michael, compact-covering
  and quotient `s`-maps), and Ch. 22 (Lawson–Mislove, dual, patch, and sober topologies).
* *Encyclopedia of General Topology* (K. P. Hart, J. Nagata, J. E. Vaughan, eds., 2004):
  articles `b-7` (cleavable spaces) and `e-12` (generalized metric spaces).

Every open problem is stated as a pure Lean 4 `Prop` definition (`def`) with explicit standing
separation and nontriviality hypotheses. Domain-specific auxiliary predicates are declared as
`abbrev` so that every `def` in this module corresponds one-to-one with a curated open problem.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.GeneralAndOrdered

universe u v

/-! ### Auxiliary Domain Predicates (`abbrev`) -/

/-- A topological space `X` is a *linearly ordered topological space (LOTS)* if its topology
coincides with the open interval order topology of some linear order on `X`. -/
abbrev IsLOTS (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ o : LinearOrder X, @OrderTopology X t o.toPreorder

/-- A topological space `X` is *perfect* (in the general-topology sense of Bennett–Lutzer) if
every closed subset of `X` is a `G_δ` set. -/
abbrev IsPerfectTopSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → IsGδ F

/-- A space `X` has a *`σ`-closed-discrete dense subset* if it contains a dense subset that is
a countable union of closed discrete subsets. -/
abbrev HasSigmaClosedDiscreteDense (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ D : ℕ → Set X, (∀ n, IsClosed (D n) ∧ IsDiscrete (D n)) ∧ Dense (⋃ n, D n)

/-- A space `X` has a *`σ`-minimal base* if it has a topological basis that is a countable
union of minimal families (no member of a layer is contained in the union of the rest). -/
abbrev HasSigmaMinimalBase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : ℕ → Set (Set X), IsTopologicalBasis (⋃ n, B n) ∧
    ∀ n, ∀ U ∈ B n, ¬ U ⊆ ⋃₀ (B n \ {U})

/-- A space `X` is *monotonically Lindelöf* (Bennett–Lutzer–Matveev) if there is an operator
assigning to every open cover a countable open refinement compatibly with refinement. -/
abbrev IsMonotonicallyLindelof (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ r : Set (Set X) → Set (Set X),
    (∀ 𝒰, (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      (r 𝒰).Countable ∧ (∀ V ∈ r 𝒰, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ (r 𝒰) = univ) ∧
    (∀ 𝒰 𝒱, (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ → (∀ V ∈ 𝒱, IsOpen V) → ⋃₀ 𝒱 = univ →
      (∀ U ∈ 𝒰, ∃ V ∈ 𝒱, U ⊆ V) → ∀ W ∈ r 𝒰, ∃ W' ∈ r 𝒱, W ⊆ W')

/-- A space `X` is *monotonically compact* if there is an operator assigning to every open cover
a finite open refinement compatibly with refinement of covers. -/
abbrev IsMonotonicallyCompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ r : Set (Set X) → Set (Set X),
    (∀ 𝒰, (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      (r 𝒰).Finite ∧ (∀ V ∈ r 𝒰, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ (r 𝒰) = univ) ∧
    (∀ 𝒰 𝒱, (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ → (∀ V ∈ 𝒱, IsOpen V) → ⋃₀ 𝒱 = univ →
      (∀ U ∈ 𝒰, ∃ V ∈ 𝒱, U ⊆ V) → ∀ W ∈ r 𝒰, ∃ W' ∈ r 𝒱, W ⊆ W')

/-- A space `X` is *`1½`-starcompact* if for every open cover `𝒰` there is a finite subfamily
`ℱ ⊆ 𝒰` such that `starSet (⋃₀ ℱ) 𝒰 = univ`. -/
abbrev IsOneHalfStarCompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ ℱ ⊆ 𝒰, ℱ.Finite ∧ starSet (⋃₀ ℱ) 𝒰 = univ

/-- A space `X` is *`2`-starcompact* if for every open cover `𝒰` there is a finite subset
`F ⊆ X` such that `starSet (starSet F 𝒰) 𝒰 = univ`. -/
abbrev IsTwoStarCompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ F : Set X, F.Finite ∧ starSet (starSet F 𝒰) 𝒰 = univ

/-- A space `X` has *property `(a)`* (Matveev) if for every open cover `𝒰` and every dense
subset `D ⊆ X`, there is a closed discrete subset `E ⊆ D` with `starSet E 𝒰 = univ`. -/
abbrev HasPropertyA (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∀ D : Set X, Dense D →
      ∃ E ⊆ D, IsClosed E ∧ IsDiscrete E ∧ starSet E 𝒰 = univ

/-- A family `P` of subsets of `X` is a *`k`-network* if for every compact `K ⊆ U` with `U`
open, finitely many members of `P` cover `K` and lie inside `U`. -/
abbrev IsKNetwork {X : Type u} [TopologicalSpace X] (P : Set (Set X)) : Prop :=
  ∀ K U : Set X, IsCompact K → IsOpen U → K ⊆ U →
    ∃ ℱ : Finset (Set X), (↑ℱ : Set (Set X)) ⊆ P ∧
      K ⊆ ⋃ A ∈ ℱ, A ∧ (⋃ A ∈ ℱ, A) ⊆ U

/-- A family `ℬ : X → Set (Set X)` is a *weak base* (Arhangel'skii) if each `ℬ x` is nonempty,
closed under finite intersections (downward-directed), consists of sets containing `x`, and a
subset `U` is open iff every `x ∈ U` admits `W ∈ ℬ x` with `W ⊆ U`. -/
abbrev IsWeakBase {X : Type u} [TopologicalSpace X] (ℬ : X → Set (Set X)) : Prop :=
  (∀ x, (ℬ x).Nonempty ∧ (∀ W ∈ ℬ x, x ∈ W) ∧
    ∀ W₁ ∈ ℬ x, ∀ W₂ ∈ ℬ x, ∃ W₃ ∈ ℬ x, W₃ ⊆ W₁ ∩ W₂) ∧
  ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ W ∈ ℬ x, W ⊆ U

/-- A space `X` is *weakly first-countable* (`g`-first-countable) if it has a weak base `ℬ`
such that `ℬ x` is countable for every `x : X`. -/
abbrev IsWeaklyFirstCountable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ ℬ : X → Set (Set X), IsWeakBase ℬ ∧ ∀ x, (ℬ x).Countable

/-- A space `X` is *symmetrizable* if its topology is induced by a symmetric distance function
`d : X → X → ℝ` vanishing precisely on the diagonal. -/
abbrev IsSymmetricSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ d : X → X → ℝ,
    (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = 0 ↔ x = y) ∧ (∀ x y, d x y = d y x) ∧
    ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ ε : ℝ, 0 < ε ∧ {y : X | d x y < ε} ⊆ U

/-- A continuous surjection `f : X → Y` is *compact-covering* if every compact subset of `Y`
is the image of some compact subset of `X`. -/
abbrev IsCompactCovering {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧
    ∀ K : Set Y, IsCompact K → ∃ L : Set X, IsCompact L ∧ f '' L = K

/-- A continuous surjection `f : X → Y` is *countable-compact-covering* if every countable
compact subset of `Y` is the image of some compact subset of `X`. -/
abbrev IsCountableCompactCovering {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧
    ∀ K : Set Y, IsCompact K → K.Countable → ∃ L : Set X, IsCompact L ∧ f '' L = K

/-- A space `X` is an *`LΣ(≤ n)`-space* (Kubiś–Okunev–Szeptycki) if it is the image of a
second-countable space under a compact-valued upper semicontinuous map whose point images have
cardinality at most `n`. -/
abbrev IsLSigmaLeFin (X : Type u) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∃ (M : Type u) (_ : TopologicalSpace M), SecondCountableTopology M ∧
    ∃ Φ : M → Set X, (⋃ m, Φ m = univ) ∧
      (∀ m, IsCompact (Φ m) ∧ (Φ m).Finite ∧ (Φ m).ncard ≤ n) ∧
      (∀ U : Set X, IsOpen U → IsOpen {m : M | Φ m ⊆ U})

/-- A space `X` is an *`LΣ(≤ ω)`-space* if it is the image of a second-countable space under a
compact-valued upper semicontinuous map whose point images are second-countable. -/
abbrev IsLSigmaLeOmega (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (M : Type u) (_ : TopologicalSpace M), SecondCountableTopology M ∧
    ∃ Φ : M → Set X, (⋃ m, Φ m = univ) ∧
      (∀ m, IsCompact (Φ m) ∧ SecondCountableTopology (Φ m)) ∧
      (∀ U : Set X, IsOpen U → IsOpen {m : M | Φ m ⊆ U})

/-- A space `X` is *dense-in-itself* (crowded) if it has no isolated points. -/
abbrev IsDenseInItself (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ¬ IsOpen ({x} : Set X)

/-- A space `X` is an *MI-space* (Hewitt) if it is dense-in-itself and every dense subset is
open. -/
abbrev IsMISpace (X : Type u) [TopologicalSpace X] : Prop :=
  IsDenseInItself X ∧ ∀ D : Set X, Dense D → IsOpen D

/-- A space `X` is *maximally resolvable* if it is `Δ(X)`-resolvable, where `Δ(X)` is its
dispersion character (the minimum cardinality of a nonempty open set). -/
abbrev IsMaximallyResolvable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ κ : Type u,
    (∀ U : Set X, IsOpen U → U.Nonempty → #κ ≤ #U) ∧
    (∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ #U ≤ #κ) ∧
    IsKappaResolvable X κ

/-- A space `X` is a *`μ`-space* (Nagami) if it embeds in a countable product of paracompact
Hausdorff spaces each of which is a countable union of closed metrizable subspaces. -/
abbrev IsMuSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (Y : ℕ → Type u) (_ : ∀ n, TopologicalSpace (Y n)),
    (∀ n, ParacompactSpace (Y n) ∧ T2Space (Y n) ∧
      ∃ F : ℕ → Set (Y n), (∀ k, IsClosed (F k) ∧ MetrizableSpace (F k)) ∧ ⋃ k, F k = univ) ∧
    ∃ f : X → (∀ n, Y n), IsEmbedding f

/-- A space `X` is an *`M₀`-space* if it is regular, `T₁`, and admits a `σ`-closure-preserving
basis of clopen sets. -/
abbrev IsM0Space (X : Type u) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧
    ∃ (ι : ℕ → Type u) (B : ∀ n, ι n → Set X),
      (∀ n, IsClosurePreserving (B n) ∧ ∀ i, IsClopen (B n i)) ∧
      IsTopologicalBasis (⋃ n, range (B n))

/-- A space `X` has the *weak approximation by points (WAP)* property (Simon) if for every
non-closed subset `A ⊆ X`, some subset `B ⊆ A` satisfies `closure B \ A = {x}` for a single
point `x`. -/
abbrev HasWAP (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, ¬ IsClosed A → ∃ B ⊆ A, ∃ x : X, closure B \ A = {x}

/-- A space `X` satisfies *open `(G)`* (Collins–Roscoe) if each `x : X` has a countable family
`W x n` of open neighborhoods such that whenever `x ∈ U` is open, there is an open `V ∋ x`
with every `y ∈ V` admitting `n` such that `x ∈ W y n ⊆ U`. -/
abbrev HasOpenG (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ W : X → ℕ → Set X, (∀ x n, IsOpen (W x n) ∧ x ∈ W x n) ∧
    ∀ x U, IsOpen U → x ∈ U →
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, ∃ n, x ∈ W y n ∧ W y n ⊆ U

/-- A space `X` is *acyclically monotonically normal* (Roscoe) if it is `T₁` and admits a
monotone normality operator forbidding cycles of distinct points. -/
abbrev IsAcyclicallyMonotonicallyNormal (X : Type u) [TopologicalSpace X] : Prop :=
  T1Space X ∧ ∃ H : X → Set X → Set X,
    (∀ x U, IsOpen U → x ∈ U → IsOpen (H x U) ∧ x ∈ H x U ∧ H x U ⊆ U) ∧
    (∀ x U V, IsOpen U → IsOpen V → x ∈ U → U ⊆ V → H x U ⊆ H x V) ∧
    (∀ x y, x ≠ y → Disjoint (H x ({y}ᶜ)) (H y ({x}ᶜ))) ∧
    ∀ (n : ℕ) (x : Fin (n + 2) → X), Injective x →
      (⋂ i : Fin (n + 2),
        H (x i) ({x ⟨(i.val + 1) % (n + 2), Nat.mod_lt _ (Nat.succ_pos _)⟩}ᶜ)) = ∅

/-- A space `Y` belongs to the class *`MOBI₄`* (Arhangel'skii) if it is obtained from a
metrizable space by a finite chain of open-compact continuous surjections through normal `T₁`
spaces. -/
abbrev IsMOBI4 (Y : Type u) [TopologicalSpace Y] : Prop :=
  ∃ (n : ℕ) (X : Fin (n + 1) → Type u) (_ : ∀ k, TopologicalSpace (X k)),
    MetrizableSpace (X 0) ∧
    (∀ k : Fin (n + 1), k.val ≠ 0 → NormalSpace (X k) ∧ T1Space (X k)) ∧
    (∀ k : Fin n,
      ∃ f : X ⟨k.val, Nat.lt_succ_of_lt k.isLt⟩ → X ⟨k.val + 1, Nat.succ_lt_succ k.isLt⟩,
        Continuous f ∧ IsOpenMap f ∧ Surjective f ∧ ∀ y, IsCompact (f ⁻¹' {y})) ∧
    Nonempty (X ⟨n, Nat.lt_succ_self n⟩ ≃ₜ Y)

/-- A space `X` has a *sharp base* (Alleche–Arhangel'skii–Calbrix) if it has a topological
basis `ℬ` such that for every `x : X` and every sequence of pairwise distinct members of `ℬ`
containing `x`, the finite intersections of its initial segments form a neighborhood base at
`x`. -/
abbrev HasSharpBase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ ℬ : Set (Set X), IsTopologicalBasis ℬ ∧
    ∀ (x : X) (b : ℕ → Set X), Injective b → (∀ n, b n ∈ ℬ ∧ x ∈ b n) →
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ n : ℕ, (⋂ k ≤ n, b k) ⊆ U

/-- A filter `𝒬` on `X × X` is a *quasi-uniformity* on `X` if every entourage contains the
diagonal and admits a square-root entourage under relational composition. -/
abbrev IsQuasiUniformity {X : Type u} (𝒬 : Filter (X × X)) : Prop :=
  (∀ U ∈ 𝒬, ∀ x : X, (x, x) ∈ U) ∧
  ∀ U ∈ 𝒬, ∃ V ∈ 𝒬, ∀ x y z : X, (x, y) ∈ V → (y, z) ∈ V → (x, z) ∈ U

/-- A quasi-uniformity `𝒬` is *symmetric* (a uniformity) if it is closed under relational
inversion. -/
abbrev IsSymmetricQuasiUniformity {X : Type u} (𝒬 : Filter (X × X)) : Prop :=
  IsQuasiUniformity 𝒬 ∧ ∀ U ∈ 𝒬, {p : X × X | (p.2, p.1) ∈ U} ∈ 𝒬

/-- A quasi-uniformity `𝒬` is *generated by a preorder* if it is the principal filter of some
reflexive transitive relation on `X`. -/
abbrev IsPreorderQuasiUniformity {X : Type u} (𝒬 : Filter (X × X)) : Prop :=
  ∃ R : Set (X × X),
    (∀ x, (x, x) ∈ R) ∧ (∀ x y z, (x, y) ∈ R → (y, z) ∈ R → (x, z) ∈ R) ∧
    ∀ U : Set (X × X), U ∈ 𝒬 ↔ R ⊆ U

/-- Two quasi-uniformities `𝒬₁, 𝒬₂` are *complements* in the lattice `q(X)` if their join is
the discrete uniformity and their meet is the indiscrete uniformity. -/
abbrev AreComplementaryQuasiUniformities {X : Type u} (𝒬₁ 𝒬₂ : Filter (X × X)) : Prop :=
  IsQuasiUniformity 𝒬₁ ∧ IsQuasiUniformity 𝒬₂ ∧
  (∃ U ∈ 𝒬₁, ∃ V ∈ 𝒬₂, U ∩ V ⊆ {p : X × X | p.1 = p.2}) ∧
  ∀ 𝒬' : Filter (X × X), IsQuasiUniformity 𝒬' →
    (∀ U ∈ 𝒬', U ∈ 𝒬₁ ∧ U ∈ 𝒬₂) → ∀ U ∈ 𝒬', U = univ

/-- A space `X` is *core-compact* if whenever `x ∈ V` is open, there is an open `U ∋ x`
contained in `V` that is way-below `V` (every open cover of `V` finitely covers `U`). -/
abbrev IsCoreCompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (V : Set X), IsOpen V → x ∈ V →
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ V ∧
      ∀ 𝒰 : Set (Set X), (∀ W ∈ 𝒰, IsOpen W) → V ⊆ ⋃₀ 𝒰 →
        ∃ ℱ : Finset (Set X), (↑ℱ : Set (Set X)) ⊆ 𝒰 ∧ U ⊆ ⋃ W ∈ ℱ, W

/-- The *dual topology* of `(X, t)` (Lawson–Mislove), whose closed subbase consists of all
compact saturated subsets of `(X, t)`. -/
abbrev dualTopology {X : Type u} (t : TopologicalSpace X) : TopologicalSpace X :=
  TopologicalSpace.generateFrom
    {U : Set X | ∃ K : Set X, @IsCompact X t K ∧ @IsSaturatedSet X t K ∧ U = Kᶜ}

/-- The *patch topology* of `(X, t)`: the coarsest topology finer than both `t` and its dual
topology `dualTopology t`. -/
abbrev patchTopology {X : Type u} (t : TopologicalSpace X) : TopologicalSpace X :=
  TopologicalSpace.generateFrom
    ({U : Set X | @IsOpen X t U} ∪ {U : Set X | @IsOpen X (dualTopology t) U})

/-- The *Fell topology* on the closed subsets of `(X, t)` (Hoffmann 1982; Lawson–Mislove,
*Open Problems in Topology*, Ch. 22, p. 367), generated by hit sets `{F | (F ∩ V).Nonempty}` for
`t`-open `V` and miss sets `{F | Disjoint F K}` for `t`-compact `t`-saturated `K`. -/
abbrev fellTopology {X : Type u} (t : TopologicalSpace X) :
    TopologicalSpace {F : Set X // @IsClosed X t F} :=
  TopologicalSpace.generateFrom
    ({S | ∃ V : Set X, @IsOpen X t V ∧ S = {F | (F.val ∩ V).Nonempty}} ∪
     {S | ∃ K : Set X, @IsCompact X t K ∧ @IsSaturatedSet X t K ∧ S = {F | Disjoint F.val K}})

/-! ## Section 1: Generalized Ordered Spaces (GO-Spaces) and LOTS -/

/-- Maurice's problem: ZFC existence of a perfect GO-space without a `σ`-closed-discrete dense
subset [pearl-2007-open-problems-ii, Ch. 1, p. 3; van-mill-reed-1990-open-problems, Ch. 13,
Question 2, p. 234; Type B (Consistency / Independence)]. Does there exist in ZFC a perfect
GO-space (every closed set is `G_δ`) that admits no `σ`-closed-discrete dense subset? -/
def MauricesProblemPerfectGO : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsGOSpace X ∧ IsPerfectTopSpace X ∧ ¬ HasSigmaClosedDiscreteDense X

/-- Bennett–Lutzer GO-embedding problem [van-mill-reed-1990-open-problems, Ch. 13, Question 1,
p. 233; pearl-2007-open-problems-ii, Ch. 1, Question 2, p. 3; Type A (ZFC)]. Can every perfect
GO-space be embedded as a subspace of some perfect LOTS? -/
def BennettLutzerPerfectGOInPerfectLOTS : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsGOSpace X → IsPerfectTopSpace X →
    ∃ (L : Type) (_ : TopologicalSpace L),
      IsLOTS L ∧ IsPerfectTopSpace L ∧ ∃ f : X → L, IsEmbedding f

/-- Non-metrizable perfect LOTS with a point-countable base in ZFC
[van-mill-reed-1990-open-problems, Ch. 13, Question 3, p. 234; Type A (ZFC)]. Does there exist
in ZFC a perfect LOTS with a point-countable base that is not metrizable? -/
def BennettLutzerPerfectLOTSPCBNonMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsLOTS X ∧ IsPerfectTopSpace X ∧ HasPointCountableBase X ∧ ¬ MetrizableSpace X

/-- Compact LOTS with hereditary `σ`-minimal bases [van-mill-reed-1990-open-problems, Ch. 13,
Question 4, p. 235; Type A (ZFC)]. Must a compact LOTS be metrizable whenever every subspace
has a `σ`-minimal base? -/
def BennettLutzerCompactLOTSSigmaMinimalBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → IsLOTS X →
    (∀ Y : Set X, HasSigmaMinimalBase Y) → MetrizableSpace X

/-- Arhangel'skii's question on compact spaces cleavable over LOTS
[pearl-2007-open-problems-ii, Ch. 1, Question 6, p. 4; encyclopedia-general-topology, b-7,
p. 53; Type A (ZFC)]. Must every compact Hausdorff space cleavable over some LOTS be itself
a LOTS? -/
def ArhangelskiiCompactCleavableOverLOTS : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    (∃ (L : Type) (_ : TopologicalSpace L), IsLOTS L ∧ IsCleavableOver X L) →
    IsLOTS X

/-- Buzyakova's question on compact spaces cleavable over homogeneous LOTS
[pearl-2007-open-problems-ii, Ch. 1, Question 7, p. 4; Type A (ZFC)]. Must every compact
Hausdorff space cleavable over an infinite homogeneous LOTS embed in that LOTS? -/
def BuzyakovaCompactCleavableOverHomogeneousLOTS : Prop :=
  ∀ (X L : Type) [TopologicalSpace X] [TopologicalSpace L],
    CompactSpace X → T2Space X → Infinite L → IsLOTS L → IsHomogeneousSpace L →
    IsCleavableOver X L → ∃ f : X → L, IsEmbedding f

/-- Separability of perfect monotonically Lindelöf GO-spaces [pearl-2007-open-problems-ii,
Ch. 1, Question 8, p. 4; Type A (ZFC)]. Must every perfect monotonically Lindelöf GO-space
be separable? -/
def BennettLutzerPerfectMonotonicallyLindelofGOSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsGOSpace X → IsPerfectTopSpace X →
    IsMonotonicallyLindelof X → SeparableSpace X

/-- Subspaces of perfect monotonically Lindelöf GO-spaces [pearl-2007-open-problems-ii, Ch. 1,
Question 9, p. 5; Type A (ZFC)]. Is every subspace of a perfect monotonically Lindelöf GO-space
monotonically Lindelöf? -/
def BennettLutzerSubspacePerfectMonotonicallyLindelofGO : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsGOSpace X → IsPerfectTopSpace X →
    IsMonotonicallyLindelof X → ∀ Y : Set X, IsMonotonicallyLindelof Y

/-- Metrizability of first-countable monotonically compact LOTS [pearl-2007-open-problems-ii,
Ch. 1, Question 10, p. 5; Type A (ZFC)]. Must every first-countable monotonically compact LOTS
be metrizable? -/
def BennettLutzerFirstCountableMonotonicallyCompactLOTS : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsLOTS X → FirstCountableTopology X →
    IsMonotonicallyCompact X → MetrizableSpace X

/-- GO-spaces with a dense Lindelöf subspace off the diagonal [pearl-2007-open-problems-ii,
Ch. 1, Question 11, p. 5; Type A (ZFC)]. If `X` is a GO-space whose square minus the diagonal
contains a dense Lindelöf subspace, must `X` be separable? -/
def BennettLutzerGODenseLindelofOffDiagonal : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsGOSpace X →
    (∃ D : Set {p : X × X // p.1 ≠ p.2}, Dense D ∧ LindelofSpace D) →
    SeparableSpace X

/-! ## Section 2: Star-Covering Properties and Property (a) -/

/-- `1½`-starcompact Moore spaces [pearl-2007-open-problems-ii, Ch. 2, Question 1, p. 9;
Type A (ZFC)]. Is every `1½`-starcompact Moore space compact? -/
def BonanzingaMatveevOneHalfStarcompactMoore : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMooreSpace X → IsOneHalfStarCompact X → CompactSpace X

/-- CCC pseudocompact space that is not `2`-starcompact [pearl-2007-open-problems-ii, Ch. 2,
Question 2, p. 9; Type A (ZFC)]. Does there exist a Tychonoff ccc pseudocompact space that is
not `2`-starcompact? -/
def BonanzingaMatveevCccPseudocompactNotTwoStarcompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ topCellularity X ≤ ℵ₀ ∧ PseudocompactSpace X ∧ ¬ IsTwoStarCompact X

/-- Pseudocompact topological group that is not `2`-starcompact [pearl-2007-open-problems-ii,
Ch. 2, Question 3, p. 9; Type A (ZFC)]. Does there exist a Hausdorff pseudocompact topological
group that is not `2`-starcompact? -/
def BonanzingaMatveevPseudocompactGroupNotTwoStarcompact : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ PseudocompactSpace G ∧ ¬ IsTwoStarCompact G

/-- Normal star-Lindelöf space of uncountable extent in ZFC [pearl-2007-open-problems-ii,
Ch. 2, Question 4, p. 10; Type B (Consistency / Independence)]. Does there exist in ZFC a
normal `T₁` star-Lindelöf space with uncountable extent? -/
def BonanzingaMatveevNormalStarLindelofUncountableExtent : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ StarLindelofSpace X ∧ ℵ₀ < topExtent X

/-- Existence of `(a)`-Dowker spaces [pearl-2007-open-problems-ii, Ch. 2, Question 8, p. 11;
Type A (ZFC)]. Does there exist a Tychonoff space `X` having property `(a)` whose product with
the convergent sequence `ω + 1` fails property `(a)`? -/
def BonanzingaMatveevPropertyADowkerSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ HasPropertyA X ∧ ¬ HasPropertyA (X × OnePoint ℕ)

/-- Separable `(a)`-space with an uncountable closed discrete subspace under `2^ω < 2^{ω₁}`
[pearl-2007-open-problems-ii, Ch. 2, Question 9, p. 11; Type C (Consistency)].
Is it consistent with `2^{ℵ₀} < 2^{ℵ₁}` that there exists a separable Tychonoff space with
property `(a)` containing an uncountable closed discrete subset? -/
def BonanzingaMatveevSeparablePropertyAUncountableClosedDiscrete : Prop :=
  (2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) <
    (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) ∧
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ SeparableSpace X ∧ HasPropertyA X ∧
    ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ¬ D.Countable

/-! ## Section 3: `k`-Networks, Weak Bases, Symmetrizable Spaces, and Mappings -/

/-- Countable-compact-covering versus compact-covering maps [van-mill-reed-1990-open-problems,
Ch. 17, Question 1.1, p. 273; Type A (ZFC)]. For a continuous surjection with compact fibers
from a separable metrizable space onto a metrizable space, must countable-compact-covering
imply compact-covering? -/
def MichaelCountableCompactCoveringImpliesCompactCovering : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    SeparableSpace X → MetrizableSpace X → MetrizableSpace Y →
    ∀ f : X → Y, (∀ y, IsCompact (f ⁻¹' {y})) →
      IsCountableCompactCovering f → IsCompactCovering f

/-- Michael–Nagami question on quotient `s`-images of metric spaces
[van-mill-reed-1990-open-problems, Ch. 17, Question 2.1, p. 274; pearl-2007-open-problems-ii,
Ch. 4, p. 24; Type A (ZFC)]. Is every Hausdorff quotient `s`-image of a metrizable space also
a compact-covering quotient `s`-image of some metrizable space? -/
def MichaelNagamiQuotientSImageCompactCovering : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], T2Space Y →
    (∃ (X : Type) (_ : TopologicalSpace X) (f : X → Y),
      MetrizableSpace X ∧ IsQuotientMap f ∧ ∀ y, SeparableSpace (f ⁻¹' {y})) →
    ∃ (Z : Type) (_ : TopologicalSpace Z) (g : Z → Y),
      MetrizableSpace Z ∧ IsQuotientMap g ∧ IsCompactCovering g ∧
      ∀ y, SeparableSpace (g ⁻¹' {y})

/-- Fréchet quotient `s`-images of metric spaces [pearl-2007-open-problems-ii, Ch. 4,
Problem 1, p. 24; Type A (ZFC)]. Must every Hausdorff Fréchet–Urysohn quotient `s`-image of a
metrizable space be a compact-covering `s`-image of some metrizable space? -/
def LiuTanakaFrechetQuotientSImageCompactCovering : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], T2Space Y → FrechetUrysohnSpace Y →
    (∃ (X : Type) (_ : TopologicalSpace X) (f : X → Y),
      MetrizableSpace X ∧ IsQuotientMap f ∧ ∀ y, SeparableSpace (f ⁻¹' {y})) →
    ∃ (Z : Type) (_ : TopologicalSpace Z) (g : Z → Y),
      MetrizableSpace Z ∧ IsCompactCovering g ∧ ∀ y, SeparableSpace (g ⁻¹' {y})

/-- Weak bases of weakly first-countable spaces as `k`-networks [pearl-2007-open-problems-ii,
Ch. 4, Problem 9, p. 26; Type A (ZFC)]. In a regular `T₁` weakly first-countable space, is
every weak base (as a family of sets) a `k`-network? -/
def LiuTanakaWeakBaseIsKNetwork : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
    (∃ ℬ : X → Set (Set X), IsWeakBase ℬ ∧ ∀ x, (ℬ x).Countable) →
    ∀ ℬ : X → Set (Set X), IsWeakBase ℬ → IsKNetwork (⋃ x, ℬ x)

/-- Open-and-closed images of compact weakly first-countable spaces
[pearl-2007-open-problems-ii, Ch. 4, Problem 10, p. 26; Type A (ZFC)]. Is every Hausdorff
open-and-closed continuous image of a compact weakly first-countable space weakly
first-countable? -/
def LiuTanakaOpenClosedImageCompactWeaklyFirstCountable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → T2Space Y → IsWeaklyFirstCountable X →
    ∀ f : X → Y, Continuous f → IsOpenMap f → IsClosedMap f → Surjective f →
      IsWeaklyFirstCountable Y

/-- Michael's question on singletons in regular symmetrizable spaces
[pearl-2007-open-problems-ii, Ch. 4, p. 28; encyclopedia-general-topology, e-12, p. 277;
Type A (ZFC)]. Must every singleton in a regular `T₁` symmetrizable space be a `G_δ` set? -/
def MichaelSymmetricSpacePointsGDelta : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X → IsSymmetricSpace X →
    ∀ x : X, IsGδ ({x} : Set X)

/-- Countable powers of symmetrizable spaces [pearl-2007-open-problems-ii, Ch. 4,
Problem 18(2), p. 31; Type A (ZFC)]. If `X` is a regular `T₁` space whose countable power
`X^ω` is symmetrizable, must `X` be first-countable? -/
def LiuTanakaSymmetricCountablePowerFirstCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
    IsSymmetricSpace (ℕ → X) → FirstCountableTopology X

/-- Arhangel'skii's question on Lindelöf symmetrizable spaces [encyclopedia-general-topology,
e-12, p. 278; lin-zhang-2015-point-countable-questions; Type B (Consistency / Independence)].
Must every regular `T₁` Lindelöf symmetrizable space be separable? -/
def ArhangelskiiLindelofSymmetrizableSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
    LindelofSpace X → IsSymmetricSpace X → SeparableSpace X

/-! ## Section 4: `C`-Embedding and `C*`-Embedding -/

/-- `C*`-embedded subsets of first-countable spaces [pearl-2007-open-problems-ii, Ch. 5,
Question 1, p. 35; Type B (Consistency / Independence)]. Does ZFC prove that every
`C*`-embedded subset of a first-countable Tychonoff space is `C`-embedded? -/
def OhtaYamazakiFirstCountableCStarImpliesC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → FirstCountableTopology X →
    ∀ A : Set X, IsCStarEmbedded A → IsCEmbedded A

/-- `C*`-embedded subsets of the Sorgenfrey plane [pearl-2007-open-problems-ii, Ch. 5,
Question 2, p. 36; Type A (ZFC)]. Is every `C*`-embedded subset of the Sorgenfrey plane `𝕊²`
also `C`-embedded in `𝕊²`? -/
def OhtaYamazakiSorgenfreySquareCStarImpliesC : Prop :=
  ∀ A : Set (SorgenfreyLine × SorgenfreyLine), IsCStarEmbedded A → IsCEmbedded A

/-- `C*`-embedded subsets of the Michael line times the irrationals
[pearl-2007-open-problems-ii, Ch. 5, Question 3, p. 36; Type A (ZFC)]. Is every `C*`-embedded
subset of the product of the Michael line and Baire space `ℕ^ℕ` also `C`-embedded? -/
def OhtaYamazakiMichaelTimesIrrationalsCStarImpliesC : Prop :=
  ∀ A : Set (MichaelLine × (ℕ → ℕ)), IsCStarEmbedded A → IsCEmbedded A

/-- Closed `C`-embedded subset times a space [pearl-2007-open-problems-ii, Ch. 5, Question 4,
p. 36; Type A (ZFC)]. If `A` is a closed `C`-embedded subset of a Tychonoff space `X`, `Y` is
Tychonoff, and `A × Y` is `C*`-embedded in `X × Y`, must `A × Y` be `C`-embedded in `X × Y`? -/
def OhtaYamazakiClosedCEmbeddedTimesSpace : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y], T35Space X → T35Space Y →
    ∀ A : Set X, IsClosed A → IsCEmbedded A →
      IsCStarEmbedded (A ×ˢ (univ : Set Y)) → IsCEmbedded (A ×ˢ (univ : Set Y))

/-- Product of two closed `C`-embedded subsets [pearl-2007-open-problems-ii, Ch. 5, Question 5,
p. 36; Type A (ZFC)]. If `A ⊆ X` and `B ⊆ Y` are closed `C`-embedded subsets of Tychonoff
spaces and `A × B` is `C*`-embedded in `X × Y`, must `A × B` be `C`-embedded in `X × Y`? -/
def OhtaYamazakiProductOfTwoClosedCEmbedded : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y], T35Space X → T35Space Y →
    ∀ (A : Set X) (B : Set Y), IsClosed A → IsClosed B → IsCEmbedded A → IsCEmbedded B →
      IsCStarEmbedded (A ×ˢ B) → IsCEmbedded (A ×ˢ B)

/-! ## Section 5: `LΣ(κ)`-Spaces -/

/-- Square of the Double Arrow space in `LΣ(4)` [pearl-2007-open-problems-ii, Ch. 6,
Problem 1, p. 48; Type A (ZFC)]. Since the Double Arrow space is `LΣ(2)`, its square is
`LΣ(≤ 4)`; is it strictly `LΣ(4)` (i.e. not an `LΣ(≤ 3)`-space)? -/
def LSigmaDoubleArrowSquare : Prop :=
  IsLSigmaLeFin (DoubleArrow × DoubleArrow) 4 ∧ ¬ IsLSigmaLeFin (DoubleArrow × DoubleArrow) 3

/-- Topological groups of class `LΣ(≤ n)` [pearl-2007-open-problems-ii, Ch. 6, Problem 4,
p. 48; Type A (ZFC)]. Must every Hausdorff topological group belonging to `LΣ(≤ n)` for some
`n : ℕ` have a countable network? -/
def LSigmaFiniteGroupCountableNetwork : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G], IsTopologicalGroup G → T2Space G →
    (∃ n : ℕ, IsLSigmaLeFin G n) → ∃ 𝒩 : Set (Set G), 𝒩.Countable ∧ IsNetwork 𝒩

/-- `C_p(X)` of class `LΣ(≤ n)` [pearl-2007-open-problems-ii, Ch. 6, Problem 5, p. 48;
Type A (ZFC)]. If `X` is Tychonoff and `C_p(X)` is an `LΣ(≤ n)`-space for some `n : ℕ`, must
`X` have a countable network? -/
def LSigmaCpSpaceCountableNetwork : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∃ n : ℕ, IsLSigmaLeFin (CpSpace X) n) → ∃ 𝒩 : Set (Set X), 𝒩.Countable ∧ IsNetwork 𝒩

/-- Tightness of `LΣ(≤ n)`-spaces [pearl-2007-open-problems-ii, Ch. 6, Problem 11, p. 49;
Type A (ZFC)]. Can a Tychonoff `LΣ(≤ n)`-space (for some `n : ℕ`) have uncountable tightness? -/
def LSigmaCountableTightness : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ),
    T35Space X ∧ IsLSigmaLeFin X n ∧ ℵ₀ < topTightness X

/-- Invariance of `LΣ(≤ ω)` under `t`-equivalence [pearl-2007-open-problems-ii, Ch. 6,
Problem 12, p. 49; Type A (ZFC)]. If Tychonoff spaces `X` and `Y` are `t`-equivalent and `X`
is an `LΣ(≤ ω)`-space, must `Y` also be an `LΣ(≤ ω)`-space? -/
def LSigmaOmegaPreservedByTEquivalence : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y], T35Space X → T35Space Y →
    AreTEquivalent X Y → IsLSigmaLeOmega X → IsLSigmaLeOmega Y

/-- Tkačenko's question on dense metrizable subspaces of compact `LΣ(≤ ω)`-spaces
[pearl-2007-open-problems-ii, Ch. 6, Problem 17, p. 50; Type B (Consistency / Independence)].
Does there exist in ZFC a compact Hausdorff `LΣ(≤ ω)`-space with no dense metrizable
subspace? -/
def TkacenkoCompactLSigmaOmegaDenseMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ IsLSigmaLeOmega X ∧
    ∀ D : Set X, Dense D → ¬ MetrizableSpace D

/-! ## Section 6: Resolvability and Irresolvable Spaces -/

/-- Pavlov / Comfort–García-Ferreira question on regular connected irresolvable spaces
[pearl-2007-open-problems-ii, Ch. 7, Question 1, p. 52; Type A (ZFC)]. Does there exist an
infinite regular `T₁` connected irresolvable space? -/
def PavlovRegularConnectedIrresolvable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ RegularSpace X ∧ T1Space X ∧ ConnectedSpace X ∧ ¬ IsResolvableSpace X

/-- Connected Lindelöf irresolvable space [pearl-2007-open-problems-ii, Ch. 7, Question 2,
p. 52; Type A (ZFC)]. Does there exist an infinite regular `T₁` connected Lindelöf irresolvable
space? -/
def PavlovConnectedLindelofIrresolvable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ RegularSpace X ∧ T1Space X ∧ ConnectedSpace X ∧ LindelofSpace X ∧
    ¬ IsResolvableSpace X

/-- Arhangel'skii–Collins question on regular connected MI-spaces
[pearl-2007-open-problems-ii, Ch. 7, Question 3, p. 52; Type A (ZFC)]. Does there exist an
infinite regular `T₁` connected MI-space? -/
def ArhangelskiiCollinsRegularConnectedMI : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ RegularSpace X ∧ T1Space X ∧ ConnectedSpace X ∧ IsMISpace X

/-- Infinite regular maximal connected space [pearl-2007-open-problems-ii, Ch. 7, Question 4,
p. 52; Type A (ZFC)]. Does there exist an infinite regular `T₁` connected space admitting no
strictly finer connected topology on the same underlying set? -/
def PavlovRegularMaximalConnected : Prop :=
  ∃ (X : Type) (t : TopologicalSpace X),
    Infinite X ∧ @RegularSpace X t ∧ @T1Space X t ∧ @ConnectedSpace X t ∧
    ∀ t' : TopologicalSpace X,
      (∀ U, @IsOpen X t U → @IsOpen X t' U) → @ConnectedSpace X t' → t' = t

/-- Irresolvable topological group in ZFC [pearl-2007-open-problems-ii, Ch. 7, Question 15,
p. 54; Type B (Consistency / Independence)]. Does there exist in ZFC a dense-in-itself
Hausdorff irresolvable topological group? -/
def PavlovIrresolvableTopologicalGroupZfc : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ IsDenseInItself G ∧ ¬ IsResolvableSpace G

/-- Comfort's question on maximal resolvability of countably compact Tychonoff spaces
[pearl-2007-open-problems-ii, Ch. 7, Question 22, p. 55; Type A (ZFC)]. Is every infinite
Tychonoff countably compact space maximally resolvable? -/
def ComfortTychonoffCountablyCompactMaximallyResolvable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Infinite X → T35Space X →
    CountablyCompactSpace X → IsMaximallyResolvable X

/-! ## Section 7: D-Spaces (Surviving Post-2026 Variants) -/

/-- Borges–Wehrly question on monotonically normal paracompact spaces
[pearl-2007-open-problems-ii, Ch. 13, p. 130; Borges–Wehrly 1991; Gruenhage D39;
Type A (ZFC)]. Is every monotonically normal paracompact space a D-space? -/
def BorgesWehrlyMonotonicallyNormalParacompactIsDSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMonotonicallyNormal X → ParacompactSpace X → IsDSpace X

/-- Subparacompact non-D-space [pearl-2007-open-problems-ii, Ch. 13, Question 3, p. 130;
Type A (ZFC)]. Does there exist a regular `T₁` subparacompact space that is not a D-space? -/
def EisworthSubparacompactNonDSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ IsSubparacompact X ∧ ¬ IsDSpace X

/-- Metacompact non-D-space [pearl-2007-open-problems-ii, Ch. 13, Question 3, p. 130;
Type A (ZFC)]. Does there exist a regular `T₁` metacompact space that is not a D-space? -/
def EisworthMetacompactNonDSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ MetacompactSpace X ∧ ¬ IsDSpace X

/-- Screenable Tychonoff spaces as D-spaces [pearl-2007-open-problems-ii, Ch. 13, Question 6,
p. 130; Type A (ZFC)]. Is every screenable Tychonoff space a D-space? -/
def EisworthScreenableTychonoffIsDSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → IsScreenable X → IsDSpace X

/-- Hereditary equality of Lindelöf degree and extent [pearl-2007-open-problems-ii, Ch. 13,
Question 7, p. 130; Type A (ZFC)]. If a regular `T₁` space satisfies `L(Y) = e(Y)` for every
subspace `Y ⊆ X`, must `X` be a D-space? -/
def EisworthEqualLindelofExtentHereditaryIsDSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
    (∀ Y : Set X, topLindelofDegree Y = topExtent Y) → IsDSpace X

/-- Finite union of two D-subspaces [pearl-2007-open-problems-ii, Ch. 13, Question 9, p. 131;
Type A (ZFC)]. If a regular `T₁` space is the union of two D-subspaces, must it be a D-space? -/
def EisworthUnionOfTwoDSubspaces : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
    ∀ A B : Set X, A ∪ B = univ → IsDSpace A → IsDSpace B → IsDSpace X

/-- Countably compact countable union of D-subspaces [pearl-2007-open-problems-ii, Ch. 13,
Question 10, p. 131; Type A (ZFC)]. If a regular `T₁` countably compact space is a countable
union of D-subspaces, must it be compact? -/
def EisworthCountablyCompactCountableUnionDSpaces : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X → CountablyCompactSpace X →
    (∃ A : ℕ → Set X, ⋃ n, A n = univ ∧ ∀ n, IsDSpace (A n)) → CompactSpace X

/-! ## Section 8: Stratifiable Spaces, `M₃ = M₁`, and Generalized Metric Spaces -/

/-- Stratifiable spaces versus `μ`-spaces [pearl-2007-open-problems-ii, Ch. 15, Problem 2,
p. 146; encyclopedia-general-topology, e-12, p. 274; Type A (ZFC)]. Is every stratifiable space
a `μ`-space? -/
def GruenhageStratifiableIsMuSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsStratifiableSpace X → IsMuSpace X

/-- Nagami's question on perfect images of `μ`-spaces [pearl-2007-open-problems-ii, Ch. 15,
Problem 3, p. 147; Type A (ZFC)]. Are `μ`-spaces preserved by perfect mappings onto Hausdorff
spaces? -/
def NagamiMuSpacesPreservedByPerfectMaps : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    IsMuSpace X → T2Space Y →
    ∀ f : X → Y, Continuous f → IsClosedMap f → Surjective f →
      (∀ y, IsCompact (f ⁻¹' {y})) → IsMuSpace Y

/-- Strongly zero-dimensional `M₁`-spaces versus `M₀`-spaces [pearl-2007-open-problems-ii,
Ch. 15, Problem 4, p. 147; Type A (ZFC)]. Is every strongly zero-dimensional `M₁`-space an
`M₀`-space? -/
def GruenhageStronglyZeroDimM1IsM0 : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM1Space X → StronglyZeroDimensional X → IsM0Space X

/-- Whether `C_k(ℙ)` is an `M₁`-space [pearl-2007-open-problems-ii, Ch. 15, Problem 5, p. 148;
Type A (ZFC)]. Is `C_k(ℕ^ℕ)`, the space of continuous real-valued functions on the irrationals
with the compact-open topology, an `M₁`-space? -/
def GruenhageCkIrrationalsIsM1 : Prop :=
  IsM1Space C(ℕ → ℕ, ℝ)

/-- Weak approximation by points (WAP) for `C_k(X)` of Polish spaces
[pearl-2007-open-problems-ii, Ch. 15, Problem 6, p. 148; Type A (ZFC)]. Does `C_k(X)` have the
WAP property whenever `X` is a Polish space? -/
def GruenhageCkPolishHasWAP : Prop :=
  ∀ (X : Type) [TopologicalSpace X], PolishSpace X → HasWAP C(X, ℝ)

/-- Stratifiable `C_k(X)` forces `X` Polish [pearl-2007-open-problems-ii, Ch. 15, Problem 7,
p. 148; Type A (ZFC)]. If `X` is separable metrizable and `C_k(X)` is stratifiable, must `X`
be completely metrizable (Polish)? -/
def GruenhageStratifiableCkImpliesPolish : Prop :=
  ∀ (X : Type) [TopologicalSpace X], SeparableSpace X → MetrizableSpace X →
    IsStratifiableSpace C(X, ℝ) → IsCompletelyMetrizableSpace X

/-- Collectionwise normal symmetrizable spaces [encyclopedia-general-topology, e-12, p. 277;
Type A (ZFC)]. Is every regular `T₁` collectionwise normal symmetrizable space paracompact? -/
def EgtCollectionwiseNormalSymmetrizableParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
    IsCollectionwiseNormal X → IsSymmetricSpace X → ParacompactSpace X

/-- Cosmicity from hereditarily Lindelöf and separable finite powers
[encyclopedia-general-topology, e-12, p. 273; Type B (Consistency / Independence)]. Must a
regular `T₁` space all of whose finite powers are hereditarily Lindelöf and hereditarily
separable be cosmic? -/
def EgtHereditarilyLindelofSeparableFinitePowersCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
    (∀ n : ℕ, HereditarilyLindelofSpace (Fin n → X) ∧ HereditarilySeparableSpace (Fin n → X)) →
    IsCosmicSpace X

/-! ## Section 9: Point-Countable Bases, `MOBI`, Countable Paracompactness, and Dowker Squares -/

/-- The Point-Countable Base Problem (Collins–Roscoe) [van-mill-reed-1990-open-problems,
Ch. 14, Problem 2, p. 242; pearl-2007-open-problems-ii, Ch. 13, p. 133; Type A (ZFC)]. Must
every regular `T₁` space admitting a family satisfying open `(G)` have a point-countable
base? -/
def CollinsRoscoePointCountableBaseProblem : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
    HasOpenG X → HasPointCountableBase X

/-- Acyclic monotone normality problem (Roscoe 1984) [van-mill-reed-1990-open-problems,
Ch. 14, Problem 5, p. 249; Type A (ZFC)]. Is every monotonically normal space acyclically
monotonically normal? -/
def RoscoeAcyclicMonotoneNormality : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMonotonicallyNormal X →
    IsAcyclicallyMonotonicallyNormal X

/-- Metacompactness of `MOBI₄` spaces [van-mill-reed-1990-open-problems, Ch. 12, Problem 8,
p. 227; Type A (ZFC)]. Is every space in `MOBI₄` metacompact? -/
def Mobi4Metacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMOBI4 X → MetacompactSpace X

/-- Preservation of metacompactness by open-compact maps between normal spaces
[van-mill-reed-1990-open-problems, Ch. 12, Problem 9, p. 227; Type A (ZFC)]. Is metacompactness
preserved by open-compact continuous surjections between normal `T₁` spaces? -/
def MobiOpenCompactPreservesMetacompactness : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    NormalSpace X → T1Space X → NormalSpace Y → T1Space Y → MetacompactSpace X →
    ∀ f : X → Y, Continuous f → IsOpenMap f → Surjective f →
      (∀ y, IsCompact (f ⁻¹' {y})) → MetacompactSpace Y

/-- Locally compact, locally connected, countably paracompact Moore spaces
[pearl-2007-open-problems-ii, Ch. 63, Question 3.4, p. 686; encyclopedia-general-topology,
e-12, p. 277; Type A (ZFC)]. Is every locally connected, locally compact, countably
paracompact Moore space metrizable? -/
def GalwayLocallyCompactCountablyParacompactMoore : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    LocallyConnectedSpace X → LocallyCompactSpace X →
    CountablyParacompactSpace X → IsMooreSpace X → MetrizableSpace X

/-- Normal space with a Dowker square in ZFC [pearl-2007-open-problems-ii, Ch. 63,
Question 3.8, p. 686; Type B (Consistency / Independence)]. Does there exist in ZFC a normal
`T₁` space whose square `X × X` is a Dowker space? -/
def GalwayNormalSpaceWithDowkerSquareZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ IsDowkerSpace (X × X)

/-- Monotonically normal space with a Dowker square [pearl-2007-open-problems-ii, Ch. 63,
Question 3.10, p. 686; Type A (ZFC)]. Does there exist a monotonically normal space whose square
is a Dowker space? -/
def GalwayMonotonicallyNormalDowkerSquare : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsMonotonicallyNormal X ∧ IsDowkerSpace (X × X)

/-- Dowker space with a Dowker square [pearl-2007-open-problems-ii, Ch. 63, Question 3.11,
p. 686; Type A (ZFC)]. Does there exist a Dowker space whose square is also a Dowker space? -/
def GalwayDowkerSpaceWithDowkerSquare : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsDowkerSpace X ∧ IsDowkerSpace (X × X)

/-- Collectionwise normal spaces with a sharp base [pearl-2007-open-problems-ii, Ch. 63,
Question 3.12, p. 687; Type A (ZFC)]. Is every collectionwise normal `T₁` space with a sharp
base metrizable? -/
def GalwayCollectionwiseNormalSharpBaseMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T1Space X → IsCollectionwiseNormal X →
    HasSharpBase X → MetrizableSpace X

/-! ## Section 10: Cleavability, Quasi-Uniformities, and Non-Hausdorff Domain Theory -/

/-- Compact spaces cleavable over dimension classes [encyclopedia-general-topology, b-7, p. 53;
Type A (ZFC)]. For every `n : ℕ`, if a compact Hausdorff space `X` is cleavable over a
Hausdorff space of covering dimension at most `n`, must `X` have covering dimension at most
`n`? -/
def ArhangelskiiCompactCleavableOverCoveringDim : Prop :=
  ∀ (n : ℕ) (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → T2Space Y →
    CoveringDimLe n Y → IsCleavableOver X Y → CoveringDimLe n X

/-- Nonsymmetric quasi-uniformity between two distinct uniformities
[pearl-2007-open-problems-ii, Ch. 64, Question 5, p. 694; Type A (ZFC)]. Given distinct
uniformities `𝒰 ⊂ 𝒱` on a set `X`, must there exist a nonsymmetric quasi-uniformity `𝒬` with
`𝒰 ⊆ 𝒬 ⊆ 𝒱`? -/
def KunziNonsymmetricQuasiUniformityBetweenUniformities : Prop :=
  ∀ (X : Type) (𝒰 𝒱 : Filter (X × X)),
    IsSymmetricQuasiUniformity 𝒰 → IsSymmetricQuasiUniformity 𝒱 →
    𝒰 ≠ 𝒱 → (∀ U ∈ 𝒰, U ∈ 𝒱) →
    ∃ 𝒬 : Filter (X × X), IsQuasiUniformity 𝒬 ∧ ¬ IsSymmetricQuasiUniformity 𝒬 ∧
      (∀ U ∈ 𝒰, U ∈ 𝒬) ∧ (∀ U ∈ 𝒬, U ∈ 𝒱)

/-- Preorder-generated complements in the lattice of quasi-uniformities
[pearl-2007-open-problems-ii, Ch. 64, Question 6, p. 695; Type A (ZFC)]. Does every
quasi-uniformity on a set `X` that has a complement in `q(X)` admit a complement generated by
a preorder? -/
def KunziPreorderComplementInQuasiUniformities : Prop :=
  ∀ (X : Type) (𝒬 : Filter (X × X)),
    (∃ 𝒬' : Filter (X × X), AreComplementaryQuasiUniformities 𝒬 𝒬') →
    ∃ 𝒬' : Filter (X × X), AreComplementaryQuasiUniformities 𝒬 𝒬' ∧
      IsPreorderQuasiUniformity 𝒬'

/-- Stabilization of iterated dual topologies [van-mill-reed-1990-open-problems, Ch. 22,
Problem 540, p. 365; Type A (ZFC)]. For every `T₀` space `(X, t)`, does repeatedly taking the
dual topology eventually reach a mutual dual pair (period at most 2) in finitely many steps? -/
def LawsonMisloveIteratedDualTopologyStabilizes : Prop :=
  ∀ (X : Type) (t : TopologicalSpace X), @T0Space X t →
    ∃ n : ℕ, dualTopology^[n + 2] t = dualTopology^[n] t

/-- Core-compact sober topology with prescribed metric patch topology and Fell compactification
[van-mill-reed-1990-open-problems, Ch. 22, Problem 542, p. 367; Type A (ZFC)]. Given a compact
metrizable space `X` and a dense open subset `U ⊆ X`, does `U` admit a core-compact sober
topology whose patch topology equals its subspace topology and whose Fell compactification is
`X`? -/
def LawsonMisloveCoreCompactSoberPatchMetric : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    ∀ U : Set X, IsOpen U → Dense U →
      ∃ t : TopologicalSpace U,
        @IsCoreCompact U t ∧ @IsSoberSpace U t ∧
        patchTopology t = instTopologicalSpaceSubtype ∧
        let ι : U → {F : Set U // @IsClosed U t F} :=
          fun u => ⟨@closure U t {u}, @isClosed_closure U t {u}⟩
        let H := @closure {F : Set U // @IsClosed U t F} (fellTopology t) (range ι)
        ∃ φ : @Homeomorph X H _ (@instTopologicalSpaceSubtype _ (· ∈ H) (fellTopology t)),
          ∀ u : U, (φ u.val).val = ι u

end TopologyByExample.OpenProblems.GeneralAndOrdered
