/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Open Problems from *Open Problems in Topology II* (Chapters 1–17)

This module exhaustively formalizes the remaining genuinely open pure-topology problems from
*Open Problems in Topology II* (E. Pearl, ed., Elsevier, 2007), Chapters 1–17, excluding problems
already formalized in earlier modules of `TopologyByExample.OpenProblems` and problems definitively
settled between 2007 and 2026 (such as Malliaris–Shelah's `𝔭 = 𝔱`, Dow's ZFC nontrivial copy of
`ℕ*` in `ℕ*`, Hrušák–Ramos-García's resolution of Malykhin's problem, Gruenhage's metrizability of
monotonically compact Hausdorff spaces, Avilés–Krupski's Rosenthal compactum outside `LΣ(≤ ω)`, and
Peng's completion of the Scheepers diagram).

Coverage by chapter:
* Ch. 1 (Bennett–Lutzer): generalized ordered spaces, LOTS, monotone covering, Aronszajn lines.
* Ch. 2 (Bonanzinga–Matveev): star-covering properties, `sr`-paracompactness, and property `(a)`.
* Ch. 3 (Georgiou–Iliadis–Mynard): consonance, concordance, and harmonicity on `C(Y, Z)`.
* Ch. 4 (Liu–Tanaka): `k`-networks, `cs*`-networks, weak bases, determining covers, symmetrizable.
* Ch. 5 (Ohta–Yamazaki): `C`-, `C*`-, `U^ω`-, `P^γ`-, `M^γ`-, and `π`-embeddings.
* Ch. 6 (Okunev): `LΣ(κ)`-spaces, `KLΣ(≤ ω)`-spaces, usc images, Alexandroff double.
* Ch. 7 (Pavlov): maximal connected spaces, feebly compact/group/extra resolvability.
* Ch. 8 (Scheepers): point-picking, open-open, moving-off, Banach–Mazur, and ideal games; tactics.
* Ch. 9 (Tsaban): selection principles, `τ`-covers, groupable covers, splittability, sets of reals.
* Ch. 11 (Bagaria): thin-tall locally compact scattered spaces and Baumgartner `LCS(θ)`-structures.
* Ch. 12 (Dow): sequential order of compact Hausdorff and scattered sequential spaces.
* Ch. 13 (Eisworth): hereditarily Lindelöf, weakly `θ`-refinable, and `σ`-metrizable D-spaces.
* Ch. 14 (Farah): Bell's problems on zero-set images and the rectangle algebra over `ℕ*`.
* Ch. 15 (Gruenhage): `M₁`, `M₀`, `μ`-spaces, `EM₃`, and dimension of stratifiable spaces.
* Ch. 16 (Gruenhage–Moore): MacGibbon's convex problem, splitting trees, scattered squares.
* Ch. 17 (Gutev–Nogura): hyperspace selections on `F_n(X)`, `C(X)`, `2^X`, Sorgenfrey well-orders.

Auxiliary predicates are declared as `abbrev` so that every `def` corresponds one-to-one with a
curated open problem.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Opit2Ch01To17

universe u v

/-! ### Auxiliary Predicates (`abbrev`) -/

/-- A topological space `X` is a *LOTS* if its topology is the order topology of a linear order. -/
abbrev IsLots (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ o : LinearOrder X, @OrderTopology X t o.toPreorder

/-- A topological space `X` is *perfect* if every closed subset is a `G_δ` set. -/
abbrev IsPerfectTopSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → IsGδ F

/-- A space `X` has a *`σ`-closed-discrete dense subset*. -/
abbrev HasSigmaClosedDiscreteDense (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ D : ℕ → Set X, (∀ n, IsClosed (D n) ∧ IsDiscrete (D n)) ∧ Dense (⋃ n, D n)

/-- A space `X` has *local density at most `κ`* if each point has a neighborhood of density
`≤ κ`. -/
abbrev HasLocalDensityLe (X : Type u) [TopologicalSpace X] (κ : Cardinal.{u}) : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ topDensity U ≤ κ

/-- A *Souslin line* is a non-separable LOTS with countable cellularity. -/
abbrev IsSouslinLine (X : Type u) [TopologicalSpace X] : Prop :=
  IsLots X ∧ topCellularity X ≤ ℵ₀ ∧ ¬ SeparableSpace X

/-- A space `X` is *weakly perfect* if each closed set contains a dense subset that is `G_δ` in `X`. -/
abbrev IsWeaklyPerfectSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → ∃ D : Set X, IsGδ D ∧ D ⊆ F ∧ closure D = F

/-- A space `X` has a *base of countable order* (Arhangel'skii) if it has a base `ℬ` in which
every strictly decreasing sequence containing `x` forms a local base at `x`. -/
abbrev HasBaseOfCountableOrder (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ∀ (x : X) (b : ℕ → Set X), (∀ n, b n ∈ B ∧ x ∈ b n) →
      (∀ n, b (n + 1) ⊂ b n) → ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, b n ⊆ U

/-- A linear order `o` on `X` is an *Aronszajn line* if `#X = ℵ₁` and `(X, o)` embeds neither
`ω₁`, nor reverse `ω₁`, nor any uncountable subset of `ℝ`. -/
abbrev IsAronszajnOrder (X : Type) (o : LinearOrder X) : Prop :=
  #X = ℵ₁ ∧
  (¬ ∃ f : OmegaOne → X, ∀ a b : OmegaOne, a < b → o.lt (f a) (f b)) ∧
  (¬ ∃ f : OmegaOne → X, ∀ a b : OmegaOne, a < b → o.lt (f b) (f a)) ∧
  ¬ ∃ (S : Set ℝ) (f : S → X), ¬ S.Countable ∧
    ∀ a b : S, a.val < b.val → o.lt (f a) (f b)

/-- A space `X` is *Scott-domain-representable* if it is homeomorphic to the maximal-element
subspace (with the relative Scott topology) of a bounded-complete continuous dcpo. -/
abbrev IsScottDomainRepresentable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (D : Type u) (po : PartialOrder D),
    let isDir (S : Set D) : Prop :=
      S.Nonempty ∧ ∀ a ∈ S, ∀ b ∈ S, ∃ c ∈ S, po.le a c ∧ po.le b c
    let hasSup (S : Set D) (s : D) : Prop :=
      (∀ a ∈ S, po.le a s) ∧ ∀ u : D, (∀ a ∈ S, po.le a u) → po.le s u
    let wayBelow (k d : D) : Prop :=
      ∀ S : Set D, ∀ s : D, isDir S → hasSup S s → po.le d s → ∃ a ∈ S, po.le k a
    let tScott : TopologicalSpace D :=
      { IsOpen := fun U =>
          (∀ a ∈ U, ∀ b : D, po.le a b → b ∈ U) ∧
          ∀ S : Set D, ∀ s : D, isDir S → hasSup S s → s ∈ U → (S ∩ U).Nonempty
        isOpen_univ := ⟨fun _ _ _ _ => trivial, fun _ _ hS _ _ =>
          let ⟨a, ha⟩ := hS.1; ⟨a, ha, trivial⟩⟩
        isOpen_inter := fun _ _ hU hV =>
          ⟨fun a ha b hab => ⟨hU.1 a ha.1 b hab, hV.1 a ha.2 b hab⟩,
           fun S s hS hs hUV =>
            let ⟨a, haS, haU⟩ := hU.2 S s hS hs hUV.1
            let ⟨b, hbS, hbV⟩ := hV.2 S s hS hs hUV.2
            let ⟨c, hcS, hac, hbc⟩ := hS.2 a haS b hbS
            ⟨c, hcS, hU.1 a haU c hac, hV.1 b hbV c hbc⟩⟩
        isOpen_sUnion := fun _ h𝒮 =>
          ⟨fun a ⟨U, hU, haU⟩ b hab => ⟨U, hU, (h𝒮 U hU).1 a haU b hab⟩,
           fun S s hS hs ⟨U, hU, hsU⟩ =>
            let ⟨a, haS, haU⟩ := (h𝒮 U hU).2 S s hS hs hsU
            ⟨a, haS, U, hU, haU⟩⟩ }
    (∀ S : Set D, isDir S → ∃ s : D, hasSup S s) ∧
    (∀ S : Set D, (∃ u : D, ∀ a ∈ S, po.le a u) → ∃ s : D, hasSup S s) ∧
    (∀ d : D, isDir {k : D | wayBelow k d} ∧ hasSup {k : D | wayBelow k d} d) ∧
    Nonempty (@Homeomorph X {d : D // ∀ e : D, po.le d e → e = d} _
      (@instTopologicalSpaceSubtype D _ tScott))

/-- The `n`-th iterated star of a subset `A` with respect to a family `𝒰`. -/
abbrev iteratedStar {X : Type u} : ℕ → Set X → Set (Set X) → Set X
  | 0, A, _ => A
  | n + 1, A, 𝒰 => starSet (iteratedStar n A 𝒰) 𝒰

/-- A space `X` is *discretely star-Lindelöf* if every open cover has a countable closed discrete
subset whose star covers `X`. -/
abbrev IsDiscretelyStarLindelof (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ C : Set X, C.Countable ∧ IsClosed C ∧ IsDiscrete C ∧ starSet C 𝒰 = univ

/-- A space `X` is *`n`-sr-paracompact* (Ponomarev) if for every open cover `𝒰`, the cover
`{St^n({x}, 𝒰) | x ∈ X}` has a locally finite open refinement. -/
abbrev IsIntSrParacompact (X : Type u) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ (ι : Type u) (V : ι → Set X),
      LocallyFinite V ∧ (∀ i, IsOpen (V i) ∧ ∃ x : X, V i ⊆ iteratedStar n {x} 𝒰) ∧
      ⋃ i, V i = univ

/-- A space `X` is *`(n + 1/2)`-sr-paracompact* if for every open cover `𝒰`, the cover
`{St^n(U, 𝒰) | U ∈ 𝒰}` has a locally finite open refinement. -/
abbrev IsHalfSrParacompact (X : Type u) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ (ι : Type u) (V : ι → Set X),
      LocallyFinite V ∧ (∀ i, IsOpen (V i) ∧ ∃ U ∈ 𝒰, V i ⊆ iteratedStar n U 𝒰) ∧
      ⋃ i, V i = univ

/-- A space `X` has *property `(a)`* (Matveev). -/
abbrev HasPropertyA (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∀ D : Set X, Dense D → ∃ E ⊆ D, IsClosed E ∧ IsDiscrete E ∧ starSet E 𝒰 = univ

/-- The Mrówka–Isbell `Ψ(A)` topology on `ℕ ⊕ A` for an almost disjoint family `A ⊆ Set ℕ`. -/
abbrev psiTopology (A : Set (Set ℕ)) : TopologicalSpace (ℕ ⊕ A) :=
  TopologicalSpace.generateFrom
    ({S | ∃ n : ℕ, S = {Sum.inl n}} ∪
     {S | ∃ (a : A) (F : Finset ℕ),
       S = {Sum.inr a} ∪ {p : ℕ ⊕ A | ∃ n ∈ a.val, n ∉ F ∧ p = Sum.inl n}})

/-- The Sierpiński topology on `Bool`, with `{true}` open and `{false}` closed. -/
abbrev sierpinskiTopology : TopologicalSpace Bool :=
  TopologicalSpace.generateFrom { {true} }

/-- The greatest splitting topology `t(C*)` on `C(Y, Z)`. -/
abbrev greatestSplittingTopology (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] :
    TopologicalSpace C(Y, Z) :=
  sInf {t : TopologicalSpace C(Y, Z) |
    ∀ (X : Type) [TopologicalSpace X] (g : X × Y → Z) (hg : Continuous g),
      @Continuous X C(Y, Z) _ t
        (fun x => ⟨fun y => g (x, y),
          hg.comp ((continuous_const : Continuous fun _ : Y => x).prodMk continuous_id)⟩)}

/-- The Isbell topology `t_Is` on `C(Y, Z)`. -/
abbrev isbellTopology (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] :
    TopologicalSpace C(Y, Z) :=
  TopologicalSpace.generateFrom
    {S : Set C(Y, Z) | ∃ (H : Set (Set Y)) (W : Set Z),
      (∀ U ∈ H, IsOpen U) ∧
      (∀ U ∈ H, ∀ V : Set Y, IsOpen V → U ⊆ V → V ∈ H) ∧
      (∀ 𝒰 : Set (Set Y), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 ∈ H →
        ∃ F : Finset (Set Y), (∀ U ∈ F, U ∈ 𝒰) ∧ (⋃ U ∈ F, U) ∈ H) ∧
      IsOpen W ∧ S = {f : C(Y, Z) | {y : Y | f y ∈ W} ∈ H}}

/-- A space `Y` is *`Z`-consonant* if compact-open and Isbell topologies coincide on `C(Y, Z)`. -/
abbrev IsZConsonant (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] : Prop :=
  ContinuousMap.compactOpen = isbellTopology Y Z

/-- A space `Y` is *`Z`-concordant* if Isbell and greatest splitting coincide on `C(Y, Z)`. -/
abbrev IsZConcordant (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] : Prop :=
  isbellTopology Y Z = greatestSplittingTopology Y Z

/-- A space `Y` is *consonant* if it is `Z`-consonant for every space `Z`. -/
abbrev IsConsonantSpace (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ (Z : Type) [TopologicalSpace Z], IsZConsonant Y Z

/-- A space `Y` is *concordant* if it is `Z`-concordant for every space `Z`. -/
abbrev IsConcordantSpace (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ (Z : Type) [TopologicalSpace Z], IsZConcordant Y Z

/-- A space `X` is *Alexandroff* if every point has a smallest open neighborhood. -/
abbrev IsAlexandroffSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ V : Set X, IsOpen V → x ∈ V → U ⊆ V

/-- A space `X` is *locally finite* if every point has a finite open neighborhood. -/
abbrev IsLocallyFiniteSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Finite

/-- A space `X` is a *Michael `q`-space* if every point has a sequence of open neighborhoods
such that any selection of points from them has a cluster point. -/
abbrev IsMichaelQSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ x ∈ U n) ∧
    ∀ s : ℕ → X, (∀ n, s n ∈ U n) → ∃ y : X, MapClusterPt y atTop s

/-- A family `P` of subsets of `X` is a *`cs*`-network* if every convergent sequence `s → x` in an
open `U ∋ x` has an infinite subsequence inside some `A ∈ P` with `A ⊆ U`. -/
abbrev IsCsStarNetwork {X : Type u} [TopologicalSpace X] (P : Set (Set X)) : Prop :=
  ∀ (s : ℕ → X) (x : X) (U : Set X), Tendsto s atTop (𝓝 x) → IsOpen U → x ∈ U →
    ∃ A ∈ P, x ∈ A ∧ A ⊆ U ∧ {n : ℕ | s n ∈ A}.Infinite

/-- The sequential fan topology `S_κ` on `Option (κ × ℕ)`. -/
abbrev seqFanTopology (κ : Type u) : TopologicalSpace (Option (κ × ℕ)) :=
  TopologicalSpace.generateFrom
    ({S | ∃ p : κ × ℕ, S = {some p}} ∪
     {S | ∃ f : κ → ℕ, S = {none} ∪ {x | ∃ i n, f i ≤ n ∧ x = some (i, n)}})

/-- A family `ℬ : X → Set (Set X)` is an Arhangel'skii *weak base* for `X`. -/
abbrev IsWeakBase {X : Type u} [TopologicalSpace X] (ℬ : X → Set (Set X)) : Prop :=
  (∀ x, (ℬ x).Nonempty ∧ (∀ W ∈ ℬ x, x ∈ W) ∧
    ∀ W₁ ∈ ℬ x, ∀ W₂ ∈ ℬ x, ∃ W₃ ∈ ℬ x, W₃ ⊆ W₁ ∩ W₂) ∧
  ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ W ∈ ℬ x, W ⊆ U

/-- A family `ℬ : X → ℕ → Set (Set X)` is an *`ℵ₀`-weak base* (Tanaka). -/
abbrev IsAlephZeroWeakBase {X : Type u} [TopologicalSpace X] (ℬ : X → ℕ → Set (Set X)) : Prop :=
  (∀ x n, (ℬ x n).Nonempty ∧ (∀ W ∈ ℬ x n, x ∈ W) ∧
    ∀ W₁ ∈ ℬ x n, ∀ W₂ ∈ ℬ x n, ∃ W₃ ∈ ℬ x n, W₃ ⊆ W₁ ∩ W₂) ∧
  ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∀ n : ℕ, ∃ W ∈ ℬ x n, W ⊆ U

/-- A space `X` is *`g`-metrizable* if it is regular `T₁` and admits a `σ`-locally-finite weak
base. -/
abbrev IsGMetrizable (X : Type u) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧ ∃ (ℬ : X → Set (Set X)) (P : ℕ → Set (Set X)),
    IsWeakBase ℬ ∧ (⋃ x, ℬ x) = ⋃ n, P n ∧ ∀ n, LocallyFinite (fun A : P n => A.val)

/-- A space `X` is *symmetrizable* if its topology is determined by a symmetric distance. -/
abbrev IsSymmetricSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ d : X → X → ℝ,
    (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = 0 ↔ x = y) ∧ (∀ x y, d x y = d y x) ∧
    ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ ε : ℝ, 0 < ε ∧ {y : X | d x y < ε} ⊆ U

/-- A family `F : ι → Set X` is *hereditarily closure-preserving (HCP)*. -/
abbrev IsHcpFamily {X : Type u} [TopologicalSpace X] {ι : Type v} (F : ι → Set X) : Prop :=
  ∀ H : ι → Set X, (∀ i, H i ⊆ F i) → IsClosurePreserving H

/-- A family `F : Set (Set X)` is *compact-finite* if every compact set meets only finitely many
members of `F`. -/
abbrev IsCompactFiniteFamily {X : Type u} [TopologicalSpace X] (F : Set (Set X)) : Prop :=
  ∀ K : Set X, IsCompact K → {A ∈ F | (K ∩ A).Nonempty}.Finite

/-- A space `X` is *`k`-semistratifiable* (Lutzer). -/
abbrev IsKSemistratifiable (X : Type u) [TopologicalSpace X] : Prop :=
  T1Space X ∧ ∃ S : ℕ → Set X → Set X,
    (∀ n U, IsOpen U → IsClosed (S n U)) ∧
    (∀ U, IsOpen U → ⋃ n, S n U = U) ∧
    (∀ n U V, IsOpen U → IsOpen V → U ⊆ V → S n U ⊆ S n V) ∧
    ∀ K U : Set X, IsCompact K → IsOpen U → K ⊆ U → ∃ n, K ⊆ S n U

/-- A cover `ℱ` of `X` is a *determining cover* if a set is open iff its trace on each member of
`ℱ` is open. -/
abbrev IsDeterminingCover {X : Type u} [TopologicalSpace X] (ℱ : Set (Set X)) : Prop :=
  ⋃₀ ℱ = univ ∧
    ∀ U : Set X, IsOpen U ↔ ∀ P ∈ ℱ, IsOpen ((Subtype.val : P → X) ⁻¹' U)

/-- A space `X` is an *`A`-space* (Michael). -/
abbrev IsASpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (A : ℕ → Set X), Antitone A → (∀ n, x ∈ closure (A n \ {x})) →
    ∃ B : ℕ → Set X, (∀ n, IsClosed (B n) ∧ B n ⊆ A n) ∧ ¬ IsClosed (⋃ n, B n)

/-- A space `X` is *`k_ω`* if it has a countable determining cover by compact subsets. -/
abbrev IsKOmegaSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ ℱ : Set (Set X), ℱ.Countable ∧ (∀ K ∈ ℱ, IsCompact K) ∧ IsDeterminingCover ℱ

/-- A space `X` is *locally `k_ω`* if every point has a closed `k_ω`-neighborhood. -/
abbrev IsLocallyKOmega (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsKOmegaSpace (closure U)

/-- A subset `A ⊆ X` is *`U^ω`-embedded* if every continuous function on `A` is dominated by one
on `X`. -/
abbrev IsUOmegaEmbedded {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∀ g : C(A, ℝ), ∃ f : C(X, ℝ), ∀ a : A, g a ≤ f a

/-- An open cover `𝒰` of `X` is *normal* if it is refined by a locally finite cozero-set cover. -/
abbrev IsNormalOpenCover {X : Type u} [TopologicalSpace X] (𝒰 : Set (Set X)) : Prop :=
  (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ ∧
    ∃ (ι : Type u) (V : ι → Set X),
      LocallyFinite V ∧ (∀ i, IsCozeroSet (V i) ∧ ∃ U ∈ 𝒰, V i ⊆ U) ∧ ⋃ i, V i = univ

/-- A subset `A ⊆ X` is *`P^κ`-embedded* if every normal open cover of `A` of cardinality `≤ κ`
is refined by the trace of a normal open cover of `X`. -/
abbrev IsPGammaEmbedded {X : Type u} [TopologicalSpace X] (A : Set X) (κ : Cardinal.{u}) : Prop :=
  ∀ 𝒰 : Set (Set A), IsNormalOpenCover 𝒰 → #𝒰 ≤ κ →
    ∃ 𝒱 : Set (Set X), IsNormalOpenCover 𝒱 ∧
      ∀ V ∈ 𝒱, ∃ U ∈ 𝒰, (Subtype.val : A → X) ⁻¹' V ⊆ U

/-- A subset `A ⊆ X` is *`P`-embedded* if it is `P^κ`-embedded for every cardinal `κ`. -/
abbrev IsPEmbedded {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∀ κ : Cardinal.{u}, IsPGammaEmbedded A κ

/-- A space `X` is a *paracompact `M`-space* (equivalently, admits a perfect map onto a
metrizable space). -/
abbrev IsParacompactMSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∃ (M : Type u) (_ : TopologicalSpace M) (f : X → M),
    MetrizableSpace M ∧ IsPerfectMap f

/-- A subset `A ⊆ X` is *`π`-embedded* if `A × Y` is `C*`-embedded in `X × Y` for every Tychonoff
space `Y`. -/
abbrev IsPiEmbedded {X : Type} [TopologicalSpace X] (A : Set X) : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], T35Space Y →
    IsCStarEmbedded (A ×ˢ (univ : Set Y))

/-- A space `Y` is a *metrizable absolute retract (`AR`)*. -/
abbrev IsMetricAR (Y : Type) [TopologicalSpace Y] : Prop :=
  MetrizableSpace Y ∧ ∀ (Z : Type) [TopologicalSpace Z] (F : Set Z),
    MetrizableSpace Z → IsClosed F → ∀ f : C(F, Y), ∃ g : C(Z, Y), ∀ x : F, g x = f x

/-- A subset `A ⊆ X` is *`M^κ`-embedded* (Sennott) if every continuous map into a metrizable `AR`
of weight `≤ κ` extends to `X`. -/
abbrev IsMGammaEmbedded {X : Type} [TopologicalSpace X] (A : Set X) (κ : Cardinal.{0}) : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsMetricAR Y → topWeight Y ≤ κ →
    ∀ f : C(A, Y), ∃ g : C(X, Y), ∀ a : A, g a = f a

/-- A family `φ : ι → C(X, ℝ)` is a *point-finite partition of unity* on `X`. -/
abbrev IsPointFinitePartitionOfUnity {X : Type u} [TopologicalSpace X] {ι : Type v}
    (φ : ι → C(X, ℝ)) : Prop :=
  (∀ i x, 0 ≤ φ i x) ∧
  ∀ x : X, ∃ F : Finset ι, (∀ i, φ i x ≠ 0 → i ∈ F) ∧ F.sum (fun i => φ i x) = 1

/-- A family `φ : ι → C(X, ℝ)` is a *locally finite partition of unity* on `X`. -/
abbrev IsLocallyFinitePartitionOfUnity {X : Type u} [TopologicalSpace X] {ι : Type v}
    (φ : ι → C(X, ℝ)) : Prop :=
  IsPointFinitePartitionOfUnity φ ∧ LocallyFinite (fun i => {x : X | φ i x ≠ 0})

/-- A subset `A ⊆ X` is *`P^κ(locally finite)`-embedded* (Dydak). -/
abbrev IsPGammaLocFinEmbedded {X : Type} [TopologicalSpace X] (A : Set X) (κ : Cardinal.{0}) :
    Prop :=
  ∀ (ι : Type) (φ : ι → C(A, ℝ)), #ι ≤ κ → IsLocallyFinitePartitionOfUnity φ →
    ∃ ψ : ι → C(X, ℝ), IsLocallyFinitePartitionOfUnity ψ ∧ ∀ i (a : A), ψ i a = φ i a

/-- A subset `A ⊆ X` is *`P^κ(point-finite)`-embedded* (Dydak). -/
abbrev IsPGammaPointFinEmbedded {X : Type} [TopologicalSpace X] (A : Set X) (κ : Cardinal.{0}) :
    Prop :=
  ∀ (ι : Type) (φ : ι → C(A, ℝ)), #ι ≤ κ → IsPointFinitePartitionOfUnity φ →
    ∃ ψ : ι → C(X, ℝ), IsPointFinitePartitionOfUnity ψ ∧ ∀ i (a : A), ψ i a = φ i a

/-- A space `X` is an *`LΣ(≤ n)`-space* (Kubiś–Okunev–Szeptycki). -/
abbrev IsLSigmaLeFin (X : Type u) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∃ (M : Type u) (_ : TopologicalSpace M), SecondCountableTopology M ∧
    ∃ Φ : M → Set X, (⋃ m, Φ m = univ) ∧
      (∀ m, IsCompact (Φ m) ∧ (Φ m).Finite ∧ (Φ m).ncard ≤ n) ∧
      (∀ U : Set X, IsOpen U → IsOpen {m : M | Φ m ⊆ U})

/-- A space `X` is an *`LΣ(< ω)`-space* (finite-valued usc image of a second-countable space). -/
abbrev IsLSigmaFin (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (M : Type u) (_ : TopologicalSpace M), SecondCountableTopology M ∧
    ∃ Φ : M → Set X, (⋃ m, Φ m = univ) ∧
      (∀ m, IsCompact (Φ m) ∧ (Φ m).Finite) ∧
      (∀ U : Set X, IsOpen U → IsOpen {m : M | Φ m ⊆ U})

/-- A space `X` is an *`LΣ(≤ ω)`-space* (compact second-countable valued usc image). -/
abbrev IsLSigmaLeOmega (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (M : Type u) (_ : TopologicalSpace M), SecondCountableTopology M ∧
    ∃ Φ : M → Set X, (⋃ m, Φ m = univ) ∧
      (∀ m, IsCompact (Φ m) ∧ SecondCountableTopology (Φ m)) ∧
      (∀ U : Set X, IsOpen U → IsOpen {m : M | Φ m ⊆ U})

/-- A space `X` is a *`KLΣ(≤ ω)`-space* (compact metrizable domain and compact metrizable
values under an upper semicontinuous map). -/
abbrev IsKLSigmaLeOmega (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (M : Type u) (_ : TopologicalSpace M), CompactSpace M ∧ MetrizableSpace M ∧
    ∃ Φ : M → Set X, (⋃ m, Φ m = univ) ∧
      (∀ m, IsCompact (Φ m) ∧ MetrizableSpace (Φ m)) ∧
      (∀ U : Set X, IsOpen U → IsOpen {m : M | Φ m ⊆ U})

/-- The Alexandroff double topology on `X × Bool`. -/
abbrev alexandroffDoubleTopology (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (X × Bool) :=
  TopologicalSpace.generateFrom
    ({S | ∃ x : X, S = {(x, true)}} ∪
     {S | ∃ (U : Set X) (F : Finset X), IsOpen U ∧
       S = (U ×ˢ (univ : Set Bool)) \ (fun x => (x, true)) '' (F : Set X)})

/-- A space `X` is *crowded* (dense-in-itself) if it has no isolated points. -/
abbrev IsCrowded (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ¬ IsOpen ({x} : Set X)

/-- A space `X` is *Baire* if every countable intersection of dense open sets is dense. -/
abbrev IsBaireSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ Dense (U n)) → Dense (⋂ n, U n)

/-- A space `X` is *feebly compact* if every locally finite family of nonempty open sets is
finite. -/
abbrev IsFeeblyCompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (ι : Type u) (U : ι → Set X),
    (∀ i, IsOpen (U i) ∧ (U i).Nonempty) → LocallyFinite U → Finite ι

/-- A space `X` is *nodec* if every nowhere dense subset is discrete. -/
abbrev IsNodecSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, IsNowhereDense A → IsDiscrete A

/-- A space `X` is *isodyne* if every nonempty open subset has cardinality `#X`. -/
abbrev IsIsodyneSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ U : Set X, IsOpen U → U.Nonempty → #U = #X

/-- A space `X` is *maximally resolvable* if it is `Δ(X)`-resolvable. -/
abbrev IsMaximallyResolvable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ κ : Type u,
    (∀ U : Set X, IsOpen U → U.Nonempty → #κ ≤ #U) ∧
    (∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ #U ≤ #κ) ∧
    IsKappaResolvable X κ

/-- A space `X` is *extraresolvable* (Malykhin) if it admits `> Δ(X)` dense subsets whose
pairwise intersections are nowhere dense. -/
abbrev IsExtraresolvable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (ι : Type u) (D : ι → Set X),
    (∀ i, Dense (D i)) ∧
    (∀ i j, i ≠ j → IsNowhereDense (D i ∩ D j)) ∧
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ #U < #ι

/-- A space `X` is *strongly extraresolvable* (Comfort–García-Ferreira) if it admits `> Δ(X)` dense
subsets whose pairwise intersections have cardinality strictly less than `nwd(X)`. -/
abbrev IsStronglyExtraresolvable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (ι : Type u) (D : ι → Set X),
    (∀ i, Dense (D i)) ∧
    (∀ i j, i ≠ j → ∀ A : Set X, ¬ IsNowhereDense A → #((D i ∩ D j : Set X)) < #A) ∧
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ #U < #ι

/-- Player ONE has a winning strategy in the selection game `G₁(𝒜, ℬ)` on move type `α`. -/
abbrev OneWinsG1 {α : Type u} (𝒜 ℬ : Set (Set α)) : Prop :=
  ∃ σ : ∀ n : ℕ, (Fin n → α) → Set α,
    (∀ (n : ℕ) (h : Fin n → α), σ n h ∈ 𝒜) ∧
    ∀ t : ℕ → α, (∀ n : ℕ, t n ∈ σ n (fun i => t i.val)) → range t ∉ ℬ

/-- Player TWO has a winning strategy in the selection game `G₁(𝒜, ℬ)` on move type `α`. -/
abbrev TwoWinsG1 {α : Type u} (𝒜 ℬ : Set (Set α)) : Prop :=
  ∃ τ : ∀ n : ℕ, (Fin (n + 1) → Set α) → α,
    ∀ A : ℕ → Set α, (∀ n, A n ∈ 𝒜) →
      (∀ n : ℕ, τ n (fun i => A i.val) ∈ A n) ∧
      range (fun n => τ n (fun i => A i.val)) ∈ ℬ

/-- Player ONE has a winning strategy in the inhomogeneous game `G₁((𝒜_n), ℬ)`. -/
abbrev OneWinsG1Seq {α : Type u} (𝒜 : ℕ → Set (Set α)) (ℬ : Set (Set α)) : Prop :=
  ∃ σ : ∀ n : ℕ, (Fin n → α) → Set α,
    (∀ (n : ℕ) (h : Fin n → α), σ n h ∈ 𝒜 n) ∧
    ∀ t : ℕ → α, (∀ n : ℕ, t n ∈ σ n (fun i => t i.val)) → range t ∉ ℬ

/-- Open covers for the Rothberger game, including the empty cover of the empty space. -/
abbrev rothbergerGameCovers (X : Type) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 | (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ}

/-- Player TWO has a winning strategy in the transfinite game `G₁^γ(𝒜, ℬ)` of ordinal length
`γ`. -/
abbrev TwoWinsG1Ord {α : Type} (γ : Ordinal.{0}) (𝒜 ℬ : Set (Set α)) : Prop :=
  ∃ τ : ∀ i : γ.ToType, ({j : γ.ToType // j ≤ i} → Set α) → α,
    ∀ A : γ.ToType → Set α, (∀ i, A i ∈ 𝒜) →
      (∀ i : γ.ToType, τ i (fun j => A j.val) ∈ A i) ∧
      range (fun i => τ i (fun j => A j.val)) ∈ ℬ

/-- Player ONE has a winning strategy in the Banach–Mazur game `BM(X)`. -/
abbrev OneWinsBM (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ σ : ∀ n : ℕ, (Fin n → Set X) → Set X,
    (IsOpen (σ 0 (fun i => i.elim0)) ∧ (σ 0 (fun i => i.elim0)).Nonempty) ∧
    (∀ (n : ℕ) (h : Fin (n + 1) → Set X),
      (∀ i, IsOpen (h i) ∧ (h i).Nonempty) →
      IsOpen (σ (n + 1) h) ∧ (σ (n + 1) h).Nonempty ∧
        σ (n + 1) h ⊆ h ⟨n, Nat.lt_succ_self n⟩) ∧
    ∀ T : ℕ → Set X,
      (∀ n, IsOpen (T n) ∧ (T n).Nonempty ∧ T n ⊆ σ n (fun i => T i.val)) →
      (⋂ n, T n) = ∅

/-- Player TWO has a winning strategy in the Banach–Mazur game `BM(X)`. -/
abbrev TwoWinsBM (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → Set X,
    (∀ (n : ℕ) (h : Fin (n + 1) → Set X),
      (∀ i, IsOpen (h i) ∧ (h i).Nonempty) →
      IsOpen (τ n h) ∧ (τ n h).Nonempty ∧ τ n h ⊆ h ⟨n, Nat.lt_succ_self n⟩) ∧
    ∀ O : ℕ → Set X,
      (∀ n, IsOpen (O n) ∧ (O n).Nonempty) →
      (∀ n, O (n + 1) ⊆ τ n (fun i => O i.val)) →
      (⋂ n, τ n (fun i => O i.val)).Nonempty

/-- Player TWO has a winning `(k + 1)`-tactic in `BM(X)`. -/
abbrev TwoWinsBMKTactic (X : Type u) [TopologicalSpace X] (k : ℕ) : Prop :=
  ∃ τ : (Fin (k + 1) → Option (Set X)) → Set X,
    (∀ h : Fin (k + 1) → Option (Set X), ∀ U : Set X,
      h ⟨0, Nat.zero_lt_succ k⟩ = some U → IsOpen U → U.Nonempty →
      IsOpen (τ h) ∧ (τ h).Nonempty ∧ τ h ⊆ U) ∧
    ∀ O : ℕ → Set X,
      (∀ n, IsOpen (O n) ∧ (O n).Nonempty) →
      (∀ n, O (n + 1) ⊆ τ (fun i : Fin (k + 1) =>
        if i.val ≤ n then some (O (n - i.val)) else none)) →
      (⋂ n, τ (fun i : Fin (k + 1) =>
        if i.val ≤ n then some (O (n - i.val)) else none)).Nonempty

/-- The family `Ω_x` of subsets of `X` having `x` as an accumulation point. -/
abbrev pointClusterFamilies {X : Type u} [TopologicalSpace X] (x : X) : Set (Set X) :=
  {D : Set X | x ∈ closure D \ D}

/-- The family `Γ_x` of subsets of `X` converging to `x` (cofinitely in every neighborhood). -/
abbrev pointConvergeFamilies {X : Type u} [TopologicalSpace X] (x : X) : Set (Set X) :=
  {D : Set X | ∀ U : Set X, IsOpen U → x ∈ U → (D \ U).Finite}

/-- The family `Ω*_∞` of compact-avoiding families of nonempty compact subsets of `X`. -/
abbrev compactAvoidingFamilies (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {ℱ | (∀ K ∈ ℱ, IsCompact K ∧ K.Nonempty) ∧
    ∀ L : Set X, IsCompact L → ∃ K ∈ ℱ, Disjoint L K}

/-- The family `Γ*_∞` of locally finite compact-avoiding families of nonempty compact sets. -/
abbrev locallyFiniteCompactFamilies (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {ℱ ∈ compactAvoidingFamilies X | LocallyFinite (fun K : ℱ => K.val)}

/-- The family `𝒟_open` of families of nonempty non-dense open sets with dense union. -/
abbrev openDenseFamilies (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 | (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty ∧ ¬ Dense U) ∧ Dense (⋃₀ 𝒰)}

/-- The family `𝒟_Ω` of `ω`-dense families of nonempty non-dense open sets. -/
abbrev omegaOpenDenseFamilies (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 ∈ openDenseFamilies X | ∀ F : Finset (Set X),
    (∀ V ∈ F, IsOpen V ∧ V.Nonempty) → ∃ U ∈ 𝒰, ∀ V ∈ F, (U ∩ V).Nonempty}

/-- The family `𝒦` of families of nonempty non-dense open sets whose closures cover `X`. -/
abbrev kOpenFamilies (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 ∈ openDenseFamilies X | (⋃ U ∈ 𝒰, closure U) = univ}

/-- The family `𝒦_Ω` of families of nonempty non-dense open sets whose closures `ω`-cover `X`. -/
abbrev kOmegaOpenFamilies (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 ∈ kOpenFamilies X | ∀ F : Finset X, ∃ U ∈ 𝒰, (F : Set X) ⊆ closure U}

/-- The box-product topology on `ι → X`. -/
abbrev boxPowerTopology (ι : Type v) (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (ι → X) :=
  TopologicalSpace.generateFrom
    {S : Set (ι → X) | ∃ U : ι → Set X, (∀ i, IsOpen (U i)) ∧ S = Set.pi univ U}

/-- A family `ℐ ⊆ Set S` is a *free ideal* on `S`. -/
abbrev IsFreeIdeal {S : Type u} (ℐ : Set (Set S)) : Prop :=
  ∅ ∈ ℐ ∧ univ ∉ ℐ ∧ (∀ A ∈ ℐ, ∀ B ⊆ A, B ∈ ℐ) ∧
  (∀ A ∈ ℐ, ∀ B ∈ ℐ, A ∪ B ∈ ℐ) ∧ ∀ x : S, {x} ∈ ℐ

/-- The `σ`-completion `⟨ℐ⟩` of an ideal `ℐ` (countable unions of members of `ℐ`). -/
abbrev sigmaCompletion {S : Type u} (ℐ : Set (Set S)) : Set (Set S) :=
  {M : Set S | ∃ f : ℕ → Set S, (∀ n, f n ∈ ℐ) ∧ M = ⋃ n, f n}

/-- Player TWO has a winning `(k + 1)`-tactic in the monotonic ideal game `MG(ℐ)`. -/
abbrev TwoWinsMGKTactic {S : Type u} (ℐ : Set (Set S)) (k : ℕ) : Prop :=
  ∃ τ : (Fin (k + 1) → Option (Set S)) → Set S,
    (∀ h, τ h ∈ ℐ) ∧
    ∀ O : ℕ → Set S, (∀ n, O n ∈ sigmaCompletion ℐ) → (∀ n, O n ⊂ O (n + 1)) →
      (⋃ n, O n) ⊆ ⋃ n, τ (fun i : Fin (k + 1) =>
        if i.val ≤ n then some (O (n - i.val)) else none)

/-- Player TWO has a winning coding strategy in the weakly monotonic ideal game `WMG(ℐ)`. -/
abbrev TwoWinsWMGCoding {S : Type u} (ℐ : Set (Set S)) : Prop :=
  ∃ τ : Set S → Option (Set S) → Set S,
    (∀ O T, τ O T ∈ ℐ) ∧
    ∀ O : ℕ → Set S, (∀ n, O n ∈ sigmaCompletion ℐ) → (∀ n, O n ⊆ O (n + 1)) →
      ∃ T : ℕ → Set S, T 0 = τ (O 0) none ∧ (∀ n, T (n + 1) = τ (O (n + 1)) (some (T n))) ∧
        (⋃ n, O n) ⊆ ⋃ n, T n

/-- A subset `B ⊆ X` is *Borel* (in the `σ`-algebra generated by open sets). -/
abbrev IsBorelSet {X : Type u} [TopologicalSpace X] (B : Set X) : Prop :=
  ∀ 𝒮 : Set (Set X), (∀ U, IsOpen U → U ∈ 𝒮) → (∀ A ∈ 𝒮, Aᶜ ∈ 𝒮) →
    (∀ f : ℕ → Set X, (∀ n, f n ∈ 𝒮) → (⋃ n, f n) ∈ 𝒮) → B ∈ 𝒮

/-- Open `τ`-covers of `X` (Tsaban). -/
abbrev tauCovers (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 | IsOpenCover 𝒰 ∧ (∀ x : X, {U ∈ 𝒰 | x ∈ U}.Infinite) ∧
    ∀ x y : X, {U ∈ 𝒰 | x ∈ U ∧ y ∉ U}.Finite ∨ {U ∈ 𝒰 | y ∈ U ∧ x ∉ U}.Finite}

/-- Open large covers `Λ` of `X`. -/
abbrev largeCovers (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 | IsOpenCover 𝒰 ∧ ∀ x : X, {U ∈ 𝒰 | x ∈ U}.Infinite}

/-- Borel `ω`-covers of `X`: countable Borel `ω`-covers. -/
abbrev borelOmegaCovers (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 | IsOmegaCover 𝒰 ∧ 𝒰.Countable ∧ ∀ U ∈ 𝒰, IsBorelSet U}

/-- Borel `γ`-covers of `X`: countable Borel `γ`-covers. -/
abbrev borelGammaCovers (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 | IsGammaCover 𝒰 ∧ 𝒰.Countable ∧ ∀ U ∈ 𝒰, IsBorelSet U}

/-- Borel `τ`-covers of `X`: countable Borel `τ`-covers. -/
abbrev borelTauCovers (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 | IsCover 𝒰 ∧ 𝒰.Countable ∧ (∀ U ∈ 𝒰, IsBorelSet U) ∧
    (∀ x : X, {U ∈ 𝒰 | x ∈ U}.Infinite) ∧
    ∀ x y : X, {U ∈ 𝒰 | x ∈ U ∧ y ∉ U}.Finite ∨ {U ∈ 𝒰 | y ∈ U ∧ x ∉ U}.Finite}

/-- Splittability principle `Split(𝒜, ℬ)`. -/
abbrev SplitCovers {X : Type u} (𝒜 ℬ : Set (Set (Set X))) : Prop :=
  ∀ 𝒰 ∈ 𝒜, ∃ 𝒰₁ 𝒰₂ : Set (Set X),
    Disjoint 𝒰₁ 𝒰₂ ∧ 𝒰₁ ∪ 𝒰₂ = 𝒰 ∧ (∃ 𝒱₁ ⊆ 𝒰₁, 𝒱₁ ∈ ℬ) ∧ (∃ 𝒱₂ ⊆ 𝒰₂, 𝒱₂ ∈ ℬ)

/-- A subset `X ⊆ ℝ` has *Hausdorff dimension zero* (formulated using integer powers via
`d_n ≤ t_n^m` so `∑ d_n^{1/m} < ε` for every positive integer `m`). -/
abbrev IsHausdorffDimZeroReal (X : Set ℝ) : Prop :=
  ∀ (m : ℕ), 0 < m → ∀ ε : ℝ, 0 < ε →
    ∃ c r t : ℕ → ℝ,
      (∀ n, 0 ≤ r n ∧ 0 ≤ t n ∧ r n ≤ (t n) ^ m) ∧
      X ⊆ ⋃ n, Metric.ball (c n) (r n) ∧
      ∀ k : ℕ, (Finset.range k).sum t < ε

/-- A subset `Z ⊆ ℝ × ℝ` has *Hausdorff dimension zero*. -/
abbrev IsHausdorffDimZeroPlane (Z : Set (ℝ × ℝ)) : Prop :=
  ∀ (m : ℕ), 0 < m → ∀ ε : ℝ, 0 < ε →
    ∃ (c : ℕ → ℝ × ℝ) (r t : ℕ → ℝ),
      (∀ n, 0 ≤ r n ∧ 0 ≤ t n ∧ r n ≤ (t n) ^ m) ∧
      Z ⊆ ⋃ n, Metric.ball (c n) (r n) ∧
      ∀ k : ℕ, (Finset.range k).sum t < ε

/-- Lebesgue measure zero in `ℝ`. -/
abbrev IsRealNull (N : Set ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ a b : ℕ → ℝ, (∀ n, a n ≤ b n) ∧ N ⊆ ⋃ n, Ioo (a n) (b n) ∧
    ∀ k : ℕ, (Finset.range k).sum (fun n => b n - a n) < ε

/-- Haar measure zero in `{0, 1}^ℕ`. -/
abbrev IsCantorNull (N : Set (ℕ → Bool)) : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ (s : ℕ → Finset ℕ) (v : ℕ → ℕ → Bool),
      N ⊆ ⋃ n, {x : ℕ → Bool | ∀ i ∈ s n, x i = v n i} ∧
      ∀ k : ℕ, (Finset.range k).sum (fun n => ((1 : ℝ) / 2) ^ (s n).card) < ε

/-- `r : ℝ` is the binary expansion real value `∑ x(i) / 2^{i+1}` of `x : ℕ → Bool`. -/
abbrev IsBinaryExpansionOf (x : ℕ → Bool) (r : ℝ) : Prop :=
  ∀ n : ℕ,
    (Finset.range n).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0) ≤ r ∧
    r ≤ (Finset.range n).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0) +
      ((1 : ℝ) / 2) ^ n

/-- Membership in the `α`-th iterated sequential closure of `A` in `X`. -/
abbrev InSeqClosureOrd {X : Type u} [TopologicalSpace X] (A : Set X) (α : Ordinal.{0}) (x : X) :
    Prop :=
  ∀ F : Ordinal.{0} → Set X,
    A ⊆ F 0 →
    (∀ β, seqClosureStep (F β) ⊆ F (β + 1)) →
    (∀ γ, γ ≠ 0 → (∀ β < γ, β + 1 < γ) → (⋃ β ∈ Iio γ, F β) ⊆ F γ) →
    x ∈ F α

/-- A sequential space `X` has exact *sequential order* `α`. -/
abbrev HasExactSeqOrder (X : Type u) [TopologicalSpace X] (α : Ordinal.{0}) : Prop :=
  (∀ A : Set X, ∀ x ∈ closure A, InSeqClosureOrd A α x) ∧
  ∀ β < α, ∃ A : Set X, ∃ x ∈ closure A, ¬ InSeqClosureOrd A β x

/-- A space `X` is *weakly `θ`-refinable*. -/
abbrev IsWeaklyThetaRefinable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, ∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧
      (⋃ n, ⋃₀ 𝒱 n = univ) ∧
      ∀ x : X, ∃ n : ℕ, (∃ V ∈ 𝒱 n, x ∈ V) ∧ {V ∈ 𝒱 n | x ∈ V}.Finite

/-- A space `X` is a *`μ`-space* (Nagami). -/
abbrev IsMuSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (Y : ℕ → Type u) (_ : ∀ n, TopologicalSpace (Y n)),
    (∀ n, ParacompactSpace (Y n) ∧ T2Space (Y n) ∧
      ∃ F : ℕ → Set (Y n), (∀ k, IsClosed (F k) ∧ MetrizableSpace (F k)) ∧ ⋃ k, F k = univ) ∧
    ∃ f : X → (∀ n, Y n), IsEmbedding f

/-- A space `X` is an *`M₀`-space* (regular `T₁` with a `σ`-closure-preserving clopen base). -/
abbrev IsM0Space (X : Type u) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧
    ∃ (ι : ℕ → Type u) (B : ∀ n, ι n → Set X),
      (∀ n, IsClosurePreserving (B n) ∧ ∀ i, IsClopen (B n i)) ∧
      IsTopologicalBasis (⋃ n, range (B n))

/-- Membership in the rectangle Boolean algebra of `Set (ℕ → ℕ)` generated by products
`∏_n A_n`. -/
abbrev InRectangleAlgebra (S : Set (ℕ → ℕ)) : Prop :=
  ∀ 𝒜 : Set (Set (ℕ → ℕ)),
    (∀ A : ℕ → Set ℕ, Set.pi univ A ∈ 𝒜) →
    (∀ U ∈ 𝒜, Uᶜ ∈ 𝒜) →
    (∀ U ∈ 𝒜, ∀ V ∈ 𝒜, U ∩ V ∈ 𝒜) →
    S ∈ 𝒜

/-- The Stone space of the rectangle Boolean algebra on `ℕ^ℕ`, as a closed subspace of
`{S // InRectangleAlgebra S} → Bool`. -/
abbrev RectangleStoneSpace : Type :=
  {u : {S : Set (ℕ → ℕ) // InRectangleAlgebra S} → Bool //
    (∀ S, S.val = ∅ → u S = false) ∧
    (∀ S, S.val = univ → u S = true) ∧
    (∀ S T, T.val = S.valᶜ → u T = !u S) ∧
    (∀ S T W, W.val = S.val ∩ T.val → u W = (u S && u T))}

/-- A space `X` is *functionally countable* if every continuous real-valued function on `X` has
countable range. -/
abbrev IsFunctionallyCountable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ f : C(X, ℝ), (range f).Countable

/-- `X` admits a continuous Vietoris selection on `2^X`. -/
abbrev HasVietorisSelection (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ s : VietorisHyperspace X → X, Continuous s ∧ ∀ F, s F ∈ F.val

/-- `X` admits a continuous Vietoris selection on `F_n(X)`. -/
abbrev HasSymProdSelection (X : Type u) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∃ s : SymmetricProductSpace X n → X, Continuous s ∧ ∀ F, s F ∈ F.val.val

/-- The subspace `[X]^n` of `n`-element subsets of `X` inside `VietorisHyperspace X`. -/
abbrev ExactNSubsetSpace (X : Type u) [TopologicalSpace X] (n : ℕ) : Type u :=
  {K : VietorisHyperspace X // K.val.Finite ∧ K.val.ncard = n}

/-- `X` admits a continuous Vietoris selection on `[X]^n`. -/
abbrev HasExactNSelection (X : Type u) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∃ s : ExactNSubsetSpace X n → X, Continuous s ∧ ∀ F, s F ∈ F.val.val

/-- The hyperspace `𝒞(X)` of nonempty compact subsets of `X` inside `VietorisHyperspace X`. -/
abbrev CompactSubsetHyperspace (X : Type u) [TopologicalSpace X] : Type u :=
  {K : VietorisHyperspace X // IsCompact K.val}

/-- The selection topology `τ_f` induced by a weak selection `f : X × X → X` (generated by
strict `f`-rays `{y | y ≠ x ∧ f(y, x) = y}` and `{y | y ≠ x ∧ f(x, y) = x}`). -/
abbrev selectionTopology {X : Type u} (f : X × X → X) : TopologicalSpace X :=
  TopologicalSpace.generateFrom
    ({S | ∃ x : X, S = {y : X | y ≠ x ∧ f (y, x) = y}} ∪
     {S | ∃ x : X, S = {y : X | y ≠ x ∧ f (x, y) = x}})

/-- A space `X` is *Sorgenfrey well-orderable* (Gutev–Nogura) if it is weakly orderable by a
linear order in which every nonempty closed set has a minimum and every non-maximum point's open
neighborhoods contain right-half-open intervals `[x, y)`. -/
abbrev IsSorgenfreyWellOrderable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ o : LinearOrder X,
    (∀ a : X, IsOpen {y : X | o.lt y a} ∧ IsOpen {y : X | o.lt a y}) ∧
    (∀ F : Set X, IsClosed F → F.Nonempty → ∃ m ∈ F, ∀ x ∈ F, o.le m x) ∧
    ∀ x : X, (∃ w : X, o.lt x w) → ∀ V : Set X, IsOpen V → x ∈ V →
      ∃ y : X, o.lt x y ∧ ∀ z : X, o.le x z → o.lt z y → z ∈ V

/-! ## Chapter 1: Bennett & Lutzer — Selected Ordered Space Problems -/

/-- Local-density Maurice problem [pearl-2007-open-problems-ii, Ch. 1, Question 1 (first part),
p. 3; Type C (Consistency)]. For a cardinal `κ > ℵ₁` (here `κ = ℵ₂`), is it consistent with ZFC
that every perfect GO-space with local density at most `κ` has a `σ`-closed-discrete dense
subset? -/
def BennettLutzerPerfectGOLocalDensitySigmaClosedDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsGOSpace X → IsPerfectTopSpace X → HasLocalDensityLe X (Cardinal.aleph 2) →
    HasSigmaClosedDiscreteDense X

/-- Local-density point-countable base problem for perfect GO-spaces
[pearl-2007-open-problems-ii, Ch. 1, Question 1 (third part), p. 3; Type C (Consistency)]. For
`κ = ℵ₂`, is it consistent with ZFC that every perfect GO-space with local density at most `κ`
and a point-countable base is metrizable? -/
def BennettLutzerPerfectGOLocalDensityPointCountableBaseMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsGOSpace X → IsPerfectTopSpace X → HasLocalDensityLe X (Cardinal.aleph 2) →
    HasPointCountableBase X → MetrizableSpace X

/-- Local-density GO-embedding problem [pearl-2007-open-problems-ii, Ch. 1, Question 2, p. 3;
Type C (Consistency)]. For `κ = ℵ₂`, is it consistent with ZFC that every perfect GO-space with
local density at most `κ` embeds into some perfect LOTS? -/
def BennettLutzerPerfectGOLocalDensityEmbedsPerfectLOTS : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsGOSpace X → IsPerfectTopSpace X → HasLocalDensityLe X (Cardinal.aleph 2) →
    ∃ (L : Type) (_ : TopologicalSpace L) (e : X → L),
      IsLots L ∧ IsPerfectTopSpace L ∧ IsEmbedding e

/-- Zero-dimensional compact spaces cleavable over a LOTS [pearl-2007-open-problems-ii, Ch. 1,
Question 6 (zero-dimensional case), p. 4; Type A (ZFC)]. Must every zero-dimensional compact
Hausdorff space that is cleavable over a LOTS be a LOTS itself? -/
def ArhangelskiiZeroDimCompactCleavableOverLOTS : Prop :=
  ∀ (X L : Type) [TopologicalSpace X] [TopologicalSpace L],
    CompactSpace X → T2Space X → ZeroDimensionalSpace X → IsLots L →
    IsCleavableOver X L → IsLots X

/-- Separability of hereditarily monotonically Lindelöf GO-spaces [pearl-2007-open-problems-ii,
Ch. 1, Question 8 (second part), p. 4; Type C (Consistency)]. Is every hereditarily monotonically
Lindelöf GO-space separable? -/
def BennettLutzerHereditarilyMonotonicallyLindelofGOSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsGOSpace X → (∀ Y : Set X, IsMonotonicallyLindelof Y) → SeparableSpace X

/-- Compact hereditarily monotonically Lindelöf Souslin line [pearl-2007-open-problems-ii, Ch. 1,
Question 8 (third part, a), p. 4; Type B (Conditional)]. If a Souslin line exists, must there
exist a compact Souslin line that is hereditarily monotonically Lindelöf? -/
def BennettLutzerSouslinLineImpliesCompactHMLSouslinLine : Prop :=
  (∃ (S : Type) (_ : TopologicalSpace S), IsSouslinLine S) →
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ IsSouslinLine X ∧ ∀ Y : Set X, IsMonotonicallyLindelof Y

/-- Non-monotonically-Lindelöf Souslin line [pearl-2007-open-problems-ii, Ch. 1, Question 8
(third part, b), p. 4; Type B (Conditional)]. If a Souslin line exists, must there exist a
Souslin line that is not monotonically Lindelöf? -/
def BennettLutzerSouslinLineImpliesNonMLSouslinLine : Prop :=
  (∃ (S : Type) (_ : TopologicalSpace S), IsSouslinLine S) →
    ∃ (X : Type) (_ : TopologicalSpace X), IsSouslinLine X ∧ ¬ IsMonotonicallyLindelof X

/-- Dense Lindelöf subspace off the diagonal of a Souslin line [pearl-2007-open-problems-ii,
Ch. 1, Question 11 (second part), p. 5; Type C (Consistency)]. Can there exist a Souslin line `X`
whose off-diagonal `X² \ Δ` contains a dense Lindelöf subspace? -/
def BennettLutzerSouslinOffDiagonalDenseLindelof : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsSouslinLine X ∧
    ∃ D : Set {p : X × X // p.1 ≠ p.2}, Dense D ∧ LindelofSpace D

/-- ZFC non-metrizable Lindelöf LOTS with a countable rectangular cover off the diagonal
[pearl-2007-open-problems-ii, Ch. 1, Question 12, p. 5; Type A (ZFC)]. Does there exist in ZFC a
non-metrizable Lindelöf LOTS `X` such that `X² \ Δ` is a countable union of open rectangles
`U_n × V_n`? -/
def BennettLutzerZfcNonmetrizableLindelofLOTSCountableRectCover : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsLots X ∧ LindelofSpace X ∧ ¬ MetrizableSpace X ∧
    ∃ U V : ℕ → Set X, (∀ n, IsOpen (U n) ∧ IsOpen (V n)) ∧
      (⋃ n, U n ×ˢ V n) = {p : X × X | p.1 ≠ p.2}

/-- First-countable LOTS hereditarily paracompact off the diagonal [pearl-2007-open-problems-ii,
Ch. 1, Question 13 (first part), p. 5; Type A (ZFC)]. If `X` is a first-countable LOTS whose
off-diagonal `X² \ Δ` is hereditarily paracompact, must `X` have a point-countable base? -/
def BennettLutzerFirstCountableLOTSHparOffDiagonalPCB : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsLots X → FirstCountableTopology X →
    (∀ Y : Set {p : X × X // p.1 ≠ p.2}, ParacompactSpace Y) →
    HasPointCountableBase X

/-- Souslin line hereditarily paracompact off the diagonal [pearl-2007-open-problems-ii, Ch. 1,
Question 13 (second part), p. 5; Type C (Consistency)]. Can a Souslin line `X` have a
hereditarily paracompact off-diagonal `X² \ Δ`? -/
def BennettLutzerSouslinLineHparOffDiagonal : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsSouslinLine X ∧
    ∀ Y : Set {p : X × X // p.1 ≠ p.2}, ParacompactSpace Y

/-- Scott-domain representability of the Sorgenfrey irrationals [pearl-2007-open-problems-ii,
Ch. 1, Question 14, p. 5; Type A (ZFC)]. Is the `G_δ` subspace of irrational numbers inside the
Sorgenfrey line Scott-domain-representable? -/
def DukeLutzerSorgenfreyIrrationalsScottDomainRepresentable : Prop :=
  IsScottDomainRepresentable {x : SorgenfreyLine // ∀ q : ℚ, x ≠ (q : SorgenfreyLine)}

/-- Buzyakova's base of countable order question for GO-spaces [pearl-2007-open-problems-ii,
Ch. 1, Question 15, p. 5; Type A (ZFC)]. If `X` is a countably compact non-compact GO-space whose
compact subsets are all metrizable `G_δ`-subspaces of `X`, must `X` have a base of countable
order? -/
def BuzyakovaCountablyCompactGOCountableOrderBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsGOSpace X → CountablyCompactSpace X → ¬ CompactSpace X →
    (∀ K : Set X, IsCompact K → MetrizableSpace K ∧ IsGδ K) →
    HasBaseOfCountableOrder X

/-- Hereditariness of weak perfection in GO-spaces (Bennett--Hosobuchi--Lutzer, 2000, p. 611;
pearl-2007-open-problems-ii, Ch. 1, Question 17, p. 6). Is weak perfection hereditary for GO-spaces? -/
def BennettHeathLutzerWeaklyPerfectGOHereditary : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsGOSpace X → IsWeaklyPerfectSpace X → ∀ Y : Set X, IsWeaklyPerfectSpace Y

/-- Lindelöf Aronszajn line without a Souslin subline [pearl-2007-open-problems-ii, Ch. 1,
Question 20 (first part), p. 6; Type C (Consistency)]. Can an Aronszajn line be Lindelöf in its
open interval topology without containing an order-isomorphic copy of a Souslin line? A subset
`S` is such a copy when `S`, with the restricted order and its own open interval topology, is a
Souslin line. -/
def BennettLutzerLindelofAronszajnLineNoSouslinSubline : Prop :=
  ∃ (X : Type) (o : LinearOrder X),
    IsAronszajnOrder X o ∧
    @LindelofSpace X (@Preorder.topology X o.toPreorder) ∧
    ¬ ∃ S : Set X, @IsSouslinLine S
      (@Preorder.topology S (@Subtype.preorder X o.toPreorder (· ∈ S)))

/-- Countable cellularity of an Aronszajn tree line implies a Souslin subtree
[pearl-2007-open-problems-ii, Ch. 1, Question 20 (second part), p. 6; Type A (ZFC)]. If a
lexicographically ordered Aronszajn tree has countable cellularity in its open interval topology,
must the tree contain a Souslin subtree? Here an Aronszajn tree is a tree of cardinality `ℵ₁`
with countable levels (points whose sets of predecessors are order-isomorphic form a level) and
no uncountable chains, and the order is lexicographic: a node lies on the same side of every
extension of a node above it, and two incomparable nodes are ordered as all their extensions are.
-/
def BennettLutzerCccAronszajnTreeContainsSouslinTree : Prop :=
  ∀ (T : Type) (po : PartialOrder T) (o : LinearOrder T),
    IsAronszajnOrder T o →
    (∀ t : T, WellFounded (fun a b : {s : T // po.lt s t} => po.lt a.val b.val)) →
    (∀ t : T, {s : T | po.lt s t}.Countable) →
    (∀ a b : T, po.le a b → ∀ c : T, po.le c b → po.le a c ∨ po.le c a) →
    (∀ t : T, {s : T | ∃ e : {a : T // po.lt a s} ≃ {b : T // po.lt b t},
      ∀ x y, po.lt x.val y.val ↔ po.lt (e x).val (e y).val}.Countable) →
    (∀ C : Set T, (∀ a ∈ C, ∀ b ∈ C, po.le a b ∨ po.le b a) → C.Countable) →
    (∀ a b c : T, po.lt a b → po.le b c → (o.lt a b ↔ o.lt a c)) →
    (∀ a b : T, ¬ po.le a b → ¬ po.le b a → ∀ a' b' : T, po.le a a' → po.le b b' →
      (o.lt a b ↔ o.lt a' b')) →
    @topCellularity T (@Preorder.topology T o.toPreorder) ≤ ℵ₀ →
    ∃ S : Set T, ¬ S.Countable ∧
      (∀ t ∈ S, ∀ s : T, po.le s t → s ∈ S) ∧
      (∀ A ⊆ S, (∀ a ∈ A, ∀ b ∈ A, a ≠ b → ¬ po.le a b ∧ ¬ po.le b a) → A.Countable)

/-- Gruenhage–Zenor metrization problem for LOTS [pearl-2007-open-problems-ii, Ch. 1, Question
21, p. 6; Type A (ZFC)]. If `X` is a LOTS with a `σ`-closed-discrete dense subset and a
continuous function `Ψ : (X² \ Δ) × X → ℝ` with `Ψ((x, y), x) ≠ Ψ((x, y), y)` for `x ≠ y`, must
`X` be metrizable? -/
def GruenhageZenorLOTSSigmaClosedDiscreteDenseContinuousSep : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsLots X → HasSigmaClosedDiscreteDense X →
    (∃ Ψ : {p : X × X // p.1 ≠ p.2} × X → ℝ,
      Continuous Ψ ∧ ∀ p : {p : X × X // p.1 ≠ p.2}, Ψ (p, p.val.1) ≠ Ψ (p, p.val.2)) →
    MetrizableSpace X

/-! ## Chapter 2: Bonanzinga & Matveev — Problems on Star-Covering Properties -/

/-- Normal star-Lindelöf space with extent equal to `𝔠` in ZFC [pearl-2007-open-problems-ii,
Ch. 2, Question 4(1), p. 10; Type A (ZFC)]. Does there exist in ZFC a normal `T₁` star-Lindelöf
space whose extent equals `𝔠`? -/
def BonanzingaMatveevNormalStarLindelofExtentEqualsContinuum : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ StarLindelofSpace X ∧ topExtent X = Cardinal.continuum.{0}

/-- Normal star-Lindelöf space with a closed discrete subspace of size `𝔠`
[pearl-2007-open-problems-ii, Ch. 2, Question 4(2), p. 10; Type C (Consistency)]. Does there
exist a normal `T₁` star-Lindelöf space containing a closed discrete subspace of cardinality
`𝔠`? -/
def BonanzingaMatveevNormalStarLindelofClosedDiscreteCardC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ StarLindelofSpace X ∧
    ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ #D = Cardinal.continuum.{0}

/-- Normal discretely star-Lindelöf space of uncountable extent in ZFC
[pearl-2007-open-problems-ii, Ch. 2, Question 6, p. 10; Type A (ZFC)]. Does there exist in ZFC a
normal `T₁` discretely star-Lindelöf space of uncountable extent? -/
def BonanzingaMatveevNormalDiscretelyStarLindelofUncountableExtent : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ IsDiscretelyStarLindelof X ∧ ℵ₀ < topExtent X

/-- Ponomarev's `2`-sr-paracompact vs. `1½`-sr-paracompact problem [pearl-2007-open-problems-ii,
Ch. 2, Question 7, p. 11; Type A (ZFC)]. Does there exist a Tychonoff `2`-sr-paracompact space
that is not `1½`-sr-paracompact? -/
def PonomarevTwoSrParacompactNotThreeHalvesSrParacompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ IsIntSrParacompact X 2 ∧ ¬ IsHalfSrParacompact X 1

/-- First-countable ccc `(a)`-space with an uncountable closed discrete set under `2^ω < 2^{ω₁}`
[pearl-2007-open-problems-ii, Ch. 2, Question 10, p. 11; Type C (Consistency)]. Is it consistent
with `2^{ℵ₀} < 2^{ℵ₁}` that a first-countable ccc Tychonoff `(a)`-space contains an uncountable
closed discrete subspace? -/
def GomesDaSilvaFirstCountableCccPropertyAUncountableClosedDiscrete : Prop :=
  (2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) <
    (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) ∧
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ FirstCountableTopology X ∧ topCellularity X ≤ ℵ₀ ∧ HasPropertyA X ∧
    ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ¬ D.Countable

/-- Property `(a)` for `Ψ(A)` below the dominating number `𝔡` [pearl-2007-open-problems-ii,
Ch. 2, §Property (a), pp. 11–12; Type A (ZFC)]. For every almost disjoint family `A` on `ℕ` with
`#A < 𝔡`, must the Mrówka–Isbell space `Ψ(A)` have property `(a)`? -/
def GomesDaSilvaPsiSpaceCardBelowDominatingHasPropertyA : Prop :=
  ∀ A : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A → #A < dominatingNumber →
    @HasPropertyA (ℕ ⊕ A) (psiTopology A)

/-- Normal `Ψ(A)` spaces and property `(a)` [pearl-2007-open-problems-ii, Ch. 2, Question 11
(normal case), p. 12; Type A (ZFC)]. Must every normal Mrówka–Isbell space `Ψ(A)` have property
`(a)`? -/
def GomesDaSilvaNormalPsiSpaceHasPropertyA : Prop :=
  ∀ A : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A →
    @NormalSpace (ℕ ⊕ A) (psiTopology A) → @HasPropertyA (ℕ ⊕ A) (psiTopology A)

/-- Countably paracompact `Ψ(A)` spaces and property `(a)` [pearl-2007-open-problems-ii, Ch. 2,
Question 11 (countably paracompact case), p. 12; Type A (ZFC)]. Must every countably paracompact
Mrówka–Isbell space `Ψ(A)` have property `(a)`? -/
def GomesDaSilvaCountablyParacompactPsiSpaceHasPropertyA : Prop :=
  ∀ A : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A →
    @CountablyParacompactSpace (ℕ ⊕ A) (psiTopology A) →
    @HasPropertyA (ℕ ⊕ A) (psiTopology A)

/-- Extent bound for Tychonoff star-Lindelöf `(a)`-spaces [pearl-2007-open-problems-ii, Ch. 2,
Question 14, p. 12; Type A (ZFC)]. Is the extent of every Tychonoff star-Lindelöf `(a)`-space at
most `𝔠`? -/
def BonanzingaMatveevStarLindelofPropertyAExtentBound : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → StarLindelofSpace X → HasPropertyA X →
    topExtent X ≤ Cardinal.continuum.{0}

/-! ## Chapter 3: Georgiou, Iliadis & Mynard — Function Space Topologies -/

/-- Locally finite spaces containing Sierpiński space and consonance [pearl-2007-open-problems-ii,
Ch. 3, Problem 8 (locally finite case), p. 16; Type A (ZFC)]. If `Z` is a locally finite space
containing a copy of the Sierpiński space, does `Z`-consonance of `Y` imply consonance of `Y`? -/
def GeorgiouIliadisMynardLocallyFiniteSierpinskiConsonance : Prop :=
  ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z],
    IsLocallyFiniteSpace Z →
    (∃ e : Bool → Z, @IsEmbedding Bool Z sierpinskiTopology _ e) →
    IsZConsonant Y Z → IsConsonantSpace Y

/-- Alexandroff spaces containing Sierpiński space and consonance [pearl-2007-open-problems-ii,
Ch. 3, Problem 8 (Alexandroff case), p. 16; Type A (ZFC)]. If `Z` is an Alexandroff space
containing a copy of the Sierpiński space, does `Z`-consonance of `Y` imply consonance of `Y`? -/
def GeorgiouIliadisMynardAlexandroffSierpinskiConsonance : Prop :=
  ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z],
    IsAlexandroffSpace Z →
    (∃ e : Bool → Z, @IsEmbedding Bool Z sierpinskiTopology _ e) →
    IsZConsonant Y Z → IsConsonantSpace Y

/-- Triviality of `Z`-concordance for finite spaces [pearl-2007-open-problems-ii, Ch. 3,
Problem 9 (finite case), p. 16; Type A (ZFC)]. Is every topological space `Y` `Z`-concordant
whenever `Z` is finite? -/
def GeorgiouIliadisMynardFiniteSpaceConcordanceTrivial : Prop :=
  ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z],
    Finite Z → IsZConcordant Y Z

/-- Triviality of `Z`-concordance for Alexandroff spaces [pearl-2007-open-problems-ii, Ch. 3,
Problem 9 (Alexandroff case), p. 17; Type A (ZFC)]. Is every topological space `Y` `Z`-concordant
whenever `Z` is an Alexandroff space? -/
def GeorgiouIliadisMynardAlexandroffConcordanceTrivial : Prop :=
  ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z],
    IsAlexandroffSpace Z → IsZConcordant Y Z

/-- Universal concordance detector [pearl-2007-open-problems-ii, Ch. 3, Problem 10, p. 17;
Type A (ZFC)]. Does there exist a topological space `Z` such that every `Z`-concordant space is
concordant? -/
def GeorgiouIliadisMynardUniversalConcordanceDetector : Prop :=
  ∃ (Z : Type) (_ : TopologicalSpace Z),
    ∀ (Y : Type) [TopologicalSpace Y], IsZConcordant Y Z → IsConcordantSpace Y

/-- Tychonoff `ℝ`-harmonic space that is not a Michael `q`-space [pearl-2007-open-problems-ii,
Ch. 3, Problem 13 (q-space case), p. 18; Type A (ZFC)]. Does there exist a Tychonoff
`ℝ`-harmonic space that is not a Michael `q`-space? -/
def GeorgiouIliadisMynardTychonoffRHarmonicNotQSpace : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    T35Space Y ∧ IsZConsonant Y ℝ ∧ IsZConcordant Y ℝ ∧ ¬ IsMichaelQSpace Y

/-! ## Chapter 4: Liu & Tanaka — Spaces and Mappings: Special Networks -/

/-- Point-countable `cs*`-network in Fréchet spaces without `S_{ω₁}`
[pearl-2007-open-problems-ii, Ch. 4, Problem 2, p. 22; Type A (ZFC)]. If `X` is a regular `T₁`
Fréchet–Urysohn space with a point-countable `k`-network and contains no closed copy of the
sequential fan `S_{ω₁}`, must `X` have a point-countable `cs*`-network? -/
def LiuTanakaFrechetPointCountableKNetworkNoSOmegaOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → FrechetUrysohnSpace X →
    (∃ P : Set (Set X), IsKNetworkFamily P ∧ ∀ x : X, {A ∈ P | x ∈ A}.Countable) →
    (¬ ∃ e : Option (OmegaOne × ℕ) → X,
      @IsClosedEmbedding (Option (OmegaOne × ℕ)) X (seqFanTopology OmegaOne) _ e) →
    ∃ Q : Set (Set X), IsCsStarNetwork Q ∧ ∀ x : X, {A ∈ Q | x ∈ A}.Countable

/-- Fréchet spaces with `σ`-locally-finite `ℵ₀`-weak bases [pearl-2007-open-problems-ii, Ch. 4,
Problem 3, p. 23; Type A (ZFC)]. Is every regular `T₁` Fréchet–Urysohn space with a
`σ`-locally-finite `ℵ₀`-weak base a closed countable-to-one continuous image of a metrizable
space? -/
def LiuTanakaFrechetSigmaLocallyFiniteAlephZeroWeakBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → FrechetUrysohnSpace X →
    (∃ (ℬ : X → ℕ → Set (Set X)) (P : ℕ → Set (Set X)),
      IsAlephZeroWeakBase ℬ ∧ (⋃ x, ⋃ n, ℬ x n) = ⋃ k, P k ∧
      ∀ k, LocallyFinite (fun A : P k => A.val)) →
    ∃ (M : Type) (_ : TopologicalSpace M) (f : M → X),
      MetrizableSpace M ∧ Continuous f ∧ IsClosedMap f ∧ Surjective f ∧
      ∀ x : X, (f ⁻¹' {x}).Countable

/-- Fréchet stratifiable spaces with point-countable `k`-networks are Lašnev
[pearl-2007-open-problems-ii, Ch. 4, Problem 4, p. 23; Type A (ZFC)]. Is every Fréchet–Urysohn
stratifiable (`M₃`) space with a point-countable `k`-network a closed continuous image of a
metrizable space? -/
def LiuTanakaFrechetStratifiablePointCountableKNetworkLasnev : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsStratifiableSpace X → FrechetUrysohnSpace X →
    (∃ P : Set (Set X), IsKNetworkFamily P ∧ ∀ x : X, {A ∈ P | x ∈ A}.Countable) →
    ∃ (M : Type) (_ : TopologicalSpace M) (f : M → X),
      MetrizableSpace M ∧ Continuous f ∧ IsClosedMap f ∧ Surjective f

/-- Junnila–Yun problem on Fréchet stratifiable spaces with point-countable closed `k`-networks
[pearl-2007-open-problems-ii, Ch. 4, p. 24; Type A (ZFC)]. Is every Fréchet–Urysohn stratifiable
space with a point-countable closed `k`-network an `ℵ`-space? -/
def JunnilaYunFrechetStratifiableClosedKNetworkAlephSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsStratifiableSpace X → FrechetUrysohnSpace X →
    (∃ P : Set (Set X), (∀ A ∈ P, IsClosed A) ∧ IsKNetworkFamily P ∧
      ∀ x : X, {A ∈ P | x ∈ A}.Countable) →
    IsAlephSpace X

/-- `k`-spaces with `σ`-HCP `k`-networks as closed images of `g`-metrizable spaces
[pearl-2007-open-problems-ii, Ch. 4, Problem 5, p. 24; Type A (ZFC)]. Is every regular `T₁`
`k`-space with a `σ`-hereditarily closure-preserving `k`-network a closed continuous image of a
`g`-metrizable space? -/
def LiuTanakaKSpaceSigmaHcpKNetworkClosedImageGMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsKSpace X →
    (∃ (ι : ℕ → Type) (F : ∀ n, ι n → Set X),
      (∀ n, IsHcpFamily (F n)) ∧ IsKNetworkFamily (⋃ n, range (F n))) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : Y → X),
      IsGMetrizable Y ∧ Continuous f ∧ IsClosedMap f ∧ Surjective f

/-- `k`-semistratifiable spaces and `σ`-closure-preserving `k`-networks
[pearl-2007-open-problems-ii, Ch. 4, Problem 6, p. 24; Type A (ZFC)]. Does every regular `T₁`
`k`-semistratifiable space admit a `σ`-closure-preserving `k`-network? -/
def LiuTanakaKSemistratifiableHasSigmaCpKNetwork : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsKSemistratifiable X →
    ∃ (ι : ℕ → Type) (F : ∀ n, ι n → Set X),
      (∀ n, IsClosurePreserving (F n)) ∧ IsKNetworkFamily (⋃ n, range (F n))

/-- `k`-and-`k`-semistratifiable spaces with `σ`-locally-countable `k`-networks
[pearl-2007-open-problems-ii, Ch. 4, Problem 7, p. 24; Type A (ZFC)]. Is every regular `T₁`
`k`-space that is `k`-semistratifiable and has a `σ`-locally-countable `k`-network an
`ℵ`-space? -/
def LiuTanakaKAndKSemistratifiableSigmaLocallyCountableAleph : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsKSpace X → IsKSemistratifiable X →
    (∃ (ι : ℕ → Type) (F : ∀ n, ι n → Set X),
      (∀ n, IsLocallyCountable (F n)) ∧ IsKNetworkFamily (⋃ n, range (F n))) →
    IsAlephSpace X

/-- `σ`-locally-countable weak bases in `k`-spaces without `S_ω` [pearl-2007-open-problems-ii,
Ch. 4, Problem 8(1), p. 24; Type A (ZFC)]. If `X` is a regular `T₁` `k`-space with a
`σ`-locally-countable `k`-network containing no closed copy of `S_ω`, must `X` have a
`σ`-locally-countable weak base? -/
def LiuTanakaKSpaceSigmaLocallyCountableKNetworkNoSOmega : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsKSpace X →
    (∃ (ι : ℕ → Type) (F : ∀ n, ι n → Set X),
      (∀ n, IsLocallyCountable (F n)) ∧ IsKNetworkFamily (⋃ n, range (F n))) →
    (¬ ∃ e : Option (ℕ × ℕ) → X,
      @IsClosedEmbedding (Option (ℕ × ℕ)) X (seqFanTopology ℕ) _ e) →
    ∃ (ℬ : X → Set (Set X)) (ι : ℕ → Type) (F : ∀ n, ι n → Set X),
      IsWeakBase ℬ ∧ (⋃ x, ℬ x) = ⋃ n, range (F n) ∧ ∀ n, IsLocallyCountable (F n)

/-- `σ`-closure-preserving weak bases in `k`-and-`ℵ`-spaces [pearl-2007-open-problems-ii, Ch. 4,
Problem 8(2), p. 24; Type A (ZFC)]. Does every `k`-and-`ℵ`-space admit a `σ`-closure-preserving
weak base? -/
def LiuTanakaKAndAlephSpaceHasSigmaCpWeakBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsKSpace X → IsAlephSpace X →
    ∃ (ℬ : X → Set (Set X)) (ι : ℕ → Type) (F : ∀ n, ι n → Set X),
      IsWeakBase ℬ ∧ (⋃ x, ℬ x) = ⋃ n, range (F n) ∧ ∀ n, IsClosurePreserving (F n)

/-- Spaces with a `σ`-compact-finite weak base are `g`-metrizable [pearl-2007-open-problems-ii,
Ch. 4, Problem 11, p. 25; Type A (ZFC)]. Is every regular `T₁` space admitting a
`σ`-compact-finite weak base `g`-metrizable? -/
def LiuTanakaSigmaCompactFiniteWeakBaseGMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X →
    (∃ (ℬ : X → Set (Set X)) (P : ℕ → Set (Set X)),
      IsWeakBase ℬ ∧ (⋃ x, ℬ x) = ⋃ n, P n ∧ ∀ n, IsCompactFiniteFamily (P n)) →
    IsGMetrizable X

/-- Meta-Lindelöfness of `k`-spaces with `σ`-compact-finite `k`-networks
[pearl-2007-open-problems-ii, Ch. 4, Problem 12 (meta-Lindelöf part), p. 25; Type A (ZFC)]. Is
every regular `T₁` `k`-space with a `σ`-compact-finite `k`-network meta-Lindelöf? -/
def LiuTanakaKSpaceSigmaCompactFiniteKNetworkMetaLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsKSpace X →
    (∃ P : ℕ → Set (Set X), (∀ n, IsCompactFiniteFamily (P n)) ∧ IsKNetworkFamily (⋃ n, P n)) →
    IsMetaLindelof X

/-- `σ`-space property of `k`-spaces with `σ`-compact-finite `k`-networks
[pearl-2007-open-problems-ii, Ch. 4, Problem 12 (`σ`-space part), p. 25; Type A (ZFC)]. Is every
regular `T₁` `k`-space with a `σ`-compact-finite `k`-network a `σ`-space? -/
def LiuTanakaKSpaceSigmaCompactFiniteKNetworkSigmaSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsKSpace X →
    (∃ P : ℕ → Set (Set X), (∀ n, IsCompactFiniteFamily (P n)) ∧ IsKNetworkFamily (⋃ n, P n)) →
    IsSigmaSpace X

/-- `k`-semistratifiability of spaces with `σ`-compact-finite weak bases
[pearl-2007-open-problems-ii, Ch. 4, Problem 13 (`k`-semistratifiable part), p. 25; Type A (ZFC)].
Is every regular `T₁` space with a `σ`-compact-finite weak base `k`-semistratifiable? -/
def LiuTanakaSigmaCompactFiniteWeakBaseKSemistratifiable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X →
    (∃ (ℬ : X → Set (Set X)) (P : ℕ → Set (Set X)),
      IsWeakBase ℬ ∧ (⋃ x, ℬ x) = ⋃ n, P n ∧ ∀ n, IsCompactFiniteFamily (P n)) →
    IsKSemistratifiable X

/-- `G_δ`-points in spaces with `σ`-compact-finite weak bases [pearl-2007-open-problems-ii,
Ch. 4, Problem 13 (`G_δ`-points part), p. 25; Type A (ZFC)]. In every regular `T₁` space with a
`σ`-compact-finite weak base, is every singleton a `G_δ`-set? -/
def LiuTanakaSigmaCompactFiniteWeakBasePointsGDelta : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X →
    (∃ (ℬ : X → Set (Set X)) (P : ℕ → Set (Set X)),
      IsWeakBase ℬ ∧ (⋃ x, ℬ x) = ⋃ n, P n ∧ ∀ n, IsCompactFiniteFamily (P n)) →
    ∀ x : X, IsGδ ({x} : Set X)

/-- Closed sets are `G_δ` in quotient compact images of locally compact metric spaces
[pearl-2007-open-problems-ii, Ch. 4, Problem 14(a), p. 26; Type A (ZFC)]. If `X` is a regular
`T₁` quotient compact image of a locally compact metrizable space, is every closed subset of `X`
a `G_δ`-set? -/
def TanakaQuotientCompactImageLocCompactMetricClosedGDelta : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X →
    (∃ (M : Type) (_ : TopologicalSpace M) (f : M → X),
      LocallyCompactSpace M ∧ MetrizableSpace M ∧ Topology.IsQuotientMap f ∧
      ∀ x : X, IsCompact (f ⁻¹' {x})) →
    IsPerfectTopSpace X

/-- Points are `G_δ` in quotient compact images of locally compact metric spaces
[pearl-2007-open-problems-ii, Ch. 4, Problem 14(b), p. 26; Type A (ZFC)]. If `X` is a regular
`T₁` quotient compact image of a locally compact metrizable space, is every point of `X` a
`G_δ`-set? -/
def TanakaQuotientCompactImageLocCompactMetricPointsGDelta : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X →
    (∃ (M : Type) (_ : TopologicalSpace M) (f : M → X),
      LocallyCompactSpace M ∧ MetrizableSpace M ∧ Topology.IsQuotientMap f ∧
      ∀ x : X, IsCompact (f ⁻¹' {x})) →
    ∀ x : X, IsGδ ({x} : Set X)

/-- Subparacompactness of quotient compact images of locally compact metric spaces
[pearl-2007-open-problems-ii, Ch. 4, Problem 14(c), p. 26; Type A (ZFC)]. If `X` is a regular
`T₁` quotient compact image of a locally compact metrizable space, must `X` be subparacompact? -/
def TanakaQuotientCompactImageLocCompactMetricSubparacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X →
    (∃ (M : Type) (_ : TopologicalSpace M) (f : M → X),
      LocallyCompactSpace M ∧ MetrizableSpace M ∧ Topology.IsQuotientMap f ∧
      ∀ x : X, IsCompact (f ⁻¹' {x})) →
    IsSubparacompact X

/-- Paracompactness of topological groups that are `k`-spaces with `σ`-compact-finite `k`-networks
[pearl-2007-open-problems-ii, Ch. 4, Problem 15, p. 27; Type A (ZFC)]. Must a Hausdorff
topological group that is a `k`-space with a `σ`-compact-finite `k`-network be paracompact? -/
def LiuTanakaGroupKSpaceSigmaCompactFiniteParacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsKSpace G →
    (∃ P : ℕ → Set (Set G), (∀ n, IsCompactFiniteFamily (P n)) ∧ IsKNetworkFamily (⋃ n, P n)) →
    ParacompactSpace G

/-- Paracompact first-countable spaces with a point-countable determining cover by metric
subspaces [pearl-2007-open-problems-ii, Ch. 4, Problem 16(a), p. 27; Type A (ZFC)]. Must every
paracompact first-countable Hausdorff space with a point-countable determining cover by
metrizable subspaces be metrizable? -/
def LiuTanakaParacompactFirstCountablePointCountableMetricCover : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ParacompactSpace X → T2Space X → FirstCountableTopology X →
    (∃ ℱ : Set (Set X), IsDeterminingCover ℱ ∧ (∀ P ∈ ℱ, MetrizableSpace P) ∧
      ∀ x : X, {P ∈ ℱ | x ∈ P}.Countable) →
    MetrizableSpace X

/-- Topological group `A`-spaces with a point-countable determining cover by first-countable
subspaces [pearl-2007-open-problems-ii, Ch. 4, Problem 16(b), p. 27; Type A (ZFC)]. Must every
Hausdorff topological group that is an `A`-space and has a point-countable determining cover by
first-countable subspaces be metrizable? -/
def LiuTanakaGroupASpacePointCountableFirstCountableCover : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsASpace G →
    (∃ ℱ : Set (Set G), IsDeterminingCover ℱ ∧ (∀ P ∈ ℱ, FirstCountableTopology P) ∧
      ∀ x : G, {P ∈ ℱ | x ∈ P}.Countable) →
    MetrizableSpace G

/-- Quotient `s`-images of metric spaces whose square is a `k`-space
[pearl-2007-open-problems-ii, Ch. 4, Problem 17(1), p. 28; Type A (ZFC)]. If `X` is a regular
`T₁` quotient `s`-image of a metrizable space and `X²` is a `k`-space, must `X` be
first-countable or locally `k_ω`? -/
def LiuTanakaQuotientSImageSquareKSpaceFirstCountableOrLocKOmega : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X →
    (∃ (M : Type) (_ : TopologicalSpace M) (f : M → X),
      MetrizableSpace M ∧ IsQuotientSMap f) →
    IsKSpace (X × X) → FirstCountableTopology X ∨ IsLocallyKOmega X

/-- Symmetrizable spaces containing no closed copy of Arens' space `S₂`
[pearl-2007-open-problems-ii, Ch. 4, §Problem 18 remark, p. 29; Type A (ZFC)]. Must every regular
`T₁` symmetrizable space containing no closed copy of Arens' space `S₂` be first-countable? -/
def LiuTanakaSymmetricNoArensSpaceFirstCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsSymmetricSpace X →
    (¬ ∃ e : TopologyByExample.ArensSpace → X, IsClosedEmbedding e) →
    FirstCountableTopology X

/-- Character bound for spaces with symmetrizable square [pearl-2007-open-problems-ii, Ch. 4,
Problem 18(1), p. 29; Type A (ZFC)]. If `X` is a regular `T₁` space whose square `X²` is
symmetrizable, must `χ(X) ≤ 2^𝔠`? -/
def LiuTanakaSymmetricSquareCharacterBound : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsSymmetricSpace (X × X) →
    topCharacter X ≤ (2 : Cardinal.{0}) ^ Cardinal.continuum.{0}

/-- Countable tightness of squares of spaces with a countable determining closed cover by metric
subspaces [pearl-2007-open-problems-ii, Ch. 4, Problem 19(1), p. 29; Type A (ZFC)]. If `X` is a
regular `T₁` space with a countable determining closed cover by metrizable subspaces, must `X²`
have countable tightness? -/
def LiuTanakaCountableDeterminingClosedMetricCoverSquareTightness : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X →
    (∃ ℱ : Set (Set X), ℱ.Countable ∧ IsDeterminingCover ℱ ∧
      ∀ P ∈ ℱ, IsClosed P ∧ MetrizableSpace P) →
    topTightness (X × X) ≤ ℵ₀

/-! ## Chapter 5: Ohta & Yamazaki — Extension Problems of Continuous Functions -/

/-- `C*`-embedding vs. `C`-embedding of `A × Y` when `X` or `Y` is a paracompact `M`-space
[pearl-2007-open-problems-ii, Ch. 5, Question 6, p. 35; Type A (ZFC)]. If `A` is closed and
`C`-embedded in Tychonoff `X`, `A × Y` is `C*`-embedded in `X × Y`, and either `X` or `Y` is a
paracompact `M`-space, must `A × Y` be `C`-embedded in `X × Y`? -/
def OhtaYamazakiClosedCEmbeddedTimesParacompactMSpace : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (A : Set X),
    T35Space X → T35Space Y → IsClosed A → IsCEmbedded A →
    (IsParacompactMSpace X ∨ IsParacompactMSpace Y) →
    IsCStarEmbedded (A ×ˢ (univ : Set Y)) → IsCEmbedded (A ×ˢ (univ : Set Y))

/-- `U^ω`-embedding implies `C*`-embedding for `A × Y` with `Y` stratifiable
[pearl-2007-open-problems-ii, Ch. 5, Question 7(i), p. 35; Type A (ZFC)]. If `A` is `C`-embedded
in Tychonoff `X`, `Y` is stratifiable, and `A × Y` is `U^ω`-embedded in `X × Y`, must `A × Y` be
`C*`-embedded in `X × Y`? -/
def OhtaYamazakiStratifiableUOmegaEmbeddedImpliesCStar : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (A : Set X),
    T35Space X → IsStratifiableSpace Y → IsCEmbedded A →
    IsUOmegaEmbedded (A ×ˢ (univ : Set Y)) → IsCStarEmbedded (A ×ˢ (univ : Set Y))

/-- `C*`-embedding implies `U^ω`-embedding for `A × Y` with `Y` stratifiable
[pearl-2007-open-problems-ii, Ch. 5, Question 7(ii), p. 35; Type A (ZFC)]. If `A` is `C`-embedded
in Tychonoff `X`, `Y` is stratifiable, and `A × Y` is `C*`-embedded in `X × Y`, must `A × Y` be
`U^ω`-embedded in `X × Y`? -/
def OhtaYamazakiStratifiableCStarEmbeddedImpliesUOmega : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (A : Set X),
    T35Space X → IsStratifiableSpace Y → IsCEmbedded A →
    IsCStarEmbedded (A ×ˢ (univ : Set Y)) → IsUOmegaEmbedded (A ×ˢ (univ : Set Y))

/-- Property `p(ω)`: countable products of closed sets `C*`-embedded are `C`-embedded
[pearl-2007-open-problems-ii, Ch. 5, Question 8, p. 35; Type A (ZFC)]. For every sequence of
Tychonoff spaces `X_i` and closed `A_i ⊆ X_i` with `|A_i| > 1`, if `∏ A_i` is `C*`-embedded in
`∏ X_i`, must `∏ A_i` be `C`-embedded in `∏ X_i`? -/
def OhtaYamazakiCountableProductCStarEmbeddedImpliesCEmbedded : Prop :=
  ∀ (X : ℕ → Type) (_ : ∀ i, TopologicalSpace (X i)) (A : ∀ i, Set (X i)),
    (∀ i, T35Space (X i) ∧ IsClosed (A i) ∧ (A i).Nontrivial) →
    IsCStarEmbedded (Set.pi univ A) → IsCEmbedded (Set.pi univ A)

/-- Countable products that are `U^ω`-embedded with `C`-embedded finite subproducts
[pearl-2007-open-problems-ii, Ch. 5, Question 9, p. 36; Type A (ZFC)]. If `∏ A_i` is
`U^ω`-embedded in `∏ X_i` and every finite subproduct `∏_{i ≤ n} A_i` is `C`-embedded in
`∏_{i ≤ n} X_i`, must `∏ A_i` be `C`-embedded in `∏ X_i`? -/
def OhtaYamazakiCountableProductUOmegaAndFiniteCEmbedded : Prop :=
  ∀ (X : ℕ → Type) (_ : ∀ i, TopologicalSpace (X i)) (A : ∀ i, Set (X i)),
    (∀ i, T35Space (X i) ∧ IsClosed (A i) ∧ (A i).Nontrivial) →
    IsUOmegaEmbedded (Set.pi univ A) →
    (∀ n : ℕ, IsCEmbedded (Set.pi univ (fun i : Fin (n + 1) => A i.val))) →
    IsCEmbedded (Set.pi univ A)

/-- Countable products that are `C*`-embedded with `P^γ`-embedded finite subproducts
[pearl-2007-open-problems-ii, Ch. 5, Question 10, p. 36; Type A (ZFC)]. For an infinite cardinal
`γ`, if `∏ A_i` is `C*`-embedded in `∏ X_i` and every finite subproduct `∏_{i ≤ n} A_i` is
`P^γ`-embedded in `∏_{i ≤ n} X_i`, must `∏ A_i` be `P^γ`-embedded in `∏ X_i`? -/
def OhtaYamazakiCountableProductCStarAndFinitePGammaEmbedded : Prop :=
  ∀ (γ : Cardinal.{0}), ℵ₀ ≤ γ →
    ∀ (X : ℕ → Type) (_ : ∀ i, TopologicalSpace (X i)) (A : ∀ i, Set (X i)),
      (∀ i, T35Space (X i) ∧ IsClosed (A i) ∧ (A i).Nontrivial) →
      IsCStarEmbedded (Set.pi univ A) →
      (∀ n : ℕ, IsPGammaEmbedded (Set.pi univ (fun i : Fin (n + 1) => A i.val)) γ) →
      IsPGammaEmbedded (Set.pi univ A) γ

/-- Expressing `M^γ`-embedding as `π_{𝒵_γ}`-embedding [pearl-2007-open-problems-ii, Ch. 5,
Question 11, p. 37; Type A (ZFC)]. For every infinite cardinal `γ`, does there exist a class
`𝒵_γ` of Tychonoff spaces characterizing `M^γ`-embedding of closed subsets via `C*`-embedding of
products? -/
def OhtaYamazakiMGammaEmbeddedAsPiZEmbedding : Prop :=
  ∀ γ : Cardinal.{0}, ℵ₀ ≤ γ →
    ∃ 𝒵 : (∀ (Y : Type) [TopologicalSpace Y], Prop),
      ∀ (X : Type) [TopologicalSpace X] (A : Set X),
        T35Space X → IsClosed A →
        (IsMGammaEmbedded A γ ↔
          ∀ (Y : Type) [TopologicalSpace Y], T35Space Y → 𝒵 Y →
            IsCStarEmbedded (A ×ˢ (univ : Set Y)))

/-- Expressing `P^γ(point-finite)`-embedding as `π_{𝒵_γ}`-embedding [pearl-2007-open-problems-ii,
Ch. 5, Question 12, p. 38; Type A (ZFC)]. For every infinite cardinal `γ`, does there exist a
class `𝒵_γ` of Tychonoff spaces characterizing `P^γ(point-finite)`-embedding of closed subsets
via `C*`-embedding of products? -/
def OhtaYamazakiPGammaPointFiniteAsPiZEmbedding : Prop :=
  ∀ γ : Cardinal.{0}, ℵ₀ ≤ γ →
    ∃ 𝒵 : (∀ (Y : Type) [TopologicalSpace Y], Prop),
      ∀ (X : Type) [TopologicalSpace X] (A : Set X),
        T35Space X → IsClosed A → A.Nonempty →
        (IsPGammaPointFinEmbedded A γ ↔
          ∀ (Y : Type) [TopologicalSpace Y], T35Space Y → 𝒵 Y →
            IsCStarEmbedded (A ×ˢ (univ : Set Y)))

/-- Hoshina's problem on `π`-embedding in closed images of locally compact paracompact spaces
[pearl-2007-open-problems-ii, Ch. 5, Question 14, p. 38; Type A (ZFC)]. If `X` is a closed
continuous Tychonoff image of a locally compact paracompact Hausdorff space, is every closed
subset of `X` `π`-embedded in `X`? -/
def HoshinaClosedImageLocCompactParacompactPiEmbedded : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∃ (Z : Type) (_ : TopologicalSpace Z) (f : Z → X),
      LocallyCompactSpace Z ∧ ParacompactSpace Z ∧ T2Space Z ∧
      Continuous f ∧ IsClosedMap f ∧ Surjective f) →
    ∀ A : Set X, IsClosed A → IsPiEmbedded A

/-- `π`-embedding of closed subsets in `σ`-locally-compact paracompact spaces
[pearl-2007-open-problems-ii, Ch. 5, Question 15, p. 39; Type A (ZFC)]. Is every closed subset
of a `σ`-locally-compact paracompact Hausdorff space `π`-embedded? -/
def OhtaYamazakiSigmaLocallyCompactParacompactPiEmbedded : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ParacompactSpace X → T2Space X →
    (∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ LocallyCompactSpace (F n)) ∧ ⋃ n, F n = univ) →
    ∀ A : Set X, IsClosed A → IsPiEmbedded A

/-- Fujii's problem on `π`-embedding of closed subsets in paracompact `σ`-spaces
[pearl-2007-open-problems-ii, Ch. 5, Question 16, p. 39; Type A (ZFC)]. Is every closed subset
of a paracompact `σ`-space `π`-embedded? -/
def FujiiParacompactSigmaSpacePiEmbedded : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ParacompactSpace X → IsSigmaSpace X →
    ∀ A : Set X, IsClosed A → IsPiEmbedded A

/-- `π_ℳ`- and `P`-embedded subsets are `P(locally finite)`-embedded
[pearl-2007-open-problems-ii, Ch. 5, Question 17, p. 40; Type A (ZFC)]. Must every subset `A` of
a Tychonoff space `X` that is both `π_ℳ`-embedded and `P`-embedded be `P(locally finite)`-
embedded? -/
def YamazakiPiMetricAndPEmbeddedImpliesPLocallyFinite : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A : Set X),
    T35Space X → IsPEmbedded A →
    (∀ (M : Type) [TopologicalSpace M], MetrizableSpace M →
      IsCStarEmbedded (A ×ˢ (univ : Set M))) →
    ∀ γ : Cardinal.{0}, IsPGammaLocFinEmbedded A γ

/-- `π_P`-embedded subsets are `P(locally finite)`-embedded [pearl-2007-open-problems-ii, Ch. 5,
Question 18, p. 40; Type A (ZFC)]. Must every subset `A` of a Tychonoff space `X` that is
`π_P`-embedded (for all paracompact `M`-spaces) be `P(locally finite)`-embedded? -/
def YamazakiPiParacompactMEmbeddedImpliesPLocallyFinite : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A : Set X),
    T35Space X → A.Nonempty →
    (∀ (P : Type) [TopologicalSpace P], IsParacompactMSpace P →
      IsCStarEmbedded (A ×ˢ (univ : Set P))) →
    ∀ γ : Cardinal.{0}, IsPGammaLocFinEmbedded A γ

/-- Lifting `P^ω(locally finite)`-embedding to `P^γ(locally finite)`-embedding
[pearl-2007-open-problems-ii, Ch. 5, Question 19, p. 40; Type A (ZFC)]. For every uncountable
cardinal `γ`, if `A` is `P^γ`-embedded and `P^ω(locally finite)`-embedded in a Tychonoff space
`X`, must `A` be `P^γ(locally finite)`-embedded in `X`? -/
def YamazakiPGammaAndPOmegaLocallyFiniteImpliesPGammaLocallyFinite : Prop :=
  ∀ (γ : Cardinal.{0}), ℵ₀ < γ →
    ∀ (X : Type) [TopologicalSpace X] (A : Set X),
      T35Space X → IsPGammaEmbedded A γ → IsPGammaLocFinEmbedded A ℵ₀ →
      IsPGammaLocFinEmbedded A γ

/-- Przymusiński–Wage Katětov space question [pearl-2007-open-problems-ii, Ch. 5, Question 19
remark, p. 41; Type A (ZFC)]. Is every collectionwise normal `T₁` countably Katětov space
Katětov? -/
def PrzymusinskiWageCollectionwiseNormalCountablyKatetovIsKatetov : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsCollectionwiseNormal X → T1Space X →
    (∀ (A : Set X), IsClosed A → ∀ U : ℕ → Set A,
      (∀ n, IsOpen (U n)) → LocallyFinite U → (⋃ n, U n = univ) →
      ∃ V : ℕ → Set X, LocallyFinite V ∧ ∀ n, IsOpen (V n) ∧ (Subtype.val : A → X) ⁻¹' V n = U n) →
    ∀ (A : Set X), IsClosed A → ∀ (ι : Type) (U : ι → Set A),
      (∀ i, IsOpen (U i)) → LocallyFinite U → (⋃ i, U i = univ) →
      ∃ V : ι → Set X, LocallyFinite V ∧ ∀ i, IsOpen (V i) ∧ (Subtype.val : A → X) ⁻¹' V i = U i

/-- Dydak's problem on `P^γ(point-finite)`-embedding in products with `[0, 1]` in ZFC
[pearl-2007-open-problems-ii, Ch. 5, Question 20, p. 41; Type A (ZFC)]. Does there exist in ZFC
an infinite cardinal `γ`, a Tychonoff space `X`, and a `P^γ(point-finite)`-embedded subset
`A ⊆ X` such that `A × [0, 1]` is not `P^γ(point-finite)`-embedded in `X × [0, 1]`? -/
def DydakPGammaPointFiniteProductUnitIntervalZfc : Prop :=
  ∃ (γ : Cardinal.{0}) (X : Type) (_ : TopologicalSpace X) (A : Set X),
    ℵ₀ ≤ γ ∧ T35Space X ∧ IsPGammaPointFinEmbedded A γ ∧
    ¬ IsPGammaPointFinEmbedded (A ×ˢ (univ : Set (Set.Icc (0 : ℝ) 1))) γ

/-! ## Chapter 6: Okunev — `LΣ(κ)`-Spaces -/

/-- One-point compactification topology on `Option X` for an explicit topology `t` on `X`. -/
abbrev onePointCompactificationTopology {X : Type u} (t : TopologicalSpace X) :
    TopologicalSpace (Option X) :=
  TopologicalSpace.generateFrom
    ({S | ∃ U : Set X, @IsOpen X t U ∧ S = some '' U} ∪
     {S | ∃ K : Set X, @IsCompact X t K ∧ @IsClosed X t K ∧ S = {none} ∪ some '' Kᶜ})

/-- Exact `LΣ`-degree of squares of linearly ordered `LΣ(n)`-spaces [pearl-2007-open-problems-ii,
Ch. 6, Problem 2, p. 45; Type A (ZFC)]. If `X` is a LOTS of exact `LΣ`-degree `n ≥ 1`, must
`X × X` have exact `LΣ`-degree `n²` (i.e., fail to be `LΣ(≤ n² - 1)`)? -/
def OkunevOrderedLSigmaSquareBound : Prop :=
  ∀ (n : ℕ) (X : Type) [TopologicalSpace X],
    1 ≤ n → IsLots X → IsLSigmaLeFin X n → ¬ IsLSigmaLeFin X (n - 1) →
    ¬ IsLSigmaLeFin (X × X) (n * n - 1)

/-- Square of one-point compactified `Ψ`-space of size `ℵ₁` in `LΣ(≤ 3)`
[pearl-2007-open-problems-ii, Ch. 6, Problem 3 (degree 3 part), p. 45; Type C (Consistency)].
Does there exist an almost disjoint family `A` on `ℕ` of cardinality `ℵ₁` such that the square of
the one-point compactification of `Ψ(A)` is an `LΣ(≤ 3)`-space? -/
def OkunevOnePointCompactificationPsiSquareDegreeThree : Prop :=
  ∃ A : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A ∧ #A = ℵ₁ ∧
    @IsLSigmaLeFin (Option (ℕ ⊕ A) × Option (ℕ ⊕ A))
      (@instTopologicalSpaceProd _ _
        (onePointCompactificationTopology (psiTopology A))
        (onePointCompactificationTopology (psiTopology A))) 3

/-- Square of one-point compactified `Ψ`-space of size `ℵ₁` of exact degree `4`
[pearl-2007-open-problems-ii, Ch. 6, Problem 3 (degree 4 part), p. 45; Type C (Consistency)].
Does there exist an almost disjoint family `A` on `ℕ` of cardinality `ℵ₁` such that the square of
the one-point compactification of `Ψ(A)` is not an `LΣ(≤ 3)`-space? -/
def OkunevOnePointCompactificationPsiSquareDegreeFour : Prop :=
  ∃ A : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A ∧ #A = ℵ₁ ∧
    ¬ @IsLSigmaLeFin (Option (ℕ ⊕ A) × Option (ℕ ⊕ A))
      (@instTopologicalSpaceProd _ _
        (onePointCompactificationTopology (psiTopology A))
        (onePointCompactificationTopology (psiTopology A))) 3

/-- `LΣ`-degree of scattered compacta of size `ℵ₁` and finite height under `MA(ℵ₁)`
[pearl-2007-open-problems-ii, Ch. 6, Problem 7, p. 45; Type C (Consistency)]. Assuming
`MA(ℵ₁)`, does every scattered compact Hausdorff space of cardinality `ℵ₁` and finite
Cantor–Bendixson height `n` belong to `LΣ(≤ n + 1)`? The source asks this under MA(ℵ₁); the
statement here drops that hypothesis, so a proof from it shows the statement consistent. -/
def OkunevMaOmegaOneScatteredCompactHeightNLSigma : Prop :=
  ∀ (n : ℕ) (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → ScatteredSpace X → #X = ℵ₁ →
    iteratedDerivedSet (univ : Set X) (n : Ordinal.{0}) = ∅ →
    IsLSigmaLeFin X (n + 1)

/-- Decomposition of `LΣ(≤ n)`-spaces into at most `n` subspaces condensing onto second-countable
spaces [pearl-2007-open-problems-ii, Ch. 6, Problem 8, p. 45; Type A (ZFC)]. For every `n : ℕ`,
is every `LΣ(≤ n)`-space a union of `n` subspaces each admitting a continuous bijection onto a
second-countable space? -/
def OkunevLSigmaLeNUnionAtMostNSubmetrizable : Prop :=
  ∀ (n : ℕ) (X : Type) [TopologicalSpace X],
    T35Space X → IsLSigmaLeFin X n →
    ∃ S : Fin n → Set X, (⋃ i, S i = univ) ∧
      ∀ i, ∃ (M : Type) (_ : TopologicalSpace M) (f : S i → M),
        SecondCountableTopology M ∧ T2Space M ∧ Continuous f ∧ Bijective f

/-- Decomposition of `LΣ(≤ n)`-spaces into finitely many subspaces condensing onto
second-countable spaces [pearl-2007-open-problems-ii, Ch. 6, Problem 9, p. 46; Type A (ZFC)].
For every `n : ℕ`, is every `LΣ(≤ n)`-space a finite union of subspaces each admitting a
continuous bijection onto a second-countable space? -/
def OkunevLSigmaLeNFiniteUnionSubmetrizable : Prop :=
  ∀ (n : ℕ) (X : Type) [TopologicalSpace X],
    T35Space X → IsLSigmaLeFin X n →
    ∃ (k : ℕ) (S : Fin k → Set X), (⋃ i, S i = univ) ∧
      ∀ i, ∃ (M : Type) (_ : TopologicalSpace M) (f : S i → M),
        SecondCountableTopology M ∧ T2Space M ∧ Continuous f ∧ Bijective f

/-- Decomposition of `LΣ(< ω)`-spaces into countably many subspaces condensing onto
second-countable spaces [pearl-2007-open-problems-ii, Ch. 6, Problem 10, p. 46; Type A (ZFC)].
Is every `LΣ(< ω)`-space a countable union of subspaces each admitting a continuous bijection
onto a second-countable space? -/
def OkunevLSigmaFinCountableUnionSubmetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsLSigmaFin X →
    ∃ S : ℕ → Set X, (⋃ i, S i = univ) ∧
      ∀ i, ∃ (M : Type) (_ : TopologicalSpace M) (f : S i → M),
        SecondCountableTopology M ∧ T2Space M ∧ Continuous f ∧ Bijective f

/-- Preservation of `LΣ(≤ ω)` under finite-valued upper semicontinuous maps
[pearl-2007-open-problems-ii, Ch. 6, Problem 13, p. 46; Type A (ZFC)]. If `X` is an
`LΣ(≤ ω)`-space and `Φ : X → Set Y` is a surjective finite-valued upper semicontinuous map into
a Tychonoff space `Y`, must `Y` be an `LΣ(≤ ω)`-space? -/
def OkunevLSigmaOmegaFiniteValuedUscImage : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → IsLSigmaLeOmega X →
    (∃ Φ : X → Set Y, (⋃ x, Φ x = univ) ∧ (∀ x, (Φ x).Finite) ∧
      ∀ U : Set Y, IsOpen U → IsOpen {x : X | Φ x ⊆ U}) →
    IsLSigmaLeOmega Y

/-- Preservation of `LΣ(≤ ω)` under compact-metrizable-valued upper semicontinuous maps
[pearl-2007-open-problems-ii, Ch. 6, Problem 14, p. 46; Type A (ZFC)]. If `X` is an
`LΣ(≤ ω)`-space and `Φ : X → Set Y` is a surjective compact-metrizable-valued upper
semicontinuous map into Tychonoff `Y`, must `Y` be an `LΣ(≤ ω)`-space? -/
def OkunevLSigmaOmegaCompactMetricValuedUscImage : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → IsLSigmaLeOmega X →
    (∃ Φ : X → Set Y, (⋃ x, Φ x = univ) ∧
      (∀ x, IsCompact (Φ x) ∧ MetrizableSpace (Φ x)) ∧
      ∀ U : Set Y, IsOpen U → IsOpen {x : X | Φ x ⊆ U}) →
    IsLSigmaLeOmega Y

/-- Paniagua Ramírez's Alexandroff double problem for `LΣ(≤ ω)`-spaces
[pearl-2007-open-problems-ii, Ch. 6, Problem 15, p. 46; Type A (ZFC)]. If `X` is an
`LΣ(≤ ω)`-space, must the Alexandroff double of `X` also be an `LΣ(≤ ω)`-space? -/
def PaniaguaRamirezAlexandroffDoubleLSigmaOmega : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsLSigmaLeOmega X →
    @IsLSigmaLeOmega (X × Bool) (alexandroffDoubleTopology X)

/-- ZFC `KLΣ(≤ ω)`-space without a dense metrizable subspace [pearl-2007-open-problems-ii, Ch. 6,
Problem 18, p. 47; Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff `KLΣ(≤ ω)`-space
containing no dense metrizable subspace? -/
def OkunevZfcKLSigmaOmegaNoDenseMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ IsKLSigmaLeOmega X ∧
    ¬ ∃ D : Set X, Dense D ∧ MetrizableSpace D

/-! ## Chapter 7: Pavlov — Problems on (Ir)resolvability -/

/-- Regular maximal connected refinement of the real line [pearl-2007-open-problems-ii, Ch. 7,
Question 5, p. 49; Type A (ZFC)]. Does there exist a regular connected topology on `ℝ` finer
than the usual Euclidean topology that is maximal connected (no strictly finer connected
topology exists)? -/
def PavlovRegularMaximalConnectedRefinementOfReals : Prop :=
  let euclidean : TopologicalSpace ℝ := inferInstance
  ∃ t : TopologicalSpace ℝ,
    t ≤ euclidean ∧
    @RegularSpace ℝ t ∧ @ConnectedSpace ℝ t ∧
    ∀ t' : TopologicalSpace ℝ, t' ≤ t → @ConnectedSpace ℝ t' → t' = t

/-- Infinite maximal regular connected space [pearl-2007-open-problems-ii, Ch. 7, Question 6,
p. 49; Type A (ZFC)]. Does there exist an infinite regular `T₁` connected space that admits no
strictly finer regular connected topology? -/
def PavlovInfiniteMaximalRegularConnectedSpace : Prop :=
  ∃ (X : Type) (t : TopologicalSpace X),
    Infinite X ∧ @RegularSpace X t ∧ @T1Space X t ∧ @ConnectedSpace X t ∧
    ∀ t' : TopologicalSpace X, t' ≤ t → @RegularSpace X t' → @ConnectedSpace X t' → t' = t

/-- Maximal regular connected refinement of the real line [pearl-2007-open-problems-ii, Ch. 7,
Question 7, p. 49; Type A (ZFC)]. Does there exist a regular connected topology on `ℝ` finer
than the usual Euclidean topology that admits no strictly finer regular connected topology? -/
def PavlovMaximalRegularConnectedRefinementOfReals : Prop :=
  let euclidean : TopologicalSpace ℝ := inferInstance
  ∃ t : TopologicalSpace ℝ,
    t ≤ euclidean ∧
    @RegularSpace ℝ t ∧ @ConnectedSpace ℝ t ∧
    ∀ t' : TopologicalSpace ℝ, t' ≤ t → @RegularSpace ℝ t' → @ConnectedSpace ℝ t' → t' = t

/-- Infinite regular feebly compact irresolvable space [pearl-2007-open-problems-ii, Ch. 7,
Question 8, p. 50; Type C (Consistency)]. Does there exist an infinite regular `T₁` crowded
feebly compact irresolvable space? -/
def PavlovRegularFeeblyCompactIrresolvable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ RegularSpace X ∧ T1Space X ∧ IsCrowded X ∧
    IsFeeblyCompact X ∧ ¬ IsResolvableSpace X

/-- Infinite regular connected feebly compact irresolvable space [pearl-2007-open-problems-ii,
Ch. 7, Question 10, p. 50; Type C (Consistency)]. Does there exist an infinite regular `T₁`
connected feebly compact irresolvable space? -/
def PavlovRegularConnectedFeeblyCompactIrresolvable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ RegularSpace X ∧ T1Space X ∧ IsCrowded X ∧ ConnectedSpace X ∧
    IsFeeblyCompact X ∧ ¬ IsResolvableSpace X

/-- Infinite Tychonoff connected pseudocompact irresolvable space [pearl-2007-open-problems-ii,
Ch. 7, Question 11, p. 50; Type C (Consistency)]. Does there exist an infinite Tychonoff
connected pseudocompact irresolvable space? -/
def PavlovTychonoffConnectedPseudocompactIrresolvable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ T35Space X ∧ IsCrowded X ∧ ConnectedSpace X ∧
    PseudocompactSpace X ∧ ¬ IsResolvableSpace X

/-- Gruenhage's regular open-hereditarily resolvable Baire topology on `ω₁`
[pearl-2007-open-problems-ii, Ch. 7, Question 12, p. 50; Type A (ZFC)]. Does there exist in ZFC
a regular `T₁` crowded Baire topology on a set of cardinality `ℵ₁` whose every nonempty open
subspace is resolvable? -/
def GruenhageRegularBaireOpenHereditarilyResolvableOmegaOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    #X = ℵ₁ ∧ RegularSpace X ∧ T1Space X ∧ IsCrowded X ∧ IsBaireSpace X ∧
    ∀ U : Set X, IsOpen U → U.Nonempty → IsResolvableSpace U

/-- Malykhin's irresolvable topological group of uncountable dispersion character
[pearl-2007-open-problems-ii, Ch. 7, Question 14, p. 51; Type C (Consistency)]. Does there exist
a Hausdorff irresolvable topological group whose nonempty open sets are all uncountable? -/
def MalykhinIrresolvableGroupUncountableDispersion : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ IsCrowded G ∧ ¬ IsResolvableSpace G ∧
    ∀ U : Set G, IsOpen U → U.Nonempty → ℵ₀ < #U

/-- Protasov's maximal regular left-topological group of uncountable dispersion character
[pearl-2007-open-problems-ii, Ch. 7, Question 16, p. 51; Type C (Consistency)]. Does there exist
a regular `T₁` left-topological group of uncountable dispersion character whose topology is
maximal among crowded topologies? -/
def ProtasovRegularLeftGroupMaximalUncountableDispersion : Prop :=
  ∃ (G : Type) (_ : Group G) (t : TopologicalSpace G),
    (∀ g : G, @Continuous G G t t (fun x => g * x)) ∧
    @RegularSpace G t ∧ @T1Space G t ∧ @IsCrowded G t ∧
    (∀ U : Set G, @IsOpen G t U → U.Nonempty → ℵ₀ < #U) ∧
    ∀ t' : TopologicalSpace G, t' ≤ t → @IsCrowded G t' → t' = t

/-- ZFC dense-in-itself nodec topological group [pearl-2007-open-problems-ii, Ch. 7, Question 18,
p. 51; Type A (ZFC)]. Does there exist in ZFC a crowded Hausdorff topological group in which
every nowhere dense subset is discrete? -/
def PavlovZfcNodecTopologicalGroup : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ IsCrowded G ∧ IsNodecSpace G

/-- Maximal topological space of uncountable pseudocharacter [pearl-2007-open-problems-ii, Ch. 7,
Question 19, p. 51; Type C (Consistency)]. Does there exist a `T₁` maximal crowded space whose
pseudocharacter is uncountable? -/
def PavlovMaximalSpaceUncountablePseudocharacter : Prop :=
  ∃ (X : Type) (t : TopologicalSpace X),
    @T1Space X t ∧ @IsCrowded X t ∧ ℵ₀ < @topPseudocharacter X t ∧
    ∀ t' : TopologicalSpace X, t' ≤ t → @IsCrowded X t' → t' = t

/-- Hausdorff isodyne space with non-`ω`-resolvable square [pearl-2007-open-problems-ii, Ch. 7,
Question 23, p. 52; Type A (ZFC)]. Does there exist a Hausdorff crowded isodyne space `X` such
that `X × X` is not `ω`-resolvable? -/
def PavlovHausdorffIsodyneSquareNotOmegaResolvable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ IsCrowded X ∧ IsIsodyneSpace X ∧ ¬ IsKappaResolvable (X × X) ℕ

/-- Hausdorff isodyne space with non-`3`-resolvable square [pearl-2007-open-problems-ii, Ch. 7,
Question 24, p. 52; Type A (ZFC)]. Does there exist a Hausdorff crowded isodyne space `X` such
that `X × X` is not `3`-resolvable? -/
def PavlovHausdorffIsodyneSquareNotThreeResolvable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ IsCrowded X ∧ IsIsodyneSpace X ∧ ¬ IsKappaResolvable (X × X) (Fin 3)

/-- Strongly extraresolvable space that is not maximally resolvable [pearl-2007-open-problems-ii,
Ch. 7, Question 26, p. 53; Type C (Consistency)]. Does there exist a crowded Tychonoff strongly
extraresolvable space that is not maximally resolvable? -/
def ComfortGarciaFerreiraStronglyExtraresolvableNotMaxResolvable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ IsCrowded X ∧ IsStronglyExtraresolvable X ∧ ¬ IsMaximallyResolvable X

/-- Alas's compact first-countable extraresolvable space in ZFC [pearl-2007-open-problems-ii,
Ch. 7, Question 27, p. 53; Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff
first-countable crowded extraresolvable space? -/
def AlasCompactFirstCountableExtraresolvableZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ FirstCountableTopology X ∧
    IsCrowded X ∧ IsExtraresolvable X

/-! ## Chapter 8: Scheepers — Topological Games and Ramsey Theory -/

/-- Berner–Juhász problem on an undetermined point-picking game `G₁(𝒟, 𝒟)` in ZFC
[pearl-2007-open-problems-ii, Ch. 8, Problem 1, p. 60; Type A (ZFC)]. Does there exist in ZFC a
regular `T₁` crowded space `X` for which neither player has a winning strategy in `G₁(𝒟, 𝒟)`? -/
def BernerJuhaszUndeterminedPointPickingGameZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ IsCrowded X ∧
    let 𝒟 : Set (Set X) := {D | Dense D}
    ¬ OneWinsG1 𝒟 𝒟 ∧ ¬ TwoWinsG1 𝒟 𝒟

/-- Equivalence of `S₁(𝒟, 𝒟)` and ONE lacking a winning strategy on countable irresolvable
spaces [pearl-2007-open-problems-ii, Ch. 8, Problem 2, p. 61; Type A (ZFC)]. For every countable
crowded irresolvable regular `T₁` space `X`, does `S₁(𝒟, 𝒟)` hold iff ONE has no winning
strategy in `G₁(𝒟, 𝒟)`? -/
def ScheepersCountableIrresolvableS1DDGameEquivalence : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Countable X → RegularSpace X → T1Space X → IsCrowded X → ¬ IsResolvableSpace X →
    let 𝒟 : Set (Set X) := {D | Dense D}
    (∀ D : ℕ → Set X, (∀ n, Dense (D n)) → ∃ d : ℕ → X, (∀ n, d n ∈ D n) ∧ Dense (range d)) ↔
      ¬ OneWinsG1 𝒟 𝒟

/-- Gruenhage's non-meta-Lindelöf locally compact space where TWO wins `G₁(Ω_∞, Γ_∞)`
[pearl-2007-open-problems-ii, Ch. 8, Problem 5, p. 64; Type A (ZFC)]. Does there exist a
non-compact locally compact Hausdorff space `X` that is not meta-Lindelöf, yet TWO has a winning
strategy in `G₁(Ω_∞, Γ_∞)` at infinity in `OnePoint X`? -/
def GruenhageLocallyCompactNonMetalindelofWinningTwoGame : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧ ¬ CompactSpace X ∧ T2Space X ∧ ¬ IsMetaLindelof X ∧
    TwoWinsG1 (pointClusterFamilies (OnePoint.infty : OnePoint X))
      (pointConvergeFamilies (OnePoint.infty : OnePoint X))

/-- Gruenhage's finite-power threshold problem for `G₁(Ω_x, Γ_x)` in ZFC
[pearl-2007-open-problems-ii, Ch. 8, Problem 6, p. 65; Type A (ZFC)]. For every `n ≥ 2`, does
there exist in ZFC a regular `T₁` space `X` such that ONE has no winning strategy in
`G₁(Ω_x, Γ_x)` at any point of `X^n`, yet ONE wins at some point of `X^{n+1}`? -/
def GruenhageFinitePowerGameThresholdZfc : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      RegularSpace X ∧ T1Space X ∧
      (∀ x : Fin n → X, ¬ OneWinsG1 (pointClusterFamilies x) (pointConvergeFamilies x)) ∧
      ∃ y : Fin (n + 1) → X, OneWinsG1 (pointClusterFamilies y) (pointConvergeFamilies y)

/-- Hrušák's `⁺`-Ramsey MAD family problem in ZFC [pearl-2007-open-problems-ii, Ch. 8, Problem 7,
p. 67; Type A (ZFC)]. Does there exist in ZFC a maximal almost disjoint family `ℬ` on `ℕ` whose
ideal `ℐ(ℬ)` is `⁺`-Ramsey (every `ℐ(ℬ)`-positive tree on `ℕ` has an infinite branch with
`ℐ(ℬ)`-positive range)? -/
def HrusakZfcPlusRamseyMadFamily : Prop :=
  ∃ ℬ : Set (Set ℕ), IsMADFamily ℬ ∧
    let inIdeal (A : Set ℕ) : Prop :=
      ∃ F : Finset (Set ℕ), (∀ b ∈ F, b ∈ ℬ) ∧ (A \ ⋃ b ∈ F, b).Finite
    ∀ T : ∀ n : ℕ, Set (Fin n → ℕ),
      (T 0).Nonempty →
      (∀ n, ∀ s ∈ T n, ∀ (k : ℕ),
        (fun i : Fin (n + 1) => if h : i.val < n then s ⟨i.val, h⟩ else k) ∈ T (n + 1) →
        s ∈ T n) →
      (∀ n, ∀ s ∈ T n, ¬ inIdeal {k : ℕ |
        (fun i : Fin (n + 1) => if h : i.val < n then s ⟨i.val, h⟩ else k) ∈ T (n + 1)}) →
      ∃ f : ℕ → ℕ, (∀ n, (fun i : Fin n => f i.val) ∈ T n) ∧ ¬ inIdeal (range f)

/-- Gruenhage–Ma problem on an undetermined moving-off game `G₁(Ω*_∞, Γ*_∞)` in ZFC
[pearl-2007-open-problems-ii, Ch. 8, Problem 8 & Problem 18, pp. 68 & 76; Type A (ZFC)]. Does
there exist in ZFC a non-compact locally compact normal Hausdorff (`T₄`) space `X` in which
neither player has a winning strategy in `G₁(Ω*_∞, Γ*_∞)` (equivalently in `BM(C_k(X))`)? -/
def GruenhageMaUndeterminedMovingOffGameZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧ ¬ CompactSpace X ∧ NormalSpace X ∧ T2Space X ∧
    ¬ OneWinsG1 (compactAvoidingFamilies X) (locallyFiniteCompactFamilies X) ∧
    ¬ TwoWinsG1 (compactAvoidingFamilies X) (locallyFiniteCompactFamilies X)

/-- Consistent separation of `S₁(𝒟_open, 𝒟_open)` from `S₁(𝒟_Ω, 𝒟_Ω)`
[pearl-2007-open-problems-ii, Ch. 8, Problem 10, p. 69; Type C (Consistency)]. Is it consistent
with ZFC that there exists a topological space satisfying `S₁(𝒟_open, 𝒟_open)` but not
`S₁(𝒟_Ω, 𝒟_Ω)`? -/
def ScheepersOpenDenseSelectionNotOmegaOpenDense : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SelectionS1 (openDenseFamilies X) (openDenseFamilies X) ∧
    ¬ SelectionS1 (omegaOpenDenseFamilies X) (omegaOpenDenseFamilies X)

/-- Game equivalence for `S₁(𝒟_Ω, 𝒟_Ω)` [pearl-2007-open-problems-ii, Ch. 8, Problem 11, p. 69;
Type A (ZFC)]. Does there exist a topological space `X` satisfying `S₁(𝒟_Ω, 𝒟_Ω)` for which ONE
has a winning strategy in `G₁(𝒟_Ω, 𝒟_Ω)`? -/
def ScheepersOmegaOpenDenseSelectionWithOneStrategy : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SelectionS1 (omegaOpenDenseFamilies X) (omegaOpenDenseFamilies X) ∧
    OneWinsG1 (omegaOpenDenseFamilies X) (omegaOpenDenseFamilies X)

/-- Consistency of Souslin lines none of which satisfy `S₁(𝒟_Ω, 𝒟_Ω)`
[pearl-2007-open-problems-ii, Ch. 8, Problem 12, p. 69; Type C (Consistency)]. Is it consistent
with ZFC that Souslin lines exist, yet no Souslin line satisfies `S₁(𝒟_Ω, 𝒟_Ω)`? -/
def ScheepersSouslinLinesWithoutOmegaOpenDenseSelection : Prop :=
  (∃ (S : Type) (_ : TopologicalSpace S), IsSouslinLine S) ∧
  ∀ (X : Type) [TopologicalSpace X], IsSouslinLine X →
    ¬ SelectionS1 (omegaOpenDenseFamilies X) (omegaOpenDenseFamilies X)

/-- Identification of Scheepers's cardinal `𝔧` with `cov(ℳ)` or `non(SMZ)`
[pearl-2007-open-problems-ii, Ch. 8, Problem 13, p. 72; Type A (ZFC)]. Does the least cardinal
`𝔧` forcing a winning strategy for ONE in `G₁(𝒦, 𝒟)` on every Tychonoff space of cellularity
`≥ 𝔧` equal either `cov(ℳ)` or `non(SMZ)`? -/
def ScheepersCardinalJEqualsCovMeagreOrUnifSmz : Prop :=
  let cardJ : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∀ (X : Type) [TopologicalSpace X],
      T35Space X → κ ≤ topCellularity X → OneWinsG1 (kOpenFamilies X) (openDenseFamilies X)}
  let nonSmz : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ A : Set ℝ, ¬ IsStrongMeasureZero A ∧ #A = κ}
  cardJ = covMeagre ∨ cardJ = nonSmz

/-- Consistency of Luzin sets with none `𝒦_Ω`-Lindelöf [pearl-2007-open-problems-ii, Ch. 8,
Problem 14, p. 72; Type C (Consistency)]. Is it consistent with ZFC that Luzin sets exist in
`ℝ`, yet no Luzin set is `𝒦_Ω`-Lindelöf? -/
def ScheepersLuzinSetsNoneKOmegaLindelof : Prop :=
  (∃ L : Set ℝ, IsLuzinSet L) ∧
  ∀ L : Set ℝ, IsLuzinSet L →
    ¬ ∀ 𝒰 ∈ kOmegaOpenFamilies L, ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ 𝒱 ∈ kOmegaOpenFamilies L

/-- Tsaban's game characterization problem for strong `γ`-sets [pearl-2007-open-problems-ii,
Ch. 8, Problem 15, p. 73; Type A (ZFC)]. For every set of reals `X ⊆ ℝ`, does the strong
`γ`-property `S₁((Ω[n]), Γ)` imply that ONE has no winning strategy in `G₁((Ω[n]), Γ)`? -/
def TsabanStrongGammaSetGameEquivalence : Prop :=
  ∀ X : Set ℝ,
    let nCovers (n : ℕ) : Set (Set (Set X)) :=
      {𝒰 | IsOpenCover 𝒰 ∧ univ ∉ 𝒰 ∧
        ∀ F : Finset X, F.card ≤ n + 1 → ∃ U ∈ 𝒰, (F : Set X) ⊆ U}
    (∀ 𝒰 : ℕ → Set (Set X), (∀ n, 𝒰 n ∈ nCovers n) →
      ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰 n) ∧ range U ∈ gammaCovers X) →
    ¬ OneWinsG1Seq nCovers (gammaCovers X)

/-- Galvin's Banach–Mazur box-power Baire conjecture [pearl-2007-open-problems-ii, Ch. 8,
Conjecture 1, p. 74; Type A (ZFC)]. For every infinite cardinal `μ`, does there exist a cardinal
`κ` such that for every topological space `X` of `π`-weight `μ`, TWO has a winning strategy in
`BM(X)` iff the box-product power `X^κ` is Baire? -/
def GalvinBanachMazurBoxPowerBaireConjecture : Prop :=
  ∀ μ : Cardinal.{0}, ℵ₀ ≤ μ →
    ∃ κ : Type, ∀ (X : Type) [TopologicalSpace X], topPiWeight X = μ →
      (TwoWinsBM X ↔ @IsBaireSpace (κ → X) (boxPowerTopology κ X))

/-- Box-power Baireness of `C_k(X)` implying paracompactness [pearl-2007-open-problems-ii, Ch. 8,
Problem 16, p. 75; Type A (ZFC)]. For every non-compact locally compact Hausdorff space `X`, if
the box-topology power of `π(C_k(X))⁺` copies of `C_k(X)` is Baire, must `X` be paracompact? -/
def ScheepersBoxPowerCkBaireImpliesParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    LocallyCompactSpace X → ¬ CompactSpace X → T2Space X →
    ∀ κ : Type, #κ = Order.succ (topPiWeight C(X, ℝ)) →
      @IsBaireSpace (κ → C(X, ℝ)) (boxPowerTopology κ C(X, ℝ)) → ParacompactSpace X

/-- Gruenhage's equivalence of `BM(C_k(X))` and `G₁(Ω*_∞, Γ*_∞)` for player ONE
[pearl-2007-open-problems-ii, Ch. 8, Problem 17(1), pp. 75–76; Type A (ZFC)]. For every
non-compact Tychonoff space `X`, does ONE have no winning strategy in `BM(C_k(X))` iff ONE has
no winning strategy in `G₁(Ω*_∞, Γ*_∞)`? -/
def GruenhageBanachMazurCkVsMovingOffOneStrategy : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → ¬ CompactSpace X →
    (¬ OneWinsBM C(X, ℝ) ↔
      ¬ OneWinsG1 (compactAvoidingFamilies X) (locallyFiniteCompactFamilies X))

/-- Gruenhage's equivalence of `BM(C_k(X))` and `G₁(Ω*_∞, Γ*_∞)` for player TWO
[pearl-2007-open-problems-ii, Ch. 8, Problem 17(2), pp. 75–76; Type A (ZFC)]. For every
non-compact Tychonoff space `X`, does TWO have a winning strategy in `BM(C_k(X))` iff TWO has a
winning strategy in `G₁(Ω*_∞, Γ*_∞)`? -/
def GruenhageBanachMazurCkVsMovingOffTwoStrategy : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → ¬ CompactSpace X →
    (TwoWinsBM C(X, ℝ) ↔
      TwoWinsG1 (compactAvoidingFamilies X) (locallyFiniteCompactFamilies X))

/-- Scheepers's upper bound conjecture for the Rothberger spectrum of `ℝ`
[pearl-2007-open-problems-ii, Ch. 8, Conjecture 2, p. 76; Type A (ZFC)]. In ZFC, is every ordinal
in the `S₁(𝒪, 𝒪)`-spectrum of `ℝ` either finite or a limit ordinal `≤ ω₁`? -/
def ScheepersRothbergerSpectrumRealsUpperBound : Prop :=
  ∀ (Y : Set ℝ) (γ : Ordinal.{0}),
    IsRothbergerSpace Y →
    TwoWinsG1Ord γ (openCovers Y) (openCovers Y) →
    (∀ β < γ, ¬ TwoWinsG1Ord β (openCovers Y) (openCovers Y)) →
    γ < Ordinal.omega0 ∨ (γ ≤ Ordinal.omega 1 ∧ γ ≠ 0 ∧ ∀ β < γ, β + 1 < γ)

/-- Intermediate Rothberger spectrum of `ℝ` [pearl-2007-open-problems-ii, Ch. 8, Problem 19,
p. 76; Type C (Consistency)]. Is it consistent with ZFC that the `S₁(𝒪, 𝒪)`-spectrum of `ℝ` lies
strictly between `(ω + 1) ∪ {ω₁}` and `ω ∪ {α ≤ ω₁ | α limit}`? -/
def ScheepersRothbergerSpectrumRealsIntermediate : Prop :=
  let inSpec (γ : Ordinal.{0}) : Prop :=
    ∃ Y : Set ℝ, IsRothbergerSpace Y ∧
      TwoWinsG1Ord γ (rothbergerGameCovers Y) (rothbergerGameCovers Y) ∧
      ∀ β < γ, ¬ TwoWinsG1Ord β (rothbergerGameCovers Y) (rothbergerGameCovers Y)
  (∀ γ, (γ ≤ Ordinal.omega0 ∨ γ = Ordinal.omega 1) → inSpec γ) ∧
  (∃ γ, inSpec γ ∧ ¬ (γ ≤ Ordinal.omega0 ∨ γ = Ordinal.omega 1)) ∧
  (∀ γ, inSpec γ → γ < Ordinal.omega0 ∨ (γ ≤ Ordinal.omega 1 ∧ γ ≠ 0 ∧ ∀ β < γ, β + 1 < γ)) ∧
  ∃ γ, (γ < Ordinal.omega0 ∨ (γ ≤ Ordinal.omega 1 ∧ γ ≠ 0 ∧ ∀ β < γ, β + 1 < γ)) ∧ ¬ inSpec γ

/-- Space whose Rothberger spectrum is `ω₁ + 1` [pearl-2007-open-problems-ii, Ch. 8, Conjecture
3, p. 77; Type A (ZFC)]. Does there exist a topological space `X` whose `S₁(𝒪, 𝒪)`-spectrum is
precisely `{γ | γ ≤ ω₁}`? -/
def ScheepersRothbergerSpectrumOmegaOnePlusOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ∀ γ : Ordinal.{0},
      (∃ Y : Set X, IsRothbergerSpace Y ∧
        TwoWinsG1Ord γ (rothbergerGameCovers Y) (rothbergerGameCovers Y) ∧
        ∀ β < γ, ¬ TwoWinsG1Ord β (rothbergerGameCovers Y) (rothbergerGameCovers Y)) ↔
      γ ≤ Ordinal.omega 1

/-- CH determination of the `S₁(Ω, Ω)`-spectrum of `ℝ` [pearl-2007-open-problems-ii, Ch. 8,
Conjecture 4, p. 77; Type B (Conditional)]. Does CH imply that the `S₁(Ω, Ω)`-spectrum of `ℝ`
equals `{ω^α | 0 ≤ α < ω₁} ∪ {ω₁}` (the additively indecomposable nonzero ordinals `< ω₁`,
together with `ω₁`)? -/
def ScheepersChOmegaOmegaSpectrumReals : Prop :=
  Cardinal.continuum.{0} = ℵ₁ →
    ∀ γ : Ordinal.{0},
      (∃ Y : Set ℝ, SelectionS1 (omegaCovers Y) (omegaCovers Y) ∧
        TwoWinsG1Ord γ (omegaCovers Y) (omegaCovers Y) ∧
        ∀ β < γ, ¬ TwoWinsG1Ord β (omegaCovers Y) (omegaCovers Y)) ↔
      (γ = Ordinal.omega 1 ∨ (γ < Ordinal.omega 1 ∧ 0 < γ ∧ ∀ β₁ < γ, ∀ β₂ < γ, β₁ + β₂ < γ))

/-- Telgársky's `k`-tactic hierarchy conjecture for the Banach–Mazur game
[pearl-2007-open-problems-ii, Ch. 8, Conjecture 5, p. 78; Type A (ZFC)]. For every `k : ℕ`, does
there exist a topological space `X` in which TWO has a winning `(k + 2)`-tactic in `BM(X)` but
no winning `(k + 1)`-tactic? -/
def TelgarskyBanachMazurKTacticHierarchy : Prop :=
  ∀ k : ℕ, ∃ (X : Type) (_ : TopologicalSpace X),
    TwoWinsBMKTactic X (k + 1) ∧ ¬ TwoWinsBMKTactic X k

/-- Banach–Mazur winning strategy without any winning `k`-tactic [pearl-2007-open-problems-ii,
Ch. 8, Problem 20, p. 78; Type A (ZFC)]. Does there exist a topological space `X` in which TWO
has a winning perfect-information strategy in `BM(X)` yet no winning `(k + 1)`-tactic for any
`k : ℕ`? -/
def ScheepersBanachMazurNoKTacticForAnyK : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TwoWinsBM X ∧ ∀ k : ℕ, ¬ TwoWinsBMKTactic X k

/-- Banach–Mazur winning strategy without a winning `2`-tactic [pearl-2007-open-problems-ii,
Ch. 8, Problem 21, p. 78; Type A (ZFC)]. Does there exist a topological space `X` in which TWO
has a winning perfect-information strategy in `BM(X)` yet no winning `2`-tactic? -/
def ScheepersBanachMazurNoTwoTactic : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TwoWinsBM X ∧ ¬ TwoWinsBMKTactic X 1

/-- The `3`-tactic conjecture for monotonic ideal games [pearl-2007-open-problems-ii, Ch. 8,
Conjecture 6, p. 79; Type A (ZFC)]. For every free ideal `ℐ` on an infinite set `S`, if TWO has
a winning `(k + 1)`-tactic in `MG(ℐ)` for some `k`, must TWO have a winning `3`-tactic? -/
def ScheepersMonotonicIdealGameThreeTacticConjecture : Prop :=
  ∀ (S : Type) (ℐ : Set (Set S)),
    Infinite S → IsFreeIdeal ℐ →
    (∃ k : ℕ, TwoWinsMGKTactic ℐ k) → TwoWinsMGKTactic ℐ 2

/-- The countable-finite `2`-tactic conjecture [pearl-2007-open-problems-ii, Ch. 8, Conjecture 7,
p. 79; Type A (ZFC)]. For every infinite set `S`, does TWO have a winning `2`-tactic in the
monotonic ideal game `MG([S]^{<ℵ₀})`? -/
def ScheepersCountableFiniteGameTwoTacticConjecture : Prop :=
  ∀ S : Type, Infinite S → TwoWinsMGKTactic {A : Set S | A.Finite} 1

/-- The coding strategy conjecture for weakly monotonic ideal games [pearl-2007-open-problems-ii,
Ch. 8, Conjecture 8, p. 79; Type A (ZFC)]. For every free ideal `ℐ` on an infinite set `S`, does
TWO have a winning coding strategy in `WMG(ℐ)`? -/
def ScheepersWeaklyMonotonicIdealGameCodingStrategy : Prop :=
  ∀ (S : Type) (ℐ : Set (Set S)),
    Infinite S → IsFreeIdeal ℐ → TwoWinsWMGCoding ℐ

/-- Luzin set failing the partition relation `𝒦_Ω → (𝒦)²_2` [pearl-2007-open-problems-ii, Ch. 8,
Problem 22, p. 81; Type C (Consistency)]. Does there exist a Luzin set `X ⊆ ℝ` that fails the
partition relation `𝒦_Ω → (𝒦)²_2`? -/
def ScheepersLuzinSetWithoutKOmegaPartition : Prop :=
  ∃ X : Set ℝ, IsLuzinSet X ∧
    ¬ ∀ 𝒰 ∈ kOmegaOpenFamilies X, ∀ c : Set X → Set X → Bool, (∀ U V, c U V = c V U) →
      ∃ b : Bool, ∃ 𝒱 ⊆ 𝒰, 𝒱 ∈ kOpenFamilies X ∧ ∀ U ∈ 𝒱, ∀ V ∈ 𝒱, U ≠ V → c U V = b

/-- Luzin set satisfying `𝒦_Ω → (𝒦)²_2` without being `𝒦_Ω`-Lindelöf
[pearl-2007-open-problems-ii, Ch. 8, Problem 23, p. 81; Type C (Consistency)]. Does there exist
a Luzin set `X ⊆ ℝ` satisfying `𝒦_Ω → (𝒦)²_2` that is not `𝒦_Ω`-Lindelöf? -/
def ScheepersLuzinSetKOmegaPartitionNotKOmegaLindelof : Prop :=
  ∃ X : Set ℝ, IsLuzinSet X ∧
    (∀ 𝒰 ∈ kOmegaOpenFamilies X, ∀ c : Set X → Set X → Bool, (∀ U V, c U V = c V U) →
      ∃ b : Bool, ∃ 𝒱 ⊆ 𝒰, 𝒱 ∈ kOpenFamilies X ∧ ∀ U ∈ 𝒱, ∀ V ∈ 𝒱, U ≠ V → c U V = b) ∧
    ¬ ∀ 𝒰 ∈ kOmegaOpenFamilies X, ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ 𝒱 ∈ kOmegaOpenFamilies X

/-! ## Chapter 9: Tsaban — Selection Principles and Special Sets of Reals -/

/-- `F_σ`-heredity of `S₁(Γ, Ω)` for sets of reals [pearl-2007-open-problems-ii, Ch. 9,
Problem 6.2 (`S₁` part), p. 95; Type A (ZFC)]. If `X ⊆ ℝ` satisfies `S₁(Γ, Ω)` and `Y ⊆ X` is
an `F_σ` subset of `X`, must `Y` satisfy `S₁(Γ, Ω)`? -/
def TsabanS1GammaOmegaFsigmaHereditary : Prop :=
  ∀ X : Set ℝ, SelectionS1 (gammaCovers X) (omegaCovers X) →
    ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) →
      SelectionS1 (gammaCovers ↥(⋃ n, F n)) (omegaCovers ↥(⋃ n, F n))

/-- Product of a set of size `< 𝔭` with a Hausdorff-dimension-zero set
[pearl-2007-open-problems-ii, Ch. 9, Problem 6.8, p. 92; Type A (ZFC)]. If `X ⊆ ℝ` has
cardinality `< 𝔭` and `Y ⊆ ℝ` has Hausdorff dimension zero, must `X ×ˢ Y` have Hausdorff
dimension zero? -/
def TsabanSmallSetBelowPTimesHausdorffDimZero : Prop :=
  ∀ X Y : Set ℝ, #X < pseudoIntersectionNumber → IsHausdorffDimZeroReal Y →
    IsHausdorffDimZeroPlane (X ×ˢ Y)

/-- Krawczyk's consistency problem on products of `γ`-sets with Hausdorff-dimension-zero sets
[pearl-2007-open-problems-ii, Ch. 9, Problem 6.9, p. 92; Type C (Consistency)]. Is it
consistent with ZFC that uncountable `γ`-sets of reals exist, yet `X ×ˢ Y` has Hausdorff
dimension zero for every `γ`-set `X ⊆ ℝ` and every Hausdorff-dimension-zero `Y ⊆ ℝ`? -/
def KrawczykUncountableGammaSetsHausdorffDimZeroProduct : Prop :=
  (∃ X : Set ℝ, ¬ X.Countable ∧ IsGammaSpace X) ∧
  ∀ X Y : Set ℝ, IsGammaSpace X → IsHausdorffDimZeroReal Y →
    IsHausdorffDimZeroPlane (X ×ˢ Y)

/-- Consistent additivity of `S_fin(Γ, Ω)` for sets of reals [pearl-2007-open-problems-ii, Ch. 9,
Problem 6.10 (`S_fin(Γ, Ω)` part), p. 92; Type C (Consistency)]. Is it consistent with ZFC that
the union of any two `S_fin(Γ, Ω)` subsets of `ℝ` satisfies `S_fin(Γ, Ω)`? -/
def TsabanSfinGammaOmegaConsistentlyAdditive : Prop :=
  ∀ X Y : Set ℝ,
    SelectionSfin (gammaCovers X) (omegaCovers X) →
    SelectionSfin (gammaCovers Y) (omegaCovers Y) →
    SelectionSfin (gammaCovers ↥(X ∪ Y)) (omegaCovers ↥(X ∪ Y))

/-- Heredity of `S₁(B_Τ, B_Γ)` for sets of reals [pearl-2007-open-problems-ii, Ch. 9, Problem 7.4
(`S₁(B_Τ, B_Γ)` part), p. 94; Type A (ZFC)]. If `X ⊆ ℝ` satisfies `S₁(B_Τ, B_Γ)`, must every
subset `Y ⊆ X` also satisfy `S₁(B_Τ, B_Γ)`? -/
def TsabanS1BorelTauGammaHereditary : Prop :=
  ∀ X Y : Set ℝ, Y ⊆ X →
    SelectionS1 (borelTauCovers X) (borelGammaCovers X) →
    SelectionS1 (borelTauCovers Y) (borelGammaCovers Y)

/-- Heredity of `S_fin(B_Τ, B_Τ)` for sets of reals [pearl-2007-open-problems-ii, Ch. 9,
Problem 7.4 (`S_fin(B_Τ, B_Τ)` part), p. 94; Type A (ZFC)]. If `X ⊆ ℝ` satisfies
`S_fin(B_Τ, B_Τ)`, must every subset `Y ⊆ X` satisfy `S_fin(B_Τ, B_Τ)`? -/
def TsabanSfinBorelTauTauHereditary : Prop :=
  ∀ X Y : Set ℝ, Y ⊆ X →
    SelectionSfin (borelTauCovers X) (borelTauCovers X) →
    SelectionSfin (borelTauCovers Y) (borelTauCovers Y)

/-- Additivity of `S_fin(Τ, Τ)` for sets of reals [pearl-2007-open-problems-ii, Ch. 9,
Problem 7.5 (`S_fin(Τ, Τ)` part), p. 94; Type A (ZFC)]. Is the union of any two `S_fin(Τ, Τ)`
subsets of `ℝ` again `S_fin(Τ, Τ)`? -/
def TsabanSfinTauTauAdditive : Prop :=
  ∀ X Y : Set ℝ,
    SelectionSfin (tauCovers X) (tauCovers X) →
    SelectionSfin (tauCovers Y) (tauCovers Y) →
    SelectionSfin (tauCovers ↥(X ∪ Y)) (tauCovers ↥(X ∪ Y))

/-- Additivity of `U_fin(𝒪, Τ)` for sets of reals [pearl-2007-open-problems-ii, Ch. 9,
Problem 7.5 (`U_fin(𝒪, Τ)` part), p. 94; Type A (ZFC)]. Is the union of any two `U_fin(𝒪, Τ)`
subsets of `ℝ` again `U_fin(𝒪, Τ)`? -/
def TsabanUfinOpenTauAdditive : Prop :=
  ∀ X Y : Set ℝ,
    SelectionUfin (openCovers X) (tauCovers X) →
    SelectionUfin (openCovers Y) (tauCovers Y) →
    SelectionUfin (openCovers ↥(X ∪ Y)) (tauCovers ↥(X ∪ Y))

/-- Preservation of `S₁(Τ, Τ)` under finite powers of sets of reals [pearl-2007-open-problems-ii,
Ch. 9, Problem 7.6 (`S₁(Τ, Τ)` part), p. 94; Type A (ZFC)]. If `X ⊆ ℝ` satisfies `S₁(Τ, Τ)`,
must every finite power `X^k` satisfy `S₁(Τ, Τ)`? -/
def TsabanS1TauTauFinitePowers : Prop :=
  ∀ (X : Set ℝ) (k : ℕ),
    SelectionS1 (tauCovers X) (tauCovers X) →
    SelectionS1 (tauCovers (Fin k → X)) (tauCovers (Fin k → X))

/-- Whether the Cantor space `{0, 1}^ℕ` satisfies `Τ*_Γ` [pearl-2007-open-problems-ii, Ch. 9,
Problem 7.7, p. 94; Type A (ZFC)]. Does every countable open `τ*`-cover of `{0, 1}^ℕ` contain a
`γ`-cover? -/
def TsabanCantorSetTauStarToGamma : Prop :=
  ∀ U : ℕ → Set (ℕ → Bool),
    (∀ n, IsOpen (U n) ∧ U n ≠ univ) →
    (∀ x : ℕ → Bool, {n : ℕ | x ∈ U n}.Infinite) →
    (∃ r : (ℕ → Bool) → Set ℕ,
      (∀ x, (r x).Infinite ∧ r x ⊆ {n : ℕ | x ∈ U n}) ∧
      ∀ x y, (r x \ r y).Finite ∨ (r y \ r x).Finite) →
    ∃ S : Set ℕ, S.Infinite ∧ ∀ x : ℕ → Bool, {n ∈ S | x ∉ U n}.Finite

/-- Equality of `U_fin(𝒪, Τ)` and `S_fin(Ω, 𝒪_{τ-gp})` for sets of reals
[pearl-2007-open-problems-ii, Ch. 9, Problem 7.8, p. 94; Type A (ZFC)]. Does `U_fin(𝒪, Τ)`
coincide with `S_fin(Ω, 𝒪_{τ-gp})` for all subsets of `ℝ`? -/
def TsabanUfinOpenTauEqualsSfinOmegaTauGroupable : Prop :=
  ∀ X : Set ℝ,
    let tauGroupable : Set (Set (Set X)) :=
      {𝒰 | IsOpenCover 𝒰 ∧ ∃ F : ℕ → Finset (Set X),
        (∀ n, ∀ U ∈ F n, U ∈ 𝒰) ∧ Pairwise (fun m n => Disjoint (F m) (F n)) ∧
        (⋃ n, (F n : Set (Set X))) = 𝒰 ∧
        ((∀ n, (⋃ U ∈ F n, U) = univ) ∨ range (fun n => ⋃ U ∈ F n, U) ∈ tauCovers X)}
    SelectionUfin (openCovers X) (tauCovers X) ↔ SelectionSfin (omegaCovers X) tauGroupable

/-- Equality of `S₁(Ω, Ω)` and `S₁(Ω, 𝒪_{ω-gp})` for sets of reals [pearl-2007-open-problems-ii,
Ch. 9, Problem 7.9, p. 95; Type A (ZFC)]. Does `S₁(Ω, Ω)` coincide with `S₁(Ω, 𝒪_{ω-gp})` for
all subsets of `ℝ`? -/
def TsabanS1OmegaOmegaEqualsS1OmegaOmegaGroupable : Prop :=
  ∀ X : Set ℝ,
    let omegaGroupable : Set (Set (Set X)) :=
      {𝒰 | IsOpenCover 𝒰 ∧ ∃ F : ℕ → Finset (Set X),
        (∀ n, ∀ U ∈ F n, U ∈ 𝒰) ∧ Pairwise (fun m n => Disjoint (F m) (F n)) ∧
        (⋃ n, (F n : Set (Set X))) = 𝒰 ∧
        ((∀ n, (⋃ U ∈ F n, U) = univ) ∨ range (fun n => ⋃ U ∈ F n, U) ∈ omegaCovers X)}
    SelectionS1 (omegaCovers X) (omegaCovers X) ↔ SelectionS1 (omegaCovers X) omegaGroupable

/-- Equality of `U_fin(𝒪, Ω)` and `Λ_{𝒪_{ω-gp}}` for sets of reals [pearl-2007-open-problems-ii,
Ch. 9, Problem 7.10, p. 95; Type A (ZFC)]. Does `U_fin(𝒪, Ω)` hold for `X ⊆ ℝ` iff every
countable large open cover of `X` is `ω`-groupable? -/
def TsabanUfinOpenOmegaEqualsLargeOmegaGroupable : Prop :=
  ∀ X : Set ℝ,
    let omegaGroupable : Set (Set (Set X)) :=
      {𝒰 | IsOpenCover 𝒰 ∧ ∃ F : ℕ → Finset (Set X),
        (∀ n, ∀ U ∈ F n, U ∈ 𝒰) ∧ Pairwise (fun m n => Disjoint (F m) (F n)) ∧
        (⋃ n, (F n : Set (Set X))) = 𝒰 ∧
        ((∀ n, (⋃ U ∈ F n, U) = univ) ∨ range (fun n => ⋃ U ∈ F n, U) ∈ omegaCovers X)}
    SelectionUfin (openCovers X) (omegaCovers X) ↔
      ∀ 𝒰 ∈ largeCovers X, 𝒰.Countable → 𝒰 ∈ omegaGroupable

/-- Implication from `Split(Ω, Τ)` to `Split(Λ, Λ)` for sets of reals
[pearl-2007-open-problems-ii, Ch. 9, Problem 8.1(2), p. 95; Type A (ZFC)]. Does `Split(Ω, Τ)`
imply `Split(Λ, Λ)` for every subset of `ℝ`? -/
def TsabanSplitOmegaTauImpliesSplitLambdaLambda : Prop :=
  ∀ X : Set ℝ,
    SplitCovers (omegaCovers X) (tauCovers X) → SplitCovers (largeCovers X) (largeCovers X)

/-- Heredity of `Split(B_Ω, B_Ω)` for sets of reals [pearl-2007-open-problems-ii, Ch. 9,
Problem 8.6, p. 96; Type A (ZFC)]. If `X ⊆ ℝ` satisfies `Split(B_Ω, B_Ω)`, must every subset
`Y ⊆ X` satisfy `Split(B_Ω, B_Ω)`? -/
def TsabanSplitBorelOmegaOmegaHereditary : Prop :=
  ∀ X Y : Set ℝ, Y ⊆ X →
    SplitCovers (borelOmegaCovers X) (borelOmegaCovers X) →
    SplitCovers (borelOmegaCovers Y) (borelOmegaCovers Y)

/-- Preservation of `Split(Τ, Τ)` under finite powers of sets of reals
[pearl-2007-open-problems-ii, Ch. 9, Problem 8.7 (`Split(Τ, Τ)` part), p. 96; Type A (ZFC)]. If
`X ⊆ ℝ` satisfies `Split(Τ, Τ)`, must every finite power `X^k` satisfy `Split(Τ, Τ)`? -/
def TsabanSplitTauTauFinitePowers : Prop :=
  ∀ (X : Set ℝ) (k : ℕ),
    SplitCovers (tauCovers X) (tauCovers X) →
    SplitCovers (tauCovers (Fin k → X)) (tauCovers (Fin k → X))

/-- Additivity of `S₁(Γ, Τ)` for sets of reals [pearl-2007-open-problems-ii, Ch. 9, Problem 7.5
(`S₁(Γ, Τ)` part), p. 94; Type A (ZFC)]. Is the union of any two `S₁(Γ, Τ)` subsets of `ℝ` again
`S₁(Γ, Τ)`? -/
def TsabanS1GammaTauAdditive : Prop :=
  ∀ X Y : Set ℝ,
    SelectionS1 (gammaCovers X) (tauCovers X) →
    SelectionS1 (gammaCovers Y) (tauCovers Y) →
    SelectionS1 (gammaCovers ↥(X ∪ Y)) (tauCovers ↥(X ∪ Y))

/-- Critical cardinality of `κ`-Fréchetness for `C_p(X)` [pearl-2007-open-problems-ii, Ch. 9,
Problem 9.4, p. 97; Type A (ZFC)]. Does the minimal cardinality of a set `X ⊆ ℝ` such that
`C_p(X)` fails to be `κ`-Fréchet (`𝒪(Ω_x)_{Γ_x}`) equal the bounding number `𝔟`? -/
def TsabanCpKappaFrechetCriticalCardinality : Prop :=
  sInf {κ : Cardinal.{0} | ∃ X : Set ℝ, #X = κ ∧
    ¬ ∀ (f : CpSpace X) (U : Set (CpSpace X)),
      IsOpen U → f ∈ closure U \ U → ∃ s : ℕ → CpSpace X, (∀ n, s n ∈ U) ∧ Tendsto s atTop (𝓝 f)} =
    boundingNumber

/-- Transfer of meagre-additivity from `[0, 1]` to `{0, 1}^ℕ` [pearl-2007-open-problems-ii,
Ch. 9, Problem 12.6 (meagre-additive part), p. 105; Type A (ZFC)]. If `X ⊆ [0, 1]` is
meagre-additive in `ℝ`, must its binary-expansion preimage in `{0, 1}^ℕ` be meagre-additive? -/
def TsabanMeagreAdditiveRealToCantor : Prop :=
  ∀ X : Set ℝ, X ⊆ Set.Icc (0 : ℝ) 1 →
    (∀ M : Set ℝ, IsMeagre M → IsMeagre {z : ℝ | ∃ x ∈ X, ∃ m ∈ M, z = x + m}) →
    let Xc : Set (ℕ → Bool) := {x | ∃ r ∈ X, IsBinaryExpansionOf x r}
    ∀ M : Set (ℕ → Bool), IsMeagre M →
      IsMeagre {z : ℕ → Bool | ∃ x ∈ Xc, ∃ m ∈ M, ∀ n, z n = Bool.xor (x n) (m n)}

/-- Transfer of null-additivity from `[0, 1]` to `{0, 1}^ℕ` [pearl-2007-open-problems-ii, Ch. 9,
Problem 12.6 (null-additive part), p. 105; Type A (ZFC)]. If `X ⊆ [0, 1]` is Lebesgue
null-additive in `ℝ`, must its binary-expansion preimage in `{0, 1}^ℕ` be Haar null-additive? -/
def TsabanNullAdditiveRealToCantor : Prop :=
  ∀ X : Set ℝ, X ⊆ Set.Icc (0 : ℝ) 1 →
    (∀ N : Set ℝ, IsRealNull N → IsRealNull {z : ℝ | ∃ x ∈ X, ∃ y ∈ N, z = x + y}) →
    let Xc : Set (ℕ → Bool) := {x | ∃ r ∈ X, IsBinaryExpansionOf x r}
    ∀ N : Set (ℕ → Bool), IsCantorNull N →
      IsCantorNull {z : ℕ → Bool | ∃ x ∈ Xc, ∃ y ∈ N, ∀ n, z n = Bool.xor (x n) (y n)}

/-! ## Chapter 11: Bagaria — Thin-Tall Spaces and Cardinal Sequences -/

/-- ZFC existence of an LCS space of width `ℵ₁` and height `ω₂` [pearl-2007-open-problems-ii,
Ch. 11, Problem 4.3 (ZFC), p. 110; Type A (ZFC)]. Does there exist in ZFC a locally compact
scattered Hausdorff space of width at most `ℵ₁` and Cantor–Bendixson height `ω₂`? -/
def BagariaLcsSpaceWidthAlephOneHeightOmegaTwoZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧
    (∀ α : Ordinal.{0},
      #((iteratedDerivedSet (univ : Set X) α \
        iteratedDerivedSet (univ : Set X) (α + 1) : Set X)) ≤ ℵ₁) ∧
    iteratedDerivedSet (univ : Set X) (Ordinal.omega 2 : Ordinal.{0}) = ∅ ∧
    ∀ β < (Ordinal.omega 2 : Ordinal.{0}), (iteratedDerivedSet (univ : Set X) β).Nonempty

/-- GCH existence of an LCS space of width `ℵ₁` and height `ω₂` [pearl-2007-open-problems-ii,
Ch. 11, Problem 4.3 (GCH), p. 110; Type B (Conditional)]. Does GCH imply the existence of a
locally compact scattered Hausdorff space of width at most `ℵ₁` and height `ω₂`? -/
def BagariaLcsSpaceWidthAlephOneHeightOmegaTwoGch : Prop :=
  (∀ κ : Cardinal.{0}, ℵ₀ ≤ κ → (2 : Cardinal.{0}) ^ κ = Order.succ κ) →
    BagariaLcsSpaceWidthAlephOneHeightOmegaTwoZfc

/-- Realizing every LCS cardinal sequence by a Baumgartner `LCS(θ)`-structure
[pearl-2007-open-problems-ii, Ch. 11, §6, p. 112; Type A (ZFC)]. Whenever a locally compact
scattered Hausdorff space `X` has height `η` with infinite levels, must there exist a
Baumgartner `LCS(θ)`-structure realizing the same cardinal sequence? -/
def BagariaEveryLcsCardinalSequenceHasLcsStructure : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (η : Ordinal.{0}),
    LocallyCompactSpace X → T2Space X → ScatteredSpace X →
    iteratedDerivedSet (univ : Set X) η = ∅ →
    (∀ α < η, ℵ₀ ≤ #((iteratedDerivedSet (univ : Set X) α \
      iteratedDerivedSet (univ : Set X) (α + 1) : Set X))) →
    ∃ (T : Type) (po : PartialOrder T) (lvl : T → Ordinal.{0}),
      (∀ t : T, lvl t < η) ∧
      (∀ α < η, #{t : T | lvl t = α} = #((iteratedDerivedSet (univ : Set X) α \
        iteratedDerivedSet (univ : Set X) (α + 1) : Set X))) ∧
      (∀ s t : T, po.lt s t → lvl s < lvl t) ∧
      (∀ s t : T, s ≠ t → ∃ F : Finset T,
        (∀ u ∈ F, po.le u s ∧ po.le u t) ∧
        ∀ u : T, po.le u s → po.le u t → ∃ v ∈ F, po.le u v) ∧
      ∀ α β : Ordinal.{0}, α < β → β < η → ∀ t : T, lvl t = β →
        {s : T | lvl s = α ∧ po.lt s t}.Infinite

/-! ## Chapter 12: Dow — Sequential Order -/

/-- Compact sequential space of infinite sequential order under `𝔰 = 𝔠 > ℵ₁`
[pearl-2007-open-problems-ii, Ch. 12, Question 4 (`𝔰 = 𝔠` part), p. 118; Type C (Consistency)].
Is it consistent with `𝔰 = 𝔠 > ℵ₁` that there exists a compact Hausdorff sequential space of
infinite sequential order? -/
def DowCompactSequentialInfiniteOrderSEqC : Prop :=
  splittingNumber = Cardinal.continuum.{0} ∧ ℵ₁ < Cardinal.continuum.{0} ∧
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ SequentialSpace X ∧
    ∀ n : ℕ, ¬ HasFiniteSequentialOrderLe X n

/-- Realization of every compact sequential order by a scattered compactum
[pearl-2007-open-problems-ii, Ch. 12, Question 5 (general `α`), p. 118; Type A (ZFC)]. For every
ordinal `α ≤ ω₁`, if there exists a compact Hausdorff sequential space of sequential order `α`,
must there exist a scattered compact Hausdorff sequential space of sequential order `α`? -/
def DowCompactSequentialOrderRealizedByScattered : Prop :=
  ∀ α : Ordinal.{0}, α ≤ Ordinal.omega 1 →
    (∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧ SequentialSpace X ∧ HasExactSeqOrder X α) →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      CompactSpace Y ∧ T2Space Y ∧ ScatteredSpace Y ∧ SequentialSpace Y ∧ HasExactSeqOrder Y α

/-! ## Chapter 13: Eisworth — On D-Spaces -/

/-- Hereditarily Lindelöf regular spaces as D-spaces [pearl-2007-open-problems-ii, Ch. 13,
Question 1 (hereditarily Lindelöf case), p. 130; Type A (ZFC)]. Is every regular `T₁`
hereditarily Lindelöf space a D-space? -/
def EisworthHereditarilyLindelofIsDSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → HereditarilyLindelofSpace X → IsDSpace X

/-- Countably metacompact weakly `θ`-refinable Tychonoff spaces as D-spaces
[pearl-2007-open-problems-ii, Ch. 13, Question 4, p. 130; Type A (ZFC)]. Is every countably
metacompact weakly `θ`-refinable Tychonoff space a D-space? -/
def ArhangelskiiCountablyMetacompactWeaklyThetaRefinableIsDSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CountablyMetacompactSpace X → IsWeaklyThetaRefinable X → IsDSpace X

/-- Countably metacompact `σ`-metrizable regular spaces as D-spaces [pearl-2007-open-problems-ii,
Ch. 13, Question 5, p. 130; Type A (ZFC)]. Is every countably metacompact regular `T₁` space
that is a countable union of metrizable subspaces (not necessarily closed) a D-space? -/
def ArhangelskiiCountablyMetacompactSigmaMetrizableIsDSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → CountablyMetacompactSpace X →
    (∃ F : ℕ → Set X, (∀ n, MetrizableSpace (F n)) ∧ ⋃ n, F n = univ) →
    IsDSpace X

/-! ## Chapter 14: Farah — The Fourth Head of `βℕ` -/

/-- Bell's problem on extremally disconnected images of zero-sets in `ℕ*`
[pearl-2007-open-problems-ii, Ch. 14, Question 6, p. 130; Type A (ZFC)]. Does there exist in ZFC
a nonempty extremally disconnected compact Hausdorff space that is a continuous image of a
zero-set in `ℕ*`, yet not a continuous image of `ℕ*`? -/
def BellExtremallyDisconnectedImageZeroSetNotImageBetaNatRemainder : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K),
    Nonempty K ∧ CompactSpace K ∧ T2Space K ∧ ExtremallyDisconnected K ∧
    (∃ (Z : Set BetaNatRemainder) (g : Z → K), IsZeroSet Z ∧ Continuous g ∧ Surjective g) ∧
    ¬ ∃ f : BetaNatRemainder → K, Continuous f ∧ Surjective f

/-- Bell's problem on the Stone space of the rectangle algebra as an image of `ℕ*`
[pearl-2007-open-problems-ii, Ch. 14, Question 7, p. 130; Type A (ZFC)]. Is the Stone space of
the rectangle algebra on `ℕ^ℕ` a continuous image of `ℕ*` in ZFC? -/
def BellRectangleAlgebraStoneSpaceImageBetaNatRemainder : Prop :=
  ∃ f : BetaNatRemainder → RectangleStoneSpace, Continuous f ∧ Surjective f

/-! ## Chapter 15: Gruenhage — Are Stratifiable Spaces `M₁`? -/

/-- Preservation of `μ`-spaces under closed continuous maps [pearl-2007-open-problems-ii, Ch. 15,
Problem 3 remark, p. 138; Type A (ZFC)]. Is every closed continuous regular `T₁` image of a
`μ`-space again a `μ`-space? -/
def GruenhageMuSpacesPreservedByClosedMaps : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsMuSpace X → RegularSpace Y → T1Space Y → Continuous f → IsClosedMap f → Surjective f →
    IsMuSpace Y

/-- Strongly zero-dimensional perfect images of `M₀`-spaces [pearl-2007-open-problems-ii, Ch. 15,
Problem 4(1) (`PM₀` part), p. 138; Type A (ZFC)]. If `X` is strongly zero-dimensional and a
perfect continuous image of an `M₀`-space, must `X` be an `M₀`-space? -/
def GruenhageStronglyZeroDimPerfectImageM0IsM0 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → StronglyZeroDimensional X →
    (∃ (Z : Type) (_ : TopologicalSpace Z) (f : Z → X), IsM0Space Z ∧ IsPerfectMap f) →
    IsM0Space X

/-- Every `M₁`-space as a perfect image of a strongly zero-dimensional `M₁`-space
[pearl-2007-open-problems-ii, Ch. 15, Problem 4(2), p. 138; Type A (ZFC)]. Is every `M₁`-space a
perfect continuous image of a strongly zero-dimensional `M₁`-space? -/
def GruenhageM1PerfectImageStronglyZeroDimM1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsM1Space X →
    ∃ (Z : Type) (_ : TopologicalSpace Z) (f : Z → X),
      IsM1Space Z ∧ StronglyZeroDimensional Z ∧ IsPerfectMap f

/-- Boundary-dimension characterization of `Ind` for `M₁`-spaces [pearl-2007-open-problems-ii,
Ch. 15, Problem 4(3), p. 138; Type A (ZFC)]. For an `M₁`-space `X` and `n : ℕ`, does
`Ind(X) ≤ n + 1` hold iff `X` has a `σ`-closure-preserving base whose members have frontiers of
`Ind ≤ n`? -/
def GruenhageM1LargeIndDimBoundaryBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (n : ℕ),
    IsM1Space X →
    (LargeInductiveDimLe (n + 1) X ↔
      ∃ (ι : ℕ → Type) (B : ∀ k, ι k → Set X),
        (∀ k, IsClosurePreserving (B k)) ∧ IsTopologicalBasis (⋃ k, range (B k)) ∧
        ∀ k i, LargeInductiveDimLe n (frontier (B k i)))

/-- Coincidence of `dim` and `Ind` for stratifiable spaces [pearl-2007-open-problems-ii, Ch. 15,
Problem 4(4), p. 138; Type A (ZFC)]. For every stratifiable space `X` and `n : ℕ`, does
`dim(X) ≤ n` iff `Ind(X) ≤ n`? -/
def GruenhageStratifiableDimEqualsLargeInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (n : ℕ),
    IsStratifiableSpace X → (CoveringDimLe n X ↔ LargeInductiveDimLe n X)

/-- Whether `C_k(ℕ^ℕ)` is a `μ`-space [pearl-2007-open-problems-ii, Ch. 15, Problem 5 remark,
p. 148; Type A (ZFC)]. Is `C_k(ℕ^ℕ)` (continuous real-valued functions on the irrationals with
the compact-open topology) a `μ`-space? -/
def GruenhageCkIrrationalsIsMuSpace : Prop :=
  IsMuSpace C(ℕ → ℕ, ℝ)

/-- Every stratifiable space belongs to Oka's class `EM₃` [pearl-2007-open-problems-ii, Ch. 15,
§2, p. 138; Type A (ZFC)]. Is every stratifiable space a perfect continuous image of a strongly
zero-dimensional stratifiable space? -/
def GruenhageStratifiableIsEM3 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsStratifiableSpace X →
    ∃ (Z : Type) (_ : TopologicalSpace Z) (f : Z → X),
      IsStratifiableSpace Z ∧ StronglyZeroDimensional Z ∧ IsPerfectMap f

/-! ## Chapter 16: Gruenhage & Moore — Perfect Compacta and Basis Problems -/

/-- MacGibbon's problem on perfectly normal compact convex sets [pearl-2007-open-problems-ii,
Ch. 16, Question 5, p. 144; Type A (ZFC)]. Must every perfectly normal compact convex subset of
a locally convex Hausdorff real topological vector space be metrizable? -/
def MacGibbonPerfectlyNormalCompactConvexMetrizable : Prop :=
  ∀ (E : Type) [TopologicalSpace E] (add : E → E → E) (zero : E) (neg : E → E)
    (smul : ℝ → E → E),
    T2Space E →
    (∀ x y z, add (add x y) z = add x (add y z)) →
    (∀ x y, add x y = add y x) →
    (∀ x, add x zero = x) →
    (∀ x, add x (neg x) = zero) →
    (∀ a b x, smul (a + b) x = add (smul a x) (smul b x)) →
    (∀ a x y, smul a (add x y) = add (smul a x) (smul a y)) →
    (∀ a b x, smul (a * b) x = smul a (smul b x)) →
    (∀ x, smul 1 x = x) →
    Continuous (fun p : E × E => add p.1 p.2) →
    Continuous (fun p : ℝ × E => smul p.1 p.2) →
    (∀ U : Set E, IsOpen U → zero ∈ U → ∃ V : Set E, IsOpen V ∧ zero ∈ V ∧ V ⊆ U ∧
      ∀ x ∈ V, ∀ y ∈ V, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → add (smul t x) (smul (1 - t) y) ∈ V) →
    ∀ K : Set E, IsCompact K →
      (∀ x ∈ K, ∀ y ∈ K, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → add (smul t x) (smul (1 - t) y) ∈ K) →
      PerfectlyNormalSpace K → MetrizableSpace K

/-- Metric-fiber perfect compacta are premetric of degree `2` [pearl-2007-open-problems-ii,
Ch. 16, Question 8, p. 144; Type C (Consistency)]. Is it consistent with ZFC that every
perfectly normal compactum admitting a continuous map into a metric space with metrizable
fibers admits an at-most-two-to-one continuous map into a metric space? -/
def GruenhageMoorePerfectCompactumMetricFibresImpliesTwoToOne : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → PerfectlyNormalSpace K →
    (∃ (M : Type) (_ : TopologicalSpace M) (f : K → M),
      MetrizableSpace M ∧ Continuous f ∧ ∀ y : M, MetrizableSpace (f ⁻¹' {y} : Set K)) →
    ∃ (M : Type) (_ : TopologicalSpace M) (g : K → M),
      MetrizableSpace M ∧ Continuous g ∧ ∀ y : M, (g ⁻¹' {y}).Finite ∧ (g ⁻¹' {y}).ncard ≤ 2

/-- Splitting tree of a nonmetrizable perfect compactum in `[0, 1]^{ω₁}`
[pearl-2007-open-problems-ii, Ch. 16, Question 9, p. 144; Type C (Consistency)]. Is it
consistent with ZFC that for every nonmetrizable perfectly normal compactum
`K ⊆ [0, 1]^{ω₁}`, the splitting tree `T(K)` contains no Aronszajn subtree? -/
def GruenhageMooreNonmetrizablePerfectCompactumTreeAronszajn : Prop :=
  ∀ K : Set (OmegaOne → Set.Icc (0 : ℝ) 1),
    IsCompact K → PerfectlyNormalSpace K → ¬ MetrizableSpace K →
    let Node := Σ α : OmegaOne, {β : OmegaOne // β < α} → Set.Icc (0 : ℝ) 1
    let inTK (p : Node) : Prop :=
      ∃ f ∈ K, ∃ g ∈ K,
        (∀ β : {β : OmegaOne // β < p.1}, f β.val = p.2 β ∧ g β.val = p.2 β) ∧
        ∃ γ : OmegaOne, p.1 ≤ γ ∧ f γ ≠ g γ
    ¬ ∃ S : Set Node, (∀ p ∈ S, inTK p) ∧ ¬ S.Countable ∧
      (∀ α : OmegaOne, {p ∈ S | p.1 = α}.Countable) ∧
      (∀ C ⊆ S, (∀ p ∈ C, ∀ q ∈ C, ∀ h : p.1 ≤ q.1,
        ∀ β : {β : OmegaOne // β < p.1},
          p.2 β = q.2 ⟨β.val, lt_of_lt_of_le β.property h⟩) →
        C.Countable)

/-- Countable Cantor–Bendixson rank of scattered subspaces of squares of perfect compacta
[pearl-2007-open-problems-ii, Ch. 16, Question 10, p. 145; Type C (Consistency)]. Is it
consistent with ZFC that every scattered subspace `Y` of `X²`, for a perfectly normal compactum
`X`, has Cantor–Bendixson rank `< ω₁`? -/
def GruenhageMooreScatteredInSquarePerfectCompactumCountableRank : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → PerfectlyNormalSpace X →
    ∀ Y : Set (X × X), ScatteredSpace Y →
      ∃ α : Ordinal.{0}, α < Ordinal.omega 1 ∧ iteratedDerivedSet (univ : Set Y) α = ∅

/-- Uncountable functionally countable subspaces of countably tight compacta
[pearl-2007-open-problems-ii, Ch. 16, Question 14, p. 145; Type C (Consistency)]. Is it
consistent with ZFC that every uncountable functionally countable subspace of a countably tight
compact Hausdorff space contains an uncountable discrete subspace? -/
def GruenhageMooreUncountableHfcInCountablyTightCompactDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → topTightness X ≤ ℵ₀ →
    ∀ Y : Set X, ¬ Y.Countable → IsFunctionallyCountable Y →
      ∃ D ⊆ Y, ¬ D.Countable ∧ IsDiscrete D

/-! ## Chapter 17: Gutev & Nogura — Selection Problems for Hyperspaces -/

/-- Weak selection without a selection on `F_n(X)` for some `n > 2` [pearl-2007-open-problems-ii,
Ch. 17, Question 4, p. 154; Type A (ZFC)]. Does there exist an infinite Hausdorff space `X`
admitting a continuous weak selection (`Sel[F₂(X)] ≠ ∅`) yet admitting no continuous Vietoris
selection on `F_n(X)` for some `n > 2`? -/
def GutevNoguraWeakSelectionWithoutF3Selection : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ),
    Infinite X ∧ T2Space X ∧ 2 < n ∧ HasWeakSelection X ∧ ¬ HasSymProdSelection X n

/-- Extending `F_n(X)` and `[X]^{n+1}` selections to `F_{n+1}(X)` [pearl-2007-open-problems-ii,
Ch. 17, Question 5, p. 154; Type A (ZFC)]. If `X` is an infinite Hausdorff space with continuous
selections on `F_n(X)` and `[X]^{n+1}` for some `n ≥ 3`, must `X` have a continuous selection
on `F_{n+1}(X)`? -/
def GutevNoguraFnAndExactNPlusOneSelectionImpliesFnPlusOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (n : ℕ),
    Infinite X → T2Space X → 3 ≤ n →
    HasSymProdSelection X n → HasExactNSelection X (n + 1) → HasSymProdSelection X (n + 1)

/-- Extending `F_{2n+1}(X)` selections to `F_{2n+2}(X)` [pearl-2007-open-problems-ii, Ch. 17,
Question 6, p. 164; Type A (ZFC)]. If `X` is an infinite Hausdorff space admitting a continuous
selection on `F_{2n+1}(X)` for some `n ≥ 2`, must it admit one on `F_{2n+2}(X)`? -/
def GutevNoguraOddSymmetricProductSelectionImpliesNextEven : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (n : ℕ),
    Infinite X → T2Space X → 2 ≤ n →
    HasSymProdSelection X (2 * n + 1) → HasSymProdSelection X (2 * n + 2)

/-- Coarsest Hausdorff topology making a given weak selection continuous
[pearl-2007-open-problems-ii, Ch. 17, Question 7, p. 154; Type A (ZFC)]. Given an infinite
Hausdorff space `(X, t)` and a continuous weak selection `f : X × X → X`, does there exist a
coarsest Hausdorff topology `t*` coarser than `t` making `f` continuous? -/
def GutevNoguraCoarsestTopologyForWeakSelection : Prop :=
  ∀ (X : Type) (t : TopologicalSpace X) (f : X × X → X),
    Infinite X → @T2Space X t →
    @Continuous (X × X) X (@instTopologicalSpaceProd X X t t) t f →
    (∀ x y, f (x, y) = f (y, x)) → (∀ x y, f (x, y) = x ∨ f (x, y) = y) →
    ∃ tStar : TopologicalSpace X,
      @T2Space X tStar ∧ t ≤ tStar ∧
      @Continuous (X × X) X (@instTopologicalSpaceProd X X tStar tStar) tStar f ∧
      ∀ t' : TopologicalSpace X, @T2Space X t' →
        @Continuous (X × X) X (@instTopologicalSpaceProd X X t' t') t' f → t' ≤ tStar

/-- Non-compact, non-(connected locally connected) space where every selection topology coincides
with the original topology [pearl-2007-open-problems-ii, Ch. 17, Question 8, p. 155; Type A
(ZFC)]. Does there exist an infinite Hausdorff space `(X, t)` with a continuous weak selection
that is neither compact nor (connected and locally connected), yet `τ_f = t` for every
continuous weak selection `f` on `X`? -/
def GutevNoguraNonCompactNonLocConnAllSelectionTopologiesCoincide : Prop :=
  ∃ (X : Type) (t : TopologicalSpace X),
    Infinite X ∧ @T2Space X t ∧ @HasWeakSelection X t ∧
    ¬ @CompactSpace X t ∧ ¬ (@ConnectedSpace X t ∧ @LocallyConnectedSpace X t) ∧
    ∀ f : X × X → X,
      @Continuous (X × X) X (@instTopologicalSpaceProd X X t t) t f →
      (∀ x y, f (x, y) = f (y, x)) → (∀ x y, f (x, y) = x ∨ f (x, y) = y) →
      selectionTopology f = t

/-- Continuous Vietoris selection implies Sorgenfrey well-orderability
[pearl-2007-open-problems-ii, Ch. 17, Question 9, p. 156; Type A (ZFC)]. Must every infinite
Hausdorff space admitting a continuous Vietoris selection on `2^X` be Sorgenfrey
well-orderable? -/
def GutevNoguraVietorisSelectionImpliesSorgenfreyWellOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → T2Space X → HasVietorisSelection X → IsSorgenfreyWellOrderable X

/-- Sequentially compact space with Vietoris selection is Sorgenfrey well-orderable
[pearl-2007-open-problems-ii, Ch. 17, Question 10, p. 156; Type A (ZFC)]. Must every infinite
sequentially compact Hausdorff space admitting a continuous Vietoris selection on `2^X` be
Sorgenfrey well-orderable? -/
def GutevNoguraSequentiallyCompactVietorisSelectionSorgenfreyWellOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → T2Space X → SeqCompactSpace X → HasVietorisSelection X →
    IsSorgenfreyWellOrderable X

/-- Non-zero-dimensional space with dense selection values `{s(X) | s ∈ Sel[2^X]}`
[pearl-2007-open-problems-ii, Ch. 17, Question 11, p. 157; Type A (ZFC)]. Does there exist an
infinite Hausdorff space `X` that is not zero-dimensional, yet the set of values `s(X)` as `s`
ranges over all continuous Vietoris selections on `2^X` is dense in `X`? -/
def GutevNoguraNonZeroDimDenseSelectionValues : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ T2Space X ∧ ¬ SmallInductiveDimLe 0 X ∧
    Dense {x : X | ∃ s : VietorisHyperspace X → X,
      Continuous s ∧ (∀ F, s F ∈ F.val) ∧
      ∃ h : (univ : Set X).Nonempty, s ⟨univ, isClosed_univ, h⟩ = x}

/-- Totally disconnected space with Vietoris selection has a clopen `π`-base
[pearl-2007-open-problems-ii, Ch. 17, Questions 12 & 13, p. 157; Type A (ZFC)]. Must every
infinite totally disconnected Hausdorff space admitting a continuous Vietoris selection on
`2^X` possess a clopen `π`-base (equivalently, dense `{s(X)}`)? -/
def GutevNoguraTotallyDisconnectedVietorisSelectionClopenPiBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → T2Space X → TotallyDisconnectedSpace X → HasVietorisSelection X →
    ∀ U : Set X, IsOpen U → U.Nonempty → ∃ V : Set X, IsClopen V ∧ V.Nonempty ∧ V ⊆ U

/-- Homogeneous metrizable space with Vietoris selection that is not orderable
[pearl-2007-open-problems-ii, Ch. 17, Question 14, p. 158; Type A (ZFC)]. Does there exist an
infinite homogeneous metrizable space `X` admitting a continuous Vietoris selection on `2^X`
that is not a LOTS? -/
def GutevNoguraHomogeneousMetrizableVietorisSelectionOrderable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ IsHomogeneousSpace X ∧ MetrizableSpace X ∧
    HasVietorisSelection X ∧ ¬ IsLots X

/-- Continuous compact-hyperspace selection on second-countable totally disconnected spaces
[pearl-2007-open-problems-ii, Ch. 17, Question 17, p. 168; Type A (ZFC)]. Does every infinite
second-countable Hausdorff space whose points are separated by clopen sets admit a continuous
Vietoris selection on its hyperspace `𝒞(X)` of nonempty compact subsets? -/
def GutevNoguraSecondCountableTotallyDisconnectedCompactSelection : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → T2Space X → SecondCountableTopology X → TotallySeparatedSpace X →
    ∃ s : CompactSubsetHyperspace X → X, Continuous s ∧ ∀ K, s K ∈ K.val.val

/-- Regular non-zero-dimensional space with dense selection values `{s(X) | s ∈ Sel[2^X]}`
(regular follow-up to `TBE-OP-2481`) [pearl-2007-open-problems-ii, Ch. 17, Question 11, p. 157;
Type A (ZFC)]. Does there exist an infinite regular Hausdorff space `X` that is not
zero-dimensional, yet the set of values `s(X)` as `s` ranges over all continuous Vietoris
selections on `2^X` is dense in `X`? -/
def GutevNoguraRegularNonZeroDimDenseSelectionValues : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ T2Space X ∧ RegularSpace X ∧ ¬ SmallInductiveDimLe 0 X ∧
    Dense {x : X | ∃ s : VietorisHyperspace X → X,
      Continuous s ∧ (∀ F, s F ∈ F.val) ∧
      ∃ h : (univ : Set X).Nonempty, s ⟨univ, isClosed_univ, h⟩ = x}

/-- Tychonoff non-zero-dimensional space with dense selection values `{s(X) | s ∈ Sel[2^X]}`
(Tychonoff follow-up to `TBE-OP-2481`) [pearl-2007-open-problems-ii, Ch. 17, Question 11, p. 157;
Type A (ZFC)]. Does there exist an infinite Tychonoff space `X` that is not zero-dimensional, yet
the set of values `s(X)` as `s` ranges over all continuous Vietoris selections on `2^X` is dense
in `X`? -/
def GutevNoguraTychonoffNonZeroDimDenseSelectionValues : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ T35Space X ∧ ¬ SmallInductiveDimLe 0 X ∧
    Dense {x : X | ∃ s : VietorisHyperspace X → X,
      Continuous s ∧ (∀ F, s F ∈ F.val) ∧
      ∃ h : (univ : Set X).Nonempty, s ⟨univ, isClosed_univ, h⟩ = x}

end TopologyByExample.OpenProblems.Opit2Ch01To17
