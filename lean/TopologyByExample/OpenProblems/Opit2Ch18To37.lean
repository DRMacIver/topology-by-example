/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import TopologyByExample.Spaces.Polish.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle08

/-!
# Remaining Open Pure-Topology Problems from *Open Problems in Topology II*, Chapters 18–37

This module exhaustively formalizes the genuinely open pure-topology problems from Chapters 18–37
of *Open Problems in Topology II* (E. Pearl, ed., Elsevier, 2007; `pearl-2007-open-problems-ii`)
that are not already present in the existing 744-problem catalogue and have not been resolved
between 2007 and 2026:

* Chapter 18 (K. P. Hart): Efimov's problem (simple inverse limits, higher-cardinal accumulation).
* Chapter 19 (M. Hrušák & P. Simon): Completely separable, totally MAD, and Sacks-indestructible
  MAD families, plus Veksler's order on nowhere dense sets in `ℕ*`.
* Chapter 20 (I. Juhász & W. Weiss): Good, splendid, and Jakovlev spaces.
* Chapter 21 (J. van Mill): Separable and countable-`π`-weight variants of Rudin's problem.
* Chapter 23 (J. T. Moore & S. Todorčević): Remaining Fréchet-group problems (excluding Malykhin's
  problem and its corollaries solved by Hrušák–Ramos-García in 2017).
* Chapter 24 (P. J. Nyikos): Consequences of Axiom `Ω` on `ℕ*`, `ω₁*`, and small cardinals.
* Chapter 25 (P. J. Nyikos): First-countable, countably compact, `ω`-bounded, and scattered spaces.
* Chapter 26 (E. Pearl): Linearly Lindelöf, discretely Lindelöf, and Hušek-number problems.
* Chapter 27 (P. J. Szeptycki): Small, locally countable, symmetrizable, and Mařík Dowker spaces.
* Chapter 28 (F. D. Tall): Stationary `ℵ₁`-CWH and covering-tree reflection.
* Chapter 29 (J. E. Vaughan): Urysohn version of the Scarborough–Stone problem in ZFC.
* Chapter 30 (D. P. Bellamy): Conjectures and problems in continuum theory and thin spaces.
* Chapter 31 (C. L. Hagopian): Fixed-point property for triod-like, fan-like, disk-like,
  type-lambda, cut-disk, deformation, product, and cone continua.
* Chapter 32 (A. Illanes): Hyperspaces `2^X`, `C(X)`, `C_n(X)`, `F_n(X)`, diameter/Whitney maps,
  means, unique hyperspaces, and fixed-point problems.
* Chapter 33 (W. T. Ingram): Pure continuum-theory inverse-limit problems (excluding Lelek's
  span-zero problem solved by Hoehn 2011, Ingram's conjecture solved by Barge–Bruin–Štimac 2012,
  and smooth-dynamics/economics questions).
* Chapter 34 (W. Lewis): Indecomposable, hereditarily indecomposable, and non-metric continua,
  and pseudo-arc homeomorphisms (excluding Hoehn–Oversteegen 2016 plane classification).
* Chapter 35 (V. Martínez-de-la-Vega & J. M. Martínez-Montejano): Dendroids, dendrites, retractions,
  means, selections, universality, and shore sets.
* Chapter 36 (S. B. Nadler, Jr.): `1/2`-homogeneous continua, cones, and hyperspaces.
* Chapter 37 (J. R. Prajs): Homogeneous continua, path-connectivity, and filament/ample structure.

Every problem is stated purely definitionally as a Lean 4 `Prop` definition with explicit standing
hypotheses, no unfinished proofs, and zero custom axioms.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Opit2Ch18To37

universe u v

/-! ### Local Auxiliary Predicates (`abbrev`) -/

/-- A topological space `X` is *good* (Juhász–Nagy–Weiss) if it is regular, `T₁`, countably
compact, and locally countable. -/
abbrev IsGoodSpace (X : Type u) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧ CountablyCompactSpace X ∧
    ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable

/-- A topological space `X` is *splendid* if it is a good space in which every countable subset has
countable closure. -/
abbrev IsSplendidSpace (X : Type u) [TopologicalSpace X] : Prop :=
  IsGoodSpace X ∧ ∀ C : Set X, C.Countable → (closure C).Countable

/-- A topological space `X` is a *Jakovlev space* if it is uncountable, regular, `T₁`, and
partitioned into layers `L : ℕ → Set X` such that each `x ∈ L n` has a compact countable open
neighborhood `U` with `U \ {x} ⊆ ⋃ k < n, L k` and every infinite subset of `L n` has an
accumulation point. -/
abbrev IsJakovlevSpace (X : Type u) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧ ¬ Countable X ∧
    ∃ L : ℕ → Set X, Pairwise (fun m n => Disjoint (L m) (L n)) ∧
      (⋃ n, L n = univ) ∧
      (∀ n, ∀ x ∈ L n, ∃ U : Set X, IsOpen U ∧ IsCompact U ∧ x ∈ U ∧ U.Countable ∧
        U \ {x} ⊆ ⋃ k < n, L k) ∧
      (∀ n, ∀ S : Set X, S ⊆ L n → S.Infinite → ∃ x : X, AccPt x (𝓟 S))

/-- A family `K` of countable subsets of `α` is a *cofinal Kurepa family* on `α` if every countable
subset of `α` is contained in some member of `K` and has only countably many traces on `K`. -/
abbrev IsCofinalKurepaFamily (α : Type u) (K : Set (Set α)) : Prop :=
  (∀ B ∈ K, B.Countable) ∧
  (∀ A : Set α, A.Countable → ∃ B ∈ K, A ⊆ B) ∧
  (∀ A : Set α, A.Countable → {T : Set α | ∃ B ∈ K, T = A ∩ B}.Countable)

/-- Todorčević's Open Coloring Axiom `OCA`: for every separable metrizable space `X` and open
symmetric irreflexive relation `G` on `X`, either `X` is a countable union of `G`-independent sets
or `X` contains an uncountable `G`-clique. -/
abbrev OpenColoringAxiom : Prop :=
  ∀ (X : Type) [TopologicalSpace X], SeparableSpace X → MetrizableSpace X →
    ∀ G : Set (X × X), IsOpen G → (∀ x y, (x, y) ∈ G → (y, x) ∈ G) → (∀ x, (x, x) ∉ G) →
      (∃ C : ℕ → Set X, (⋃ n, C n = univ) ∧
        ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, (x, y) ∉ G) ∨
      (∃ H : Set X, ¬ H.Countable ∧ ∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∈ G)

/-- A family `ℱ` of subsets of `ℕ` is *`ω`-splitting* if for every countable family of infinite
subsets of `ℕ`, some single member of `ℱ` splits every member of the countable family. -/
abbrev IsOmegaSplittingFamily (ℱ : Set (Set ℕ)) : Prop :=
  ∀ A : ℕ → Set ℕ, (∀ n, (A n).Infinite) →
    ∃ S ∈ ℱ, ∀ n, (A n ∩ S).Infinite ∧ (A n \ S).Infinite

/-- Axiom `Ω` (Nyikos): the Stone–Čech remainders `ℕ*` and `ω₁*` are homeomorphic. -/
abbrev AxiomOmegaProp : Prop :=
  Nonempty (BetaNatRemainder ≃ₜ BetaDiscreteRemainder OrdinalCombinatorics.OmegaOne)

/-- A space `X` is *`ω`-bounded* if every countable subset has compact closure. -/
abbrev IsOmegaBounded (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ C : Set X, C.Countable → IsCompact (closure C)

/-- A space `X` is *strongly `ω`-bounded* if every `σ`-compact subset has compact closure. -/
abbrev IsStronglyOmegaBounded (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ K : ℕ → Set X, (∀ n, IsCompact (K n)) → IsCompact (closure (⋃ n, K n))

/-- A topological space `X` is an *`n`-manifold* (without boundary) if it is Hausdorff, connected,
and locally homeomorphic to `ℝ^n`. -/
abbrev IsTopologicalNManifold (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ConnectedSpace X ∧
    ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (↥U ≃ₜ (Fin n → ℝ))

/-- A space `X` is *discretely Lindelöf* (Arhangel'skii) if the closure of every discrete subspace
is Lindelöf. -/
abbrev IsDiscretelyLindelof (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ D : Set X, IsDiscrete D → LindelofSpace ↥(closure D)

/-- A space `X` is *`ω₁`-Lindelöf* if every open cover of cardinality at most `ℵ₁` has a countable
subcover. -/
abbrev IsOmegaOneLindelof (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ → #𝒰 ≤ Cardinal.aleph 1 →
    ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ ⋃₀ 𝒱 = univ

/-- A space `X` has *Hušek number at most `ℵ₁`* if for every `x : X` and every subset `A ⊆ X \ {x}`
of uncountable regular cardinality, some open neighborhood `U` of `x` satisfies `|A \ U| = |A|`. -/
abbrev HasHusekNumberLeAlephOne (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (A : Set X), x ∉ A → Cardinal.IsRegular #A → Cardinal.aleph 1 ≤ #A →
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ #((A \ U : Set X)) = #A

/-- A space `X` is *symmetrizable* if its topology is generated by a symmetric distance function
vanishing exactly on the diagonal. -/
abbrev IsSymmetrizableSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ d : X → X → ℝ,
    (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = 0 ↔ x = y) ∧ (∀ x y, d x y = d y x) ∧
    ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ ε : ℝ, 0 < ε ∧ {y : X | d x y < ε} ⊆ U

/-- The Baire `σ`-algebra on `X`: the smallest `σ`-algebra containing all zero sets. -/
abbrev BaireSigmaAlgebra (X : Type u) [TopologicalSpace X] : Set (Set X) :=
  {S : Set X | ∀ 𝒮 : Set (Set X),
    (∀ Z, IsZeroSet Z → Z ∈ 𝒮) → (∀ A ∈ 𝒮, Aᶜ ∈ 𝒮) →
    (∀ A : ℕ → Set X, (∀ n, A n ∈ 𝒮) → (⋃ n, A n) ∈ 𝒮) → S ∈ 𝒮}

/-- The Borel `σ`-algebra on `X`: the smallest `σ`-algebra containing all closed sets. -/
abbrev BorelSigmaAlgebra (X : Type u) [TopologicalSpace X] : Set (Set X) :=
  {S : Set X | ∀ 𝒮 : Set (Set X),
    (∀ F, IsClosed F → F ∈ 𝒮) → (∀ A ∈ 𝒮, Aᶜ ∈ 𝒮) →
    (∀ A : ℕ → Set X, (∀ n, A n ∈ 𝒮) → (⋃ n, A n) ∈ 𝒮) → S ∈ 𝒮}

/-- A nonnegative finitely additive function `μ : Set X → ℝ` that is continuous from above at `∅` on
a `σ`-algebra `𝒮` (equivalently, a finite countably additive measure on `𝒮`). -/
abbrev IsFiniteMeasureOn {X : Type u} (𝒮 : Set (Set X)) (μ : Set X → ℝ) : Prop :=
  μ ∅ = 0 ∧ (∀ A ∈ 𝒮, 0 ≤ μ A) ∧
  (∀ A ∈ 𝒮, ∀ B ∈ 𝒮, Disjoint A B → μ (A ∪ B) = μ A + μ B) ∧
  ∀ A : ℕ → Set X, (∀ n, A n ∈ 𝒮) → Antitone A → (⋂ n, A n = ∅) →
    Tendsto (fun n => μ (A n)) atTop (𝓝 0)

/-- A metric continuum `X` is *tree-like* if every finite open cover is refined by a finite open
cover whose nerve is a tree. -/
abbrev IsTreeLikeContinuum (X : Type u) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧
    ∀ (k : ℕ) (W : Fin k → Set X), (∀ i, IsOpen (W i)) → (⋃ i, W i = univ) →
      ∃ (m : ℕ) (U : Fin m → Set X), 0 < m ∧
        (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ ∃ i, U j ⊆ W i) ∧ (⋃ j, U j = univ) ∧
        (∀ a b c : Fin m, a ≠ b → b ≠ c → a ≠ c → U a ∩ U b ∩ U c = ∅) ∧
        (∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
          p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
          ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty) ∧
        {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard = m - 1

/-- The standard *simple `m`-od* realized as the union of `m` coordinate unit intervals inside
`Fin m → unitInterval` meeting at the origin. -/
abbrev SimpleModSpace (m : ℕ) : Type :=
  {x : Fin m → unitInterval // ∀ i j : Fin m, x i ≠ 0 → x j ≠ 0 → i = j}

/-- A metric continuum `(X, d)` is *simple `m`-od-like* if for every `ε > 0` it admits a continuous
surjection onto `SimpleModSpace m` whose point-preimages have diameter `< ε`. -/
abbrev IsSimpleModLike (m : ℕ) (X : Type) [MetricSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ ε : ℝ, 0 < ε →
    ∃ f : X → SimpleModSpace m, Continuous f ∧ Surjective f ∧
      ∀ y : SimpleModSpace m, ∀ x₁ x₂ : X, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε

/-- A metric continuum `(X, d)` is *circle-like* if for every `ε > 0` it admits a continuous
surjection onto `Circle` whose point-preimages have diameter `< ε`. -/
abbrev IsCircleLikeContinuum (X : Type) [MetricSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ ε : ℝ, 0 < ε →
    ∃ f : X → Circle, Continuous f ∧ Surjective f ∧
      ∀ y : Circle, ∀ x₁ x₂ : X, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε

/-- A metric continuum `(X, d)` is *disk-like* if for every `ε > 0` it admits a continuous
surjection onto `[0, 1]²` whose point-preimages have diameter `< ε`. -/
abbrev IsDiskLikeContinuum (X : Type) [MetricSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ ε : ℝ, 0 < ε →
    ∃ f : X → unitInterval × unitInterval, Continuous f ∧ Surjective f ∧
      ∀ y : unitInterval × unitInterval, ∀ x₁ x₂ : X, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε

/-- A metric continuum `X` is an *arc continuum* if every nondegenerate proper subcontinuum is
homeomorphic to `[0, 1]`. -/
abbrev IsArcContinuum (X : Type u) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ K : Set X, IsCompact K → IsConnected K → K.Nontrivial → K ≠ univ →
    Nonempty (↥K ≃ₜ unitInterval)

/-- A metric continuum `X` is *uniquely arcwise connected* if it is arcwise connected and any two
arcs sharing endpoints coincide. -/
abbrev IsUniquelyArcwiseConnected (X : Type u) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ArcConnectedSpace X ∧
    ∀ x y : X, x ≠ y → ∀ A B : Set X,
      (∃ e : unitInterval ≃ₜ ↥A, (e 0).val = x ∧ (e 1).val = y) →
      (∃ e : unitInterval ≃ₜ ↥B, (e 0).val = x ∧ (e 1).val = y) → A = B

/-- A metric continuum `X` is *simply connected* if it is path-connected and every loop `S¹ → X` is
null-homotopic. -/
abbrev IsSimplyConnectedContinuum (X : Type u) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ PathPreconnectedSpace X ∧
    ∀ γ : Circle → X, Continuous γ →
      ∃ H : Circle × unitInterval → X, Continuous H ∧
        (∀ z, H (z, 0) = γ z) ∧ ∀ z₁ z₂, H (z₁, 1) = H (z₂, 1)

/-- A topological space `X` is *contractible* if the identity map is homotopic to a constant map. -/
abbrev IsContractibleSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (x₀ : X) (H : X × unitInterval → X), Continuous H ∧
    (∀ x, H (x, 0) = x) ∧ ∀ x, H (x, 1) = x₀

/-- A topological space `X` has the *fixed-point property for deformations* if every self-map
homotopic to the identity has a fixed point. -/
abbrev HasDeformationFPP (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ H : X × unitInterval → X, Continuous H → (∀ x, H (x, 0) = x) → ∃ x : X, H (x, 1) = x

/-- A point `p` of a dendroid `X` is an *endpoint* if it is not an interior point of any embedded
arc in `X`. -/
abbrev IsEndpointInDendroid {X : Type u} [TopologicalSpace X] (p : X) : Prop :=
  ∀ e : unitInterval → X, IsEmbedding e → ∀ t : unitInterval, e t = p → t = 0 ∨ t = 1

/-- A point `p` of a continuum `X` is a *ramification point* if it is the common vertex of three
embedded arcs meeting pairwise only at `p`. -/
abbrev IsRamificationPoint {X : Type u} [TopologicalSpace X] (p : X) : Prop :=
  ∃ e : Fin 3 → unitInterval → X,
    (∀ i, IsEmbedding (e i) ∧ e i 0 = p) ∧
    ∀ i j, i ≠ j → range (e i) ∩ range (e j) = {p}

/-- A *finite tree* is a dendrite with only finitely many endpoints. -/
abbrev IsFiniteTreeSpace (X : Type u) [TopologicalSpace X] : Prop :=
  DendriteSpace X ∧ {p : X | IsEndpointInDendroid p}.Finite

/-- A *finite graph* is a metric continuum expressible as a finite union of embedded arcs meeting
pairwise at most at their endpoints. -/
abbrev IsFiniteGraphSpace (X : Type u) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ∃ (k : ℕ) (e : Fin k → unitInterval → X),
    (∀ i, IsEmbedding (e i)) ∧ (⋃ i, range (e i) = univ) ∧
    ∀ i j, i ≠ j → ∀ s t : unitInterval, e i s = e j t →
      (s = 0 ∨ s = 1) ∧ (t = 0 ∨ t = 1)

/-- A *fan* is a dendroid having at most one ramification point. -/
abbrev IsFanSpace (X : Type u) [TopologicalSpace X] : Prop :=
  IsDendroid X ∧ {p : X | IsRamificationPoint p}.Subsingleton

/-- The topological *cone* over `X`, realized as the one-point compactification of `X × [0, 1)`. -/
abbrev ConeSpace (X : Type u) : Type u :=
  OnePoint (X × ↥(Set.Ico (0 : ℝ) 1))

/-- The *`n`-fold hyperspace* `C_n(X)` of nonempty closed subsets of `X` having at most `n`
connected components (equivalently, unions of at most `n` compact connected subsets). -/
abbrev NFoldHyperspace (X : Type u) [TopologicalSpace X] (n : ℕ) : Type u :=
  {K : VietorisHyperspace X //
    ∃ (k : ℕ) (C : Fin k → Set X), k ≤ n ∧
      (∀ i, IsCompact (C i) ∧ IsConnected (C i)) ∧ K.val = ⋃ i, C i}

/-- A continuous map `μ : C(X) → ℝ` is a *Whitney map* if it vanishes on singletons and is strictly
increasing with respect to strict inclusion. -/
abbrev IsWhitneyMapOnSubcontinua {X : Type u} [TopologicalSpace X]
    (μ : SubcontinuumHyperspace X → ℝ) : Prop :=
  Continuous μ ∧
  (∀ x : X, ∀ K : SubcontinuumHyperspace X, K.val.val = {x} → μ K = 0) ∧
  ∀ A B : SubcontinuumHyperspace X, A.val.val ⊂ B.val.val → μ A < μ B

/-- A space `X` *admits a mean* if there is a continuous idempotent commutative binary operation on
`X`. -/
abbrev HasMean (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ m : X × X → X, Continuous m ∧ (∀ x, m (x, x) = x) ∧ ∀ x y, m (x, y) = m (y, x)

/-- A metric continuum `X` is *selectible* if its subcontinuum hyperspace `C(X)` admits a continuous
selection. -/
abbrev IsSelectibleContinuum (X : Type u) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ∃ s : SubcontinuumHyperspace X → X, Continuous s ∧ ∀ K, s K ∈ K.val.val

/-- A compact metrizable space `X` is an *absolute retract (AR)* for compact metrizable spaces if it
is a continuous retract of every compact metrizable space into which it embeds. -/
abbrev IsAbsoluteRetractCompactMetric (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ MetrizableSpace X ∧ Nonempty X ∧
    ∀ (Y : Type) [TopologicalSpace Y] (e : X → Y),
      CompactSpace Y → MetrizableSpace Y → IsEmbedding e →
      ∃ r : Y → X, Continuous r ∧ ∀ x, r (e x) = x

/-- A metric continuum `X` is a *metric compactification of the ray `[0, ∞)`* if it contains a dense
open embedded copy of `[0, ∞)`. -/
abbrev IsRayCompactification (X : Type u) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧
    ∃ e : ↥(Set.Ici (0 : ℝ)) → X, IsEmbedding e ∧ Dense (range e) ∧ IsOpen (range e)

/-- The *Hawaiian earring* realized in `ℝ²` as the union of circles of radius `1/(n+1)` tangent at
the origin. -/
abbrev HawaiianEarringSpace : Type :=
  {p : ℝ × ℝ // ∃ n : ℕ,
    (p.1 - 1 / ((n : ℝ) + 1)) ^ 2 + p.2 ^ 2 = (1 / ((n : ℝ) + 1)) ^ 2}

/-- Jones's set function `T(A)` on a continuum `X`: the points `x` every subcontinuum neighborhood
of which meets `A`. -/
abbrev JonesSetFunction {X : Type u} [TopologicalSpace X] (A : Set X) : Set X :=
  {x : X | ∀ K : Set X, IsCompact K → IsConnected K → x ∈ interior K → (K ∩ A).Nonempty}

/-- A subcontinuum `F ⊆ X` is *filament* (Prajs–Whittington) if it has an open neighborhood whose
component containing `F` has empty interior. -/
abbrev IsFilamentSubcontinuum {X : Type u} [TopologicalSpace X] (F : Set X) : Prop :=
  IsCompact F ∧ IsConnected F ∧ F.Nonempty ∧
    ∃ U : Set X, IsOpen U ∧ F ⊆ U ∧ ∀ x ∈ F, interior (connectedComponentIn U x) = ∅

/-- A subcontinuum `G ∈ C(X)` is *almost filament* if it lies in the closure in `C(X)` of the
filament subcontinua of `X`. -/
abbrev IsAlmostFilamentSubcontinuum {X : Type u} [TopologicalSpace X]
    (G : SubcontinuumHyperspace X) : Prop :=
  G ∈ closure {F : SubcontinuumHyperspace X | IsFilamentSubcontinuum F.val.val}

/-- A subcontinuum `A ⊆ X` is *ample* if every open neighborhood `U ⊇ A` contains a subcontinuum
`B` with `A ⊆ interior B` and `B ⊆ U`. -/
abbrev IsAmpleSubcontinuum {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  IsCompact A ∧ IsConnected A ∧ A.Nonempty ∧
    ∀ U : Set X, IsOpen U → A ⊆ U →
      ∃ B : Set X, IsCompact B ∧ IsConnected B ∧ A ⊆ interior B ∧ B ⊆ U

/-- A subcontinuum `A ⊆ X` is *minimal ample* if it is ample and contains no strictly smaller ample
subcontinuum. -/
abbrev IsMinimalAmpleSubcontinuum {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  IsAmpleSubcontinuum A ∧ ∀ B : Set X, IsAmpleSubcontinuum B → B ⊆ A → B = A

/-- The *filament composant* `Fcs(x)` of `x ∈ X`: the union of all filament subcontinua containing
`x`. -/
abbrev FilamentComposant {X : Type u} [TopologicalSpace X] (x : X) : Set X :=
  {y : X | ∃ F : Set X, IsFilamentSubcontinuum F ∧ x ∈ F ∧ y ∈ F}

/-- A continuous surjection `f : X → Y` is a *covering map* if every point of `Y` has an evenly
covered open neighborhood. -/
abbrev IsCoveringMap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧
    ∀ y : Y, ∃ U : Set Y, IsOpen U ∧ y ∈ U ∧
      ∃ (ι : Type u) (V : ι → Set X), (∀ i, IsOpen (V i)) ∧
        Pairwise (fun i j => Disjoint (V i) (V j)) ∧ (f ⁻¹' U = ⋃ i, V i) ∧
        ∀ i, ∃ h : ↥(V i) ≃ₜ ↥U, ∀ x : ↥(V i), (h x).val = f x.val

/-- A continuous map `f : X → Y` is *almost continuous* (Stallings) if every open neighborhood of
its graph in `X × Y` contains the graph of a continuous map `g : X → Y`. -/
abbrev IsAlmostContinuous {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  ∀ G : Set (X × Y), IsOpen G → (∀ x : X, (x, f x) ∈ G) →
    ∃ g : X → Y, Continuous g ∧ ∀ x : X, (x, g x) ∈ G

/-- A metric continuum `(X, d)` is *uniformly path-connected* (Kuperberg) if there is an
equicontinuous family of paths joining every pair of points of `X`. -/
abbrev IsUniformlyPathConnected (X : Type) [MetricSpace X] : Prop :=
  ∃ F : Set (C(unitInterval, X)),
    (∀ x y : X, ∃ f ∈ F, f 0 = x ∧ f 1 = y) ∧
    ∀ ε : ℝ, 0 < ε → ∃ n : ℕ, 0 < n ∧ ∀ f ∈ F, ∀ k : Fin n, ∀ s t : unitInterval,
      (k.val : ℝ) / (n : ℝ) ≤ s.val → s.val ≤ ((k.val + 1 : ℕ) : ℝ) / (n : ℝ) →
      (k.val : ℝ) / (n : ℝ) ≤ t.val → t.val ≤ ((k.val + 1 : ℕ) : ℝ) / (n : ℝ) →
      dist (f s) (f t) < ε

/-! ### Chapter 18: Efimov's Problem (K. P. Hart) -/

/-- Simple inverse limits and convergent sequences [pearl-2007-open-problems-ii, Ch. 18 (Hart),
Question 3, p. 175; Type C (Consistency)]. Is it consistent with ZFC that every infinite compact
Hausdorff zero-dimensional space arising as a continuous well-ordered inverse limit starting from
a metrizable space via two-point simple extensions at successor stages contains a nontrivial
convergent sequence? -/
def HartSimpleInverseLimitConvergentSequence : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Infinite X → CompactSpace X → T2Space X →
    SmallInductiveDimLe 0 X →
    (∃ (ι : Type) (_ : LinearOrder ι) (_ : WellFoundedLT ι) (i₀ : ι)
      (Y : ι → Type) (_ : ∀ i, TopologicalSpace (Y i))
      (π : ∀ i j : ι, i ≤ j → Y j → Y i),
      (∀ i, i₀ ≤ i) ∧ MetrizableSpace (Y i₀) ∧
      (∀ i, CompactSpace (Y i) ∧ T2Space (Y i) ∧ SmallInductiveDimLe 0 (Y i)) ∧
      (∀ i j (h : i ≤ j), Continuous (π i j h) ∧ Surjective (π i j h)) ∧
      (∀ i, π i i le_rfl = id) ∧
      (∀ i j k (hij : i ≤ j) (hjk : j ≤ k) (y : Y k),
        π i j hij (π j k hjk y) = π i k (le_trans hij hjk) y) ∧
      (∀ i j (hji : j < i), (∀ k, k < i → k ≤ j) →
        ∃ p : Y j, #((π j i hji.le ⁻¹' {p} : Set (Y i))) ≤ (2 : Cardinal.{0}) ∧
          ∀ q : Y j, q ≠ p → (π j i hji.le ⁻¹' {q}).Subsingleton) ∧
      (∀ i : ι, (∃ j, j < i) → (∀ j < i, ∃ k, j < k ∧ k < i) →
        Injective (fun y : Y i => fun j : Iio i => π j.val i j.property.le y)) ∧
      Nonempty (X ≃ₜ {x : ∀ i, Y i // ∀ i j (h : i ≤ j), π i j h (x j) = x i})) →
    HasNontrivialConvergentSequence X

/-- Higher-cardinal discrete accumulation-point dichotomy [pearl-2007-open-problems-ii, Ch. 18
(Hart), Question 6, p. 176; Type A (ZFC)]. For an infinite cardinal `κ` and compact Hausdorff space
`X` in which every discrete subset `D` of size `κ` has `|D^d| > κ`, must there exist a discrete
subset `D` of size `κ` with `|D^d| ≥ 2^(2^κ)`? -/
def HartHigherCardinalDiscreteAccumulationPoints : Prop :=
  ∀ (κ : Cardinal.{0}), ℵ₀ ≤ κ → ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    (∃ D : Set X, IsDiscrete D ∧ #D = κ) →
    (∀ D : Set X, IsDiscrete D → #D = κ → κ < #({x : X | AccPt x (𝓟 D)} : Set X)) →
    ∃ D : Set X, IsDiscrete D ∧ #D = κ ∧
      (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) ≤ #({x : X | AccPt x (𝓟 D)} : Set X)

/-! ### Chapter 19: Completely Separable MAD Families (M. Hrušák and P. Simon) -/

/-- Reversal of `RPC(ω)` to completely separable MAD families [pearl-2007-open-problems-ii, Ch. 19
(Hrušák–Simon), §1, p. 180; Type B (Conditional)]. Does the existence of a completely separable MAD
family on `ℕ` imply that `I⁺(𝒜)` has an almost disjoint refinement for every infinite MAD family
`𝒜` on `ℕ`? -/
def HrusakSimonCompletelySeparableImpliesRpc : Prop :=
  (∃ 𝒜 : Set (Set ℕ), IsCompletelySeparableMAD 𝒜) →
    ∀ 𝒜 : Set (Set ℕ), CardinalCharacteristics.IsMADFamily 𝒜 →
      ∃ ℬ : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily ℬ ∧
        ∀ X : Set ℕ,
          (∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (X \ ⋃ a ∈ F, a).Infinite) →
          ∃ b ∈ ℬ, b ⊆ X

/-- Veksler's order on nowhere dense subsets of `ℕ*` [pearl-2007-open-problems-ii, Ch. 19
(Hrušák–Simon), Problem 7, p. 181; Type A (ZFC)]. Does every nowhere dense subset `C` of `ℕ*` lie
properly inside a nowhere dense subset `D` of `ℕ*` in which `C` is nowhere dense? -/
def VekslerNowhereDenseOrderNoMaximalBetaNatRemainder : Prop :=
  ∀ C : Set BetaNatRemainder, IsNowhereDense C →
    ∃ D : Set BetaNatRemainder, IsNowhereDense D ∧ C ⊆ D ∧
      IsNowhereDense ((Subtype.val : D → BetaNatRemainder) ⁻¹' C)

/-- Existence of a totally MAD family in ZFC [pearl-2007-open-problems-ii, Ch. 19 (Hrušák–Simon),
Problem 8, p. 182; Type A (ZFC)]. Does there exist in ZFC a totally MAD family on `ℕ` (a MAD family
`𝒜` such that for every infinite `ℬ ⊆ 𝒜`, no subfamily `𝒞 ⊆ 𝒜 \ ℬ` of cardinality `< 𝔠` is totally
bounded with respect to `ℬ`)? -/
def DowTotallyMadFamilyZfc : Prop :=
  ∃ 𝒜 : Set (Set ℕ), CardinalCharacteristics.IsMADFamily 𝒜 ∧
    ∀ ℬ ⊆ 𝒜, ℬ.Infinite → ∀ 𝒞 ⊆ 𝒜 \ ℬ, #𝒞 < Cardinal.continuum.{0} →
      ∃ (ℬ' : Set (Set ℕ)) (h : ℬ' → Finset ℕ), ℬ' ⊆ ℬ ∧ ℬ'.Infinite ∧
        ∀ A ∈ 𝒞, (A ∩ ⋃ B : ℬ', B.val \ (h B : Set ℕ)).Finite

/-- Does `𝔟 = ℵ₁` imply a totally MAD family? [pearl-2007-open-problems-ii, Ch. 19 (Hrušák–Simon),
Problem 8, p. 182; Type B (Conditional)]. Does `𝔟 = ℵ₁` imply the existence of a totally MAD family
on `ℕ`? -/
def DowBoundingAlephOneImpliesTotallyMadFamily : Prop :=
  boundingNumber = Cardinal.aleph 1 → DowTotallyMadFamilyZfc

/-- Sacks-indestructible MAD family in ZFC [pearl-2007-open-problems-ii, Ch. 19 (Hrušák–Simon),
Problem 11, p. 182; Type A (ZFC)]. Does there exist in ZFC a Sacks-indestructible MAD family on `ℕ`
(equivalently, for every continuous map `f : 2^ℕ → 2^ℕ` whose values have infinite support, there
is a Cantor subset `e : 2^ℕ → 2^ℕ` and `A ∈ 𝒜` meeting every `f (e x)` infinitely)? -/
def HrusakSimonSacksIndestructibleMadFamilyZfc : Prop :=
  ∃ 𝒜 : Set (Set ℕ), CardinalCharacteristics.IsMADFamily 𝒜 ∧
    ∀ f : (ℕ → Bool) → (ℕ → Bool), Continuous f →
      (∀ x, {n : ℕ | f x n = true}.Infinite) →
      ∃ (e : (ℕ → Bool) → (ℕ → Bool)) (A : Set ℕ), IsEmbedding e ∧ A ∈ 𝒜 ∧
        ∀ x, ({n : ℕ | f (e x) n = true} ∩ A).Infinite

/-! ### Chapter 20: Good, Splendid, and Jakovlev Spaces (I. Juhász and W. Weiss) -/

/-- Good space of cardinality `cf([ℵ_ω]^ω, ⊂)` [pearl-2007-open-problems-ii, Ch. 20
(Juhász–Weiss), Problem 2, p. 186; Type A (ZFC)]. Does there exist in ZFC a good space of
cardinality equal to the cofinality of `([ℵ_ω]^ω, ⊂)`? -/
def JuhaszWeissGoodSpaceCardCofAlephOmega : Prop :=
  ∀ (α : Type), #α = (Cardinal.aleph Ordinal.omega0 : Cardinal.{0}) →
    ∃ (X : Type) (_ : TopologicalSpace X), IsGoodSpace X ∧
      #X = sInf {κ : Cardinal.{0} | ∃ 𝒞 : Set (Set α), (∀ C ∈ 𝒞, C.Countable) ∧
        (∀ A : Set α, A.Countable → ∃ C ∈ 𝒞, A ⊆ C) ∧ #𝒞 = κ}

/-- Equivalence of `S(κ)` and cofinal Kurepa families [pearl-2007-open-problems-ii, Ch. 20
(Juhász–Weiss), Problem 4, p. 186; Type A (ZFC)]. For every uncountable cardinal `κ`, is the
existence of a splendid space of cardinality `κ` equivalent to the existence of a cofinal Kurepa
family of cardinality `κ` over `κ`? -/
def JuhaszWeissSplendidEquivCofinalKurepaFamily : Prop :=
  ∀ (α : Type), ¬ Countable α →
    ((∃ (X : Type) (_ : TopologicalSpace X), IsSplendidSpace X ∧ #X = #α) ↔
      ∃ K : Set (Set α), IsCofinalKurepaFamily α K ∧ #K = #α)

/-- Existence of a Jakovlev space in ZFC [pearl-2007-open-problems-ii, Ch. 20 (Juhász–Weiss),
Problem 5, p. 188; Type A (ZFC)]. Does there exist an uncountable Jakovlev space in ZFC? -/
def JuhaszWeissExistsJakovlevSpaceZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsJakovlevSpace X

/-- Existence of a Jakovlev space of cardinality `𝔠⁺` in ZFC [pearl-2007-open-problems-ii, Ch. 20
(Juhász–Weiss), Problem 5, p. 188; Type A (ZFC)]. Does there exist in ZFC a Jakovlev space of
cardinality `𝔠⁺`? -/
def JuhaszWeissJakovlevSpaceContinuumSuccZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsJakovlevSpace X ∧ #X = Order.succ Cardinal.continuum.{0}

/-- Does `J(𝔠)` imply `J(𝔠⁺)`? [pearl-2007-open-problems-ii, Ch. 20 (Juhász–Weiss), Problem 5,
p. 188; Type A (ZFC)]. Does the existence of a Jakovlev space of cardinality `𝔠` imply the
existence of one of cardinality `𝔠⁺`? -/
def JuhaszWeissJakovlevContinuumImpliesSucc : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X), IsJakovlevSpace X ∧ #X = Cardinal.continuum.{0}) →
  (∃ (Y : Type) (_ : TopologicalSpace Y),
    IsJakovlevSpace Y ∧ #Y = Order.succ Cardinal.continuum.{0})

/-- Jakovlev spaces of arbitrarily large cardinality in ZFC [pearl-2007-open-problems-ii, Ch. 20
(Juhász–Weiss), Problem 5, p. 188; Type A (ZFC)]. Do there exist in ZFC Jakovlev spaces of
arbitrarily large cardinality? -/
def JuhaszWeissJakovlevArbitrarilyLargeZfc : Prop :=
  ∀ κ : Cardinal.{0}, ∃ (X : Type) (_ : TopologicalSpace X), IsJakovlevSpace X ∧ κ ≤ #X

/-! ### Chapter 21: Homogeneous Compacta (J. van Mill) -/

/-- Separable restriction of W. Rudin's problem [pearl-2007-open-problems-ii, Ch. 21 (van Mill),
§1, p. 190; Type A (ZFC)]. Does every infinite separable homogeneous compact Hausdorff space
contain a nontrivial convergent sequence? -/
def VanMillSeparableHomogeneousCompactConvergentSequence : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Infinite X → CompactSpace X → T2Space X →
    SeparableSpace X → IsHomogeneousSpace X → HasNontrivialConvergentSequence X

/-- Countable `π`-weight restriction of W. Rudin's problem [pearl-2007-open-problems-ii, Ch. 21
(van Mill), §1, p. 190; Type A (ZFC)]. Does every infinite homogeneous compact Hausdorff space of
countable `π`-weight contain a nontrivial convergent sequence? -/
def VanMillCountablePiWeightHomogeneousCompactConvergentSequence : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Infinite X → CompactSpace X → T2Space X →
    topPiWeight X ≤ (ℵ₀ : Cardinal.{0}) → IsHomogeneousSpace X →
    HasNontrivialConvergentSequence X

/-! ### Chapter 23: The Metrization Problem for Fréchet Groups (J. T. Moore and S. Todorčević) -/

/-- Reduction of separable Fréchet groups to the countable Boolean group
[pearl-2007-open-problems-ii, Ch. 23 (Moore–Todorčević), Question 2, p. 202; Type B (Conditional)].
If there exists a separable non-metrizable Hausdorff Fréchet–Urysohn topological group, must the
countable Boolean group `([ω]^{<ω}, Δ)` admit a non-metrizable Hausdorff Fréchet–Urysohn group
topology? -/
def MooreTodorcevicSeparableFrechetImpliesBooleanCountableFrechet : Prop :=
  (∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H),
    IsTopologicalGroup H ∧ T2Space H ∧ SeparableSpace H ∧ FrechetUrysohnSpace H ∧
    ¬ MetrizableSpace H) →
  (∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    Countable G ∧ Infinite G ∧ (∀ g : G, g * g = 1) ∧
    IsTopologicalGroup G ∧ T2Space G ∧ FrechetUrysohnSpace G ∧ ¬ MetrizableSpace G)

/-- Consistency of `OCA` with `ω`-splitting reflection to `ℵ₁` [pearl-2007-open-problems-ii, Ch. 23
(Moore–Todorčević), Question 5, p. 205; Type C (Consistency)]. Is `OCA` consistent with the
assertion that every `ω`-splitting family on `ℕ` contains an `ω`-splitting subfamily of cardinality
at most `ℵ₁`? -/
def HrusakOcaOmegaSplittingReflectionConsistent : Prop :=
  OpenColoringAxiom ∧
    ∀ ℱ : Set (Set ℕ), IsOmegaSplittingFamily ℱ →
      ∃ 𝒢 ⊆ ℱ, #𝒢 ≤ Cardinal.aleph 1 ∧ IsOmegaSplittingFamily 𝒢

/-- Metrizability of separable Fréchet groups from `OCA` and `ω`-splitting reflection
[pearl-2007-open-problems-ii, Ch. 23 (Moore–Todorčević), Question 6, p. 205; Type B (Conditional)].
Do `OCA` together with `ω`-splitting reflection to `ℵ₁` imply that every separable Hausdorff
Fréchet–Urysohn topological group is metrizable? -/
def HrusakOcaOmegaSplittingImpliesSeparableFrechetMetrizable : Prop :=
  HrusakOcaOmegaSplittingReflectionConsistent →
    ∀ (G : Type) [Group G] [TopologicalSpace G],
      IsTopologicalGroup G → T2Space G → SeparableSpace G → FrechetUrysohnSpace G →
      MetrizableSpace G

/-! ### Chapter 24: Čech–Stone Remainders of Discrete Spaces (P. J. Nyikos) -/

/-- Model of `𝔡 = ℵ₁`, a strong Q-sequence, and a dense `ω₁`-oval missing all P-points
[pearl-2007-open-problems-ii, Ch. 24 (Nyikos), Problem 3, p. 211; Type C (Consistency)]. Is it
consistent with ZFC that `𝔡 = ℵ₁`, there exists a strong Q-sequence on `ℕ`, and `ℕ*` contains a
dense `ω₁`-oval whose complement contains no P-points? -/
def NyikosDominatingAlephOneStrongQSeqDenseOvalNoPPoint : Prop :=
  dominatingNumber = Cardinal.aleph 1 ∧
  (∃ 𝒜 : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily 𝒜 ∧ ¬ 𝒜.Countable ∧
    ∀ g : 𝒜 → Set ℕ, ∃ B : Set ℕ, ∀ A : 𝒜,
      ((B ∩ A.val) \ g A).Finite ∧ ((g A ∩ A.val) \ B).Finite) ∧
  (∃ C : OrdinalCombinatorics.OmegaOne → Set BetaNatRemainder,
    (∀ α, IsClopen (C α)) ∧ Monotone C ∧ ¬ IsClosed (⋃ α, C α) ∧
    Dense (⋃ α, C α) ∧
    ∀ p : BetaNatRemainder, p ∉ (⋃ α, C α) → ¬ SetTheory.IsPPointUltrafilter p.val)

/-- Does Axiom `Ω` force `𝔠 = ℵ₂`? [pearl-2007-open-problems-ii, Ch. 24 (Nyikos), Problem 5,
p. 213; Type B (Conditional)]. Does Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) imply `𝔠 = ℵ₂`? -/
def NyikosAxiomOmegaImpliesContinuumAlephTwo : Prop :=
  AxiomOmegaProp → Cardinal.continuum.{0} = Cardinal.aleph 2

/-- Does Axiom `Ω` rule out P-points in `ℕ*`? [pearl-2007-open-problems-ii, Ch. 24 (Nyikos),
Problem 6, p. 213; Type B (Conditional)]. Does Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) imply that `ℕ*` contains no
P-points? -/
def NyikosAxiomOmegaImpliesNoPPoints : Prop :=
  AxiomOmegaProp → ¬ SetTheory.ExistsPPointUltrafilter

/-- Does Axiom `Ω` imply `𝔞 = ℵ₁`? [pearl-2007-open-problems-ii, Ch. 24 (Nyikos), Problem 7,
p. 214; Type B (Conditional)]. Does Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) imply `𝔞 = ℵ₁`? -/
def NyikosAxiomOmegaImpliesAlmostDisjointAlephOne : Prop :=
  AxiomOmegaProp → CardinalCharacteristics.almostDisjointNumber = Cardinal.aleph 1

/-- Does Axiom `Ω` imply `𝔯 = ℵ₁`? [pearl-2007-open-problems-ii, Ch. 24 (Nyikos), Problem 7,
p. 214; Type B (Conditional)]. Does Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) imply `𝔯 = ℵ₁`? -/
def NyikosAxiomOmegaImpliesReapingAlephOne : Prop :=
  AxiomOmegaProp → CardinalCharacteristics.reapingNumber = Cardinal.aleph 1

/-- Does Axiom `Ω` imply `𝔲 = ℵ₁`? [pearl-2007-open-problems-ii, Ch. 24 (Nyikos), Problem 7,
p. 214; Type B (Conditional)]. Does Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) imply `𝔲 = ℵ₁`? -/
def NyikosAxiomOmegaImpliesUltrafilterAlephOne : Prop :=
  AxiomOmegaProp → ultrafilterNumber = Cardinal.aleph 1

/-- Does Axiom `Ω` imply `𝔦 = ℵ₁`? [pearl-2007-open-problems-ii, Ch. 24 (Nyikos), Problem 7,
p. 214; Type B (Conditional)]. Does Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) imply `𝔦 = ℵ₁`? -/
def NyikosAxiomOmegaImpliesIndependenceAlephOne : Prop :=
  AxiomOmegaProp → independenceNumber = Cardinal.aleph 1

/-- Does Axiom `Ω` negate Stick (`•|`)? [pearl-2007-open-problems-ii, Ch. 24 (Nyikos), Problem 8,
p. 214; Type B (Conditional)]. Does Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) negate the stick principle (a family
of `ℵ₁` countably infinite subsets of `ω₁` guessing every uncountable subset of `ω₁` by
inclusion)? -/
def NyikosAxiomOmegaNegatesStick : Prop :=
  AxiomOmegaProp →
    ¬ ∃ 𝒜 : Set (Set OrdinalCombinatorics.OmegaOne),
      #𝒜 ≤ Cardinal.aleph 1 ∧ (∀ A ∈ 𝒜, A.Countable ∧ A.Infinite) ∧
      ∀ X : Set OrdinalCombinatorics.OmegaOne, ¬ X.Countable → ∃ A ∈ 𝒜, A ⊆ X

/-- Does Axiom `Ω` negate Club (`♣`)? [pearl-2007-open-problems-ii, Ch. 24 (Nyikos), Problem 8,
p. 214; Type B (Conditional)]. Does Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) negate the club principle `♣` (a
ladder system on `ω₁` guessing every uncountable subset of `ω₁` by inclusion)? -/
def NyikosAxiomOmegaNegatesClub : Prop :=
  AxiomOmegaProp →
    ¬ ∃ L : ∀ a : OrdinalCombinatorics.LimitStage, OrdinalCombinatorics.Ladder a.val,
      ∀ X : Set OrdinalCombinatorics.OmegaOne, ¬ X.Countable →
        ∃ a : OrdinalCombinatorics.LimitStage, ∀ n : ℕ, (L a).point n ∈ X

/-- Does Axiom `Ω` imply `non(ℳ) = ℵ₁`? [pearl-2007-open-problems-ii, Ch. 24 (Nyikos),
Problem 10, p. 214; Type B (Conditional)]. Does Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) imply `non(ℳ) = ℵ₁`? -/
def NyikosAxiomOmegaImpliesNonMeagreAlephOne : Prop :=
  AxiomOmegaProp → nonMeagre = Cardinal.aleph 1

/-! ### Chapter 25: First-Countable, Countably Compact, Noncompact Spaces (P. J. Nyikos) -/

/-- First-countable `ω`-bounded space that is not strongly `ω`-bounded [pearl-2007-open-problems-ii,
Ch. 25 (Nyikos), Problem 2, p. 218; Type A (ZFC)]. Does there exist a first-countable, `ω`-bounded
Hausdorff space that is not strongly `ω`-bounded? -/
def NyikosFirstCountableOmegaBoundedNotStronglyOmegaBounded : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ FirstCountableTopology X ∧ IsOmegaBounded X ∧ ¬ IsStronglyOmegaBounded X

/-- Non-`ω`-bounded first-countable countably compact space while all good spaces are splendid
[pearl-2007-open-problems-ii, Ch. 25 (Nyikos), Problem 3(a), p. 218; Type C (Consistency)]. Is it
consistent that there is a first-countable countably compact Hausdorff space that is not
`ω`-bounded, yet every good space is splendid? -/
def NyikosNonOmegaBoundedFcCcWithAllGoodSplendid : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ FirstCountableTopology X ∧ CountablyCompactSpace X ∧ ¬ IsOmegaBounded X) ∧
  ∀ (Y : Type) [TopologicalSpace Y], IsGoodSpace Y → IsSplendidSpace Y

/-- Non-`ω`-bounded first-countable countably compact space while all locally compact ones are
`ω`-bounded [pearl-2007-open-problems-ii, Ch. 25 (Nyikos), Problem 3(b), p. 218;
Type C (Consistency)]. Is it consistent that there is a first-countable countably compact Hausdorff
space that is not `ω`-bounded, yet every locally compact first-countable countably compact
Hausdorff space is `ω`-bounded? -/
def NyikosNonOmegaBoundedFcCcWithAllLcFcCcOmegaBounded : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ FirstCountableTopology X ∧ CountablyCompactSpace X ∧ ¬ IsOmegaBounded X) ∧
  ∀ (Y : Type) [TopologicalSpace Y],
    T2Space Y → LocallyCompactSpace Y → FirstCountableTopology Y → CountablyCompactSpace Y →
    IsOmegaBounded Y

/-- Upper bound on cardinalities of locally compact first-countable countably compact spaces
[pearl-2007-open-problems-ii, Ch. 25 (Nyikos), Problem 5, p. 221; Type C (Consistency)]. Can there
be a cardinal upper bound on all locally compact, first-countable, countably compact Hausdorff
spaces? -/
def NyikosBoundedCardLocallyCompactFcCc : Prop :=
  ∃ κ : Cardinal.{0}, ∀ (X : Type) [TopologicalSpace X],
    T2Space X → LocallyCompactSpace X → FirstCountableTopology X → CountablyCompactSpace X →
    #X ≤ κ

/-- Upper bound on cardinalities of locally compact first-countable `ω`-bounded spaces
[pearl-2007-open-problems-ii, Ch. 25 (Nyikos), Problem 6, p. 221; Type C (Consistency)]. Can there
be a cardinal upper bound on all locally compact, first-countable, `ω`-bounded Hausdorff spaces? -/
def NyikosBoundedCardLocallyCompactFcOmegaBounded : Prop :=
  ∃ κ : Cardinal.{0}, ∀ (X : Type) [TopologicalSpace X],
    T2Space X → LocallyCompactSpace X → FirstCountableTopology X → IsOmegaBounded X →
    #X ≤ κ

/-- Dropping zero-dimensionality from the Kurepa-family characterization of locally metrizable
`ω`-bounded spaces [pearl-2007-open-problems-ii, Ch. 25 (Nyikos), Problem 7, p. 222; Type A (ZFC)].
For every infinite cardinal `κ`, is the existence of a locally metrizable `ω`-bounded Hausdorff
space of weight `κ` equivalent to the existence of a cofinal Kurepa family of cardinality `κ`? -/
def NyikosLocallyMetrizableOmegaBoundedEquivCofinalKurepa : Prop :=
  ∀ (α : Type), Infinite α →
    ((∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧ IsOmegaBounded X ∧ topWeight X = #α ∧
      ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ MetrizableSpace ↥U) ↔
      ∃ K : Set (Set α), IsCofinalKurepaFamily α K ∧ #K = #α)

/-- Existence of a cofinal Kurepa family on `ℝ` [pearl-2007-open-problems-ii, Ch. 25 (Nyikos),
Problem 8, p. 223; Type A (ZFC)]. Does there exist in ZFC a cofinal Kurepa family on `ℝ` of
cardinality `𝔠`? -/
def NyikosCofinalKurepaFamilyOnReals : Prop :=
  ∃ K : Set (Set ℝ), IsCofinalKurepaFamily ℝ K ∧ #K = Cardinal.continuum.{0}

/-- Scattered countably compact `T₃` space mapping continuously onto `[0, 1]`
[pearl-2007-open-problems-ii, Ch. 25 (Nyikos), Problem 9, p. 223; Type A (ZFC)]. Does there exist
in ZFC a scattered, countably compact, regular `T₁` space admitting a continuous surjection onto
`[0, 1]`? -/
def NyikosScatteredCountablyCompactT3MapsOntoUnitInterval : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ ScatteredSpace X ∧ CountablyCompactSpace X ∧
    ∃ f : X → unitInterval, Continuous f ∧ Surjective f

/-! ### Chapter 26: Linearly Lindelöf Problems (E. Pearl) -/

/-- Sequential linearly Lindelöf non-Lindelöf space in ZFC [pearl-2007-open-problems-ii, Ch. 26
(Pearl), Question 2, p. 228; Type A (ZFC)]. Does there exist in ZFC a sequential Tychonoff linearly
Lindelöf space that is not Lindelöf? -/
def KojmanLubitchSequentialLinearlyLindelofNonLindelofZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ SequentialSpace X ∧ LinearlyLindelofSpace X ∧ ¬ LindelofSpace X

/-- Regular discretely Lindelöf spaces [pearl-2007-open-problems-ii, Ch. 26 (Pearl), Question 3,
p. 228; Type A (ZFC)]. Is every regular `T₁` discretely Lindelöf space Lindelöf? -/
def ArhangelskiiRegularDiscretelyLindelofIsLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
    IsDiscretelyLindelof X → LindelofSpace X

/-- Normal discretely Lindelöf spaces [pearl-2007-open-problems-ii, Ch. 26 (Pearl), Question 3,
p. 228; Type A (ZFC)]. Is every normal `T₁` discretely Lindelöf space Lindelöf? -/
def ArhangelskiiNormalDiscretelyLindelofIsLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    IsDiscretelyLindelof X → LindelofSpace X

/-- Locally compact discretely Lindelöf spaces [pearl-2007-open-problems-ii, Ch. 26 (Pearl),
Question 4, p. 228; Type A (ZFC)]. Is every locally compact Hausdorff discretely Lindelöf space
Lindelöf? -/
def ArhangelskiiLocallyCompactDiscretelyLindelofIsLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → LocallyCompactSpace X →
    IsDiscretelyLindelof X → LindelofSpace X

/-- Cardinality of separable `ω₁`-Lindelöf spaces of countable tightness and pseudocharacter
[pearl-2007-open-problems-ii, Ch. 26 (Pearl), Question 6, p. 229; Type A (ZFC)]. Must every
separable, `ω₁`-Lindelöf Hausdorff space of countable tightness and countable pseudocharacter have
cardinality at most `𝔠`? -/
def BuzyakovaSeparableOmegaOneLindelofCountablyTightCardLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → SeparableSpace X → IsOmegaOneLindelof X →
    CountablyTightSpace X → topPseudocharacter X ≤ (ℵ₀ : Cardinal.{0}) →
    #X ≤ Cardinal.continuum.{0}

/-- Cardinality of compacta with Hušek number at most `ℵ₁` [pearl-2007-open-problems-ii, Ch. 26
(Pearl), Question 7, p. 229; Type A (ZFC)]. Must every compact Hausdorff space `X` with
`Hus(X) ≤ ℵ₁` have cardinality at most `𝔠`? -/
def ArhangelskiiBuzyakovaCompactHusekLeAlephOneCardLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    HasHusekNumberLeAlephOne X → #X ≤ Cardinal.continuum.{0}

/-- Sequentiality of compacta with Hušek number at most `ℵ₁` [pearl-2007-open-problems-ii, Ch. 26
(Pearl), Question 8, p. 229; Type A (ZFC)]. Is every compact Hausdorff space `X` with `Hus(X) ≤ ℵ₁`
sequential? -/
def ArhangelskiiBuzyakovaCompactHusekLeAlephOneSequential : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    HasHusekNumberLeAlephOne X → SequentialSpace X

/-- First-countable linearly Lindelöf non-Lindelöf space from `ℵ_ω < 𝔠`
[pearl-2007-open-problems-ii, Ch. 26 (Pearl), Question 11, p. 230; Type C (Consistency)]. Does
`ℵ_ω < 𝔠` imply the existence of a first-countable Tychonoff linearly Lindelöf non-Lindelöf
space? The source asks this under ℵ_ω < 𝔠; the statement here drops that hypothesis, so a proof from
it shows the statement consistent. -/
def PavlovAlephOmegaLtCImpliesFirstCountableLinearlyLindelof : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ FirstCountableTopology X ∧ LinearlyLindelofSpace X ∧ ¬ LindelofSpace X

/-- First-countable linearly Lindelöf non-Lindelöf space from `ℵ_ω < 𝔠`
[pearl-2007-open-problems-ii, Ch. 26 (Pearl), Question 11, p. 230; Type B (Conditional)]. Does `ℵ_ω
< 𝔠` imply the existence of a first-countable Tychonoff linearly Lindelöf non-Lindelöf space? This
is the question as the source poses it, under ℵ_ω < 𝔠; TBE-OP-2979 states the conclusion alone. It
is a model question: a model of ℵ_ω < 𝔠 in which the conclusion fails answers it. -/
def PavlovAlephOmegaLtCImpliesFirstCountableLinearlyLindelofConditional : Prop :=
  (Cardinal.aleph Ordinal.omega0 : Cardinal.{0}) < Cardinal.continuum.{0} →
    PavlovAlephOmegaLtCImpliesFirstCountableLinearlyLindelof

/-- First-countable linearly Lindelöf non-Lindelöf space from `2^(ℵ_ω) = 𝔠`
[pearl-2007-open-problems-ii, Ch. 26 (Pearl), Question 11, p. 230; Type C (Consistency)]. Does
`2^(ℵ_ω) = 𝔠` imply the existence of a first-countable Tychonoff linearly Lindelöf non-Lindelöf
space? The source asks this under 2^ℵ_ω = 𝔠; the statement here drops that hypothesis, so a proof
from it shows the statement consistent. -/
def PavlovTwoPowAlephOmegaEqCImpliesFirstCountableLinearlyLindelof : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ FirstCountableTopology X ∧ LinearlyLindelofSpace X ∧ ¬ LindelofSpace X

/-- First-countable linearly Lindelöf non-Lindelöf space from `2^(ℵ_ω) = 𝔠`
[pearl-2007-open-problems-ii, Ch. 26 (Pearl), Question 11, p. 230; Type B (Conditional)]. Does
`2^(ℵ_ω) = 𝔠` imply the existence of a first-countable Tychonoff linearly Lindelöf non-Lindelöf
space? This is the question as the source poses it, under 2^ℵ_ω = 𝔠; TBE-OP-3695 states the
conclusion alone. It is a model question: a model of 2^ℵ_ω = 𝔠 in which the conclusion fails answers
it. -/
def PavlovTwoPowAlephOmegaEqCImpliesFirstCountableLinearlyLindelofConditional : Prop :=
  (2 : Cardinal.{0}) ^ (Cardinal.aleph Ordinal.omega0 : Cardinal.{0}) = Cardinal.continuum.{0} →
    PavlovTwoPowAlephOmegaEqCImpliesFirstCountableLinearlyLindelof

/-- Countable-pseudocharacter linearly Lindelöf non-Lindelöf space from `ℵ_ω < 𝔠`
[pearl-2007-open-problems-ii, Ch. 26 (Pearl), Question 12, p. 230; Type C (Consistency)]. Does
`ℵ_ω < 𝔠` imply the existence of a Tychonoff linearly Lindelöf non-Lindelöf space of countable
pseudocharacter? The source asks this under ℵ_ω < 𝔠; the statement here drops that hypothesis, so a
proof from it shows the statement consistent. -/
def PavlovAlephOmegaLtCImpliesCountablePseudocharLinearlyLindelof : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ topPseudocharacter X ≤ (ℵ₀ : Cardinal.{0}) ∧
    LinearlyLindelofSpace X ∧ ¬ LindelofSpace X

/-- Countable-pseudocharacter linearly Lindelöf non-Lindelöf space from `ℵ_ω < 𝔠`
[pearl-2007-open-problems-ii, Ch. 26 (Pearl), Question 12, p. 230; Type B (Conditional)]. Does `ℵ_ω
< 𝔠` imply the existence of a Tychonoff linearly Lindelöf non-Lindelöf space of countable
pseudocharacter? This is the question as the source poses it, under ℵ_ω < 𝔠; TBE-OP-3410 states the
conclusion alone. It is a model question: a model of ℵ_ω < 𝔠 in which the conclusion fails answers
it. -/
def PavlovAlephOmegaLtCImpliesCountablePseudocharLinearlyLindelofConditional : Prop :=
  (Cardinal.aleph Ordinal.omega0 : Cardinal.{0}) < Cardinal.continuum.{0} →
    PavlovAlephOmegaLtCImpliesCountablePseudocharLinearlyLindelof

/-- Locally compact first-countable linearly Lindelöf spaces [pearl-2007-open-problems-ii, Ch. 26
(Pearl), Question 14, p. 230; Type A (ZFC)]. Is every locally compact, first-countable Hausdorff
linearly Lindelöf space Lindelöf? -/
def ArhangelskiiBuzyakovaLocallyCompactFirstCountableLinearlyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → LocallyCompactSpace X →
    FirstCountableTopology X → LinearlyLindelofSpace X → LindelofSpace X

/-- Linearly Lindelöf spaces with a base of countable order [pearl-2007-open-problems-ii, Ch. 26
(Pearl), Question 15, p. 230; Type A (ZFC)]. Is every regular `T₁` linearly Lindelöf space with a
base of countable order Lindelöf? -/
def ArhangelskiiBuzyakovaBaseOfCountableOrderLinearlyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X → LinearlyLindelofSpace X →
    (∃ ℬ : Set (Set X), IsTopologicalBasis ℬ ∧
      ∀ (x : X) (B : ℕ → Set X), (∀ n, B n ∈ ℬ ∧ x ∈ B n ∧ B (n + 1) ⊂ B n) →
        ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, B n ⊆ U) →
    LindelofSpace X

/-- Realcompact locally compact linearly Lindelöf spaces [pearl-2007-open-problems-ii, Ch. 26
(Pearl), Question 16, p. 230; Type A (ZFC)]. Is every realcompact, locally compact Hausdorff
linearly Lindelöf space Lindelöf? -/
def ArhangelskiiBuzyakovaRealcompactLocallyCompactLinearlyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → LocallyCompactSpace X →
    IsRealcompactSpace X → LinearlyLindelofSpace X → LindelofSpace X

/-- Product of two linearly Lindelöf `p`-spaces [pearl-2007-open-problems-ii, Ch. 26 (Pearl),
Question 20, p. 230; Type A (ZFC)]. Is the product of any two linearly Lindelöf Tychonoff
`p`-spaces Lindelöf? -/
def ArhangelskiiProductTwoLinearlyLindelofPSpacesLindelof : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → LinearlyLindelofSpace X → LinearlyLindelofSpace Y →
    (∃ 𝒰 : ℕ → Set (Set (StoneCech X)),
      (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ range (stoneCechUnit : X → StoneCech X) ⊆ ⋃₀ 𝒰 n) ∧
      ∀ x : X, (⋂ n, starPoint (stoneCechUnit x) (𝒰 n)) ⊆
        range (stoneCechUnit : X → StoneCech X)) →
    (∃ 𝒱 : ℕ → Set (Set (StoneCech Y)),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V) ∧ range (stoneCechUnit : Y → StoneCech Y) ⊆ ⋃₀ 𝒱 n) ∧
      ∀ y : Y, (⋂ n, starPoint (stoneCechUnit y) (𝒱 n)) ⊆
        range (stoneCechUnit : Y → StoneCech Y)) →
    LindelofSpace (X × Y)

/-! ### Chapter 27: Small Dowker Spaces (P. J. Szeptycki) -/

/-- Locally countable Dowker space in ZFC [pearl-2007-open-problems-ii, Ch. 27 (Szeptycki),
Problem 5, p. 234; Type A (ZFC)]. Does there exist in ZFC a locally countable Dowker space? -/
def SzeptyckiLocallyCountableDowkerSpaceZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsDowkerSpace X ∧ ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable

/-- Locally compact, locally countable, separable Dowker space of size `ℵ₁` in ZFC
[pearl-2007-open-problems-ii, Ch. 27 (Szeptycki), Problem 7, p. 235; Type A (ZFC)]. Does there
exist in ZFC a locally compact, locally countable, separable Dowker space of cardinality `ℵ₁`? -/
def SzeptyckiLcLocallyCountableSeparableAlephOneDowkerZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsDowkerSpace X ∧ LocallyCompactSpace X ∧ SeparableSpace X ∧ #X = Cardinal.aleph 1 ∧
    ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable

/-- Locally compact `σ`-discrete realcompact Dowker space of size `ℵ₁` implying a Souslin tree
[pearl-2007-open-problems-ii, Ch. 27 (Szeptycki), Problem 9, p. 235; Type A (ZFC)]. Does the
existence of a locally compact, locally countable, realcompact, `σ`-discrete Dowker space of
cardinality `ℵ₁` imply the existence of a Souslin tree? -/
def SzeptyckiLcRealcompactSigmaDiscreteAlephOneDowkerImpliesSouslin : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    IsDowkerSpace X ∧ LocallyCompactSpace X ∧ IsRealcompactSpace X ∧ #X = Cardinal.aleph 1 ∧
    (∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable) ∧
    (∃ D : ℕ → Set X, (∀ n, IsDiscrete (D n)) ∧ ⋃ n, D n = univ)) →
  SuslinLine.ExistsBinarySouslinTree

/-- Consistency of every Dowker space having cardinality at least `ℵ_{ω+1}`
[pearl-2007-open-problems-ii, Ch. 27 (Szeptycki), Problem 11, p. 236; Type C (Consistency)]. Is it
consistent with ZFC that every Dowker space has cardinality at least `ℵ_{ω+1}`? -/
def KojmanShelahWatsonEveryDowkerCardGeAlephOmegaPlusOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDowkerSpace X →
    (Cardinal.aleph (Ordinal.omega0 + 1) : Cardinal.{0}) ≤ #X

/-- Screenable non-realcompact Dowker space of size `≤ 𝔠` in ZFC [pearl-2007-open-problems-ii,
Ch. 27 (Szeptycki), Problem 18, p. 237; Type A (ZFC)]. Does there exist in ZFC a screenable Dowker
space of cardinality at most `𝔠` that is not realcompact? -/
def NyikosScreenableNonRealcompactDowkerSpaceZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsDowkerSpace X ∧ IsScreenable X ∧ #X ≤ Cardinal.continuum.{0} ∧ ¬ IsRealcompactSpace X

/-- Blair's problem on small perfectly normal non-realcompact spaces [pearl-2007-open-problems-ii,
Ch. 27 (Szeptycki), §18 discussion, p. 237; Type A (ZFC)]. Does there exist in ZFC a perfectly
normal `T₁` space of cardinality at most `𝔠` that is not realcompact? -/
def BlairPerfectlyNormalNonRealcompactSmallCardZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧ T1Space X ∧ #X ≤ Cardinal.continuum.{0} ∧ ¬ IsRealcompactSpace X

/-- Symmetrizable Dowker space [pearl-2007-open-problems-ii, Ch. 27 (Szeptycki), Problem 19,
p. 237; Type A (ZFC)]. Does there exist in ZFC a symmetrizable Dowker space? -/
def DavisSymmetrizableDowkerSpaceZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsDowkerSpace X ∧ IsSymmetrizableSpace X

/-- Mařík Dowker space in ZFC [pearl-2007-open-problems-ii, Ch. 27 (Szeptycki), Problem 20, p. 238;
Type A (ZFC)]. Does there exist in ZFC a Dowker space in which every finite Baire measure extends
to a closed-regular finite Borel measure? -/
def SzeptyckiMarikDowkerSpaceZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsDowkerSpace X ∧
    ∀ μ : Set X → ℝ, IsFiniteMeasureOn (BaireSigmaAlgebra X) μ →
      ∃ ν : Set X → ℝ, IsFiniteMeasureOn (BorelSigmaAlgebra X) ν ∧
        (∀ A ∈ BaireSigmaAlgebra X, ν A = μ A) ∧
        ∀ A ∈ BorelSigmaAlgebra X, ∀ ε : ℝ, 0 < ε →
          ∃ F : Set X, IsClosed F ∧ F ⊆ A ∧ ν A - ν F < ε

/-- Normal space with Borel-extendable Baire measures that is not Mařík
[pearl-2007-open-problems-ii, Ch. 27 (Szeptycki), Problem 21, p. 238; Type A (ZFC)]. Does there
exist in ZFC a normal `T₁` space in which every finite Baire measure extends to a finite Borel
measure, yet some finite Baire measure admits no closed-regular finite Borel extension? -/
def SzeptyckiNormalBorelExtendableNotMarikZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), NormalSpace X ∧ T1Space X ∧
    (∀ μ : Set X → ℝ, IsFiniteMeasureOn (BaireSigmaAlgebra X) μ →
      ∃ ν : Set X → ℝ, IsFiniteMeasureOn (BorelSigmaAlgebra X) ν ∧
        ∀ A ∈ BaireSigmaAlgebra X, ν A = μ A) ∧
    ∃ μ : Set X → ℝ, IsFiniteMeasureOn (BaireSigmaAlgebra X) μ ∧
      ∀ ν : Set X → ℝ, IsFiniteMeasureOn (BorelSigmaAlgebra X) ν →
        (∀ A ∈ BaireSigmaAlgebra X, ν A = μ A) →
        ∃ A ∈ BorelSigmaAlgebra X, ∃ ε : ℝ, 0 < ε ∧
          ∀ F : Set X, IsClosed F → F ⊆ A → ε ≤ ν A - ν F

/-! ### Chapter 28: Reflection of Topological Properties to `ℵ₁` (F. D. Tall) -/

/-- Stationarily `ℵ₁`-collectionwise Hausdorff space that is not `ℵ₁`-collectionwise Hausdorff
[pearl-2007-open-problems-ii, Ch. 28 (Tall), p. 243; Type A (ZFC)]. Does there exist a
first-countable Hausdorff space that is stationarily `ℵ₁`-collectionwise Hausdorff yet fails to be
`ℵ₁`-collectionwise Hausdorff? -/
def TallStationarilyAlephOneCwhNotAlephOneCwh : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ FirstCountableTopology X ∧
    (∀ x : OrdinalCombinatorics.OmegaOne → X,
      Injective x → IsClosed (range x) → IsDiscrete (range x) →
      ∀ S : Set OrdinalCombinatorics.OmegaOne,
        (∀ C : Set OrdinalCombinatorics.OmegaOne,
          (∀ α, (∃ β, β < α) → (∀ β < α, ∃ γ ∈ C, β < γ ∧ γ < α) → α ∈ C) →
          (∀ α, ∃ β ∈ C, α ≤ β) → (S ∩ C).Nonempty) →
        ∃ T ⊆ S,
          (∀ C : Set OrdinalCombinatorics.OmegaOne,
            (∀ α, (∃ β, β < α) → (∀ β < α, ∃ γ ∈ C, β < γ ∧ γ < α) → α ∈ C) →
            (∀ α, ∃ β ∈ C, α ≤ β) → (T ∩ C).Nonempty) ∧
          ∃ U : T → Set X, (∀ a : T, IsOpen (U a) ∧ x a.val ∈ U a) ∧
            Pairwise (fun a b => Disjoint (U a) (U b))) ∧
    ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ #D = Cardinal.aleph 1 ∧
      ∀ U : D → Set X, (∀ a : D, IsOpen (U a) ∧ a.val ∈ U a) →
        ¬ Pairwise (fun a b => Disjoint (U a) (U b))

/-- Covering-tree branch cover for Lindelöf `T₂` spaces with `G_δ` points
[pearl-2007-open-problems-ii, Ch. 28 (Tall), Problem 7', p. 245; Type C (Consistency)]. For every
Lindelöf Hausdorff space `X` with `G_δ` singletons and every `ω₁`-height `ω`-branching open
covering tree `U` of `X`, must some countable branch of `U` cover `X`? -/
def TallLindelofGDeltaCoveringTreeBranchCover : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → LindelofSpace X →
    (∀ x : X, IsGδ ({x} : Set X)) →
    ∀ U : ∀ α : OrdinalCombinatorics.OmegaOne, (Iio α → ℕ) → Set X,
      (∀ α f, IsOpen (U α f)) →
      (∀ (α β : OrdinalCombinatorics.OmegaOne) (hαβ : α < β), (∀ γ, γ < β → γ ≤ α) →
        ∀ f : Iio α → ℕ,
          ⋃ g ∈ {g : Iio β → ℕ | ∀ γ : Iio α,
            g ⟨γ.val, Set.mem_Iio.mpr (lt_trans (Set.mem_Iio.mp γ.property) hαβ)⟩ = f γ},
            U β g = univ) →
      ∃ (α : OrdinalCombinatorics.OmegaOne) (f : Iio α → ℕ),
        ⋃ β : Iio α, U β.val (fun γ =>
          f ⟨γ.val, Set.mem_Iio.mpr
            (lt_trans (Set.mem_Iio.mp γ.property) (Set.mem_Iio.mp β.property))⟩) = univ

/-! ### Chapter 29: The Scarborough–Stone Problem (J. E. Vaughan) -/

/-- Scarborough–Stone problem for Urysohn spaces in ZFC [pearl-2007-open-problems-ii, Ch. 29
(Vaughan), §3, p. 253; Type A (ZFC)]. Does there exist in ZFC a family of sequentially compact
Urysohn spaces whose product is not countably compact? -/
def VaughanScarboroughStoneUrysohnZfc : Prop :=
  ∃ (ι : Type) (X : ι → Type) (_ : ∀ i, TopologicalSpace (X i)),
    (∀ i, T25Space (X i) ∧ SeqCompactSpace (X i)) ∧ ¬ CountablyCompactSpace (∀ i, X i)

/-! ### Chapter 30: Questions in and out of Context (D. P. Bellamy) -/

/-- Tree-like continuum self-map hitting an indecomposable subcontinuum
[pearl-2007-open-problems-ii, Ch. 30 (Bellamy), Conjecture 1, p. 259; Type A (ZFC)]. For every
tree-like continuum `X` and continuous map `f : X → X`, must there exist an indecomposable
subcontinuum `W ⊆ X` such that `f '' W ∩ W` is nonempty? A one-point continuum counts as
indecomposable here (otherwise the arc refutes the conjecture), so the degenerate case is the
fixed-point disjunct. -/
def BellamyTreeLikeMapHitsIndecomposableSubcontinuum : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsTreeLikeContinuum X →
    ∀ f : X → X, Continuous f →
      (∃ x : X, f x = x) ∨
      ∃ W : Set X, IsCompact W ∧ IsConnected W ∧ IsIndecomposableContinuum ↥W ∧
        (f '' W ∩ W).Nonempty

/-- Passmore's conjecture on pseudo-arcs in `C(P)` [pearl-2007-open-problems-ii, Ch. 30 (Bellamy),
Conjecture 2, p. 259; Type A (ZFC)]. Is every subcontinuum of `C(P)` homeomorphic to the pseudo-arc
`P` contained in a single Whitney level of some Whitney map on `C(P)`? -/
def PassmorePseudoArcInHyperspaceContainedInWhitneyLevel : Prop :=
  let P := PseudoArcConstruction.Space
  ∀ K : Set (SubcontinuumHyperspace P), IsCompact K → IsConnected K → Nonempty (↥K ≃ₜ P) →
    ∃ (μ : SubcontinuumHyperspace P → ℝ) (t : ℝ), IsWhitneyMapOnSubcontinua μ ∧
      ∀ A ∈ K, μ A = t

/-- Cook's conjecture on passing a pseudo-arc through compact pseudo-arc components in `ℝ^n`
[pearl-2007-open-problems-ii, Ch. 30 (Bellamy), Conjecture 3, p. 259; Type A (ZFC)]. For every
`n ≥ 3` and compact `A ⊆ ℝ^n` whose connected components are each a point or homeomorphic to the
pseudo-arc, does there exist a pseudo-arc `P` with `A ⊆ P ⊆ ℝ^n`? -/
def CookCompactPseudoArcComponentsContainedInPseudoArc : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∀ A : Set (Fin n → ℝ), IsCompact A →
    (∀ x ∈ A, (connectedComponentIn A x).Subsingleton ∨
      Nonempty (↥(connectedComponentIn A x) ≃ₜ PseudoArcConstruction.Space)) →
    ∃ P : Set (Fin n → ℝ), A ⊆ P ∧ Nonempty (↥P ≃ₜ PseudoArcConstruction.Space)

/-- Passing a hereditarily indecomposable continuum in `ℝ^{n+1}` through compact HI components
[pearl-2007-open-problems-ii, Ch. 30 (Bellamy), Conjecture 4, p. 259; Type A (ZFC)]. For every
`n ≥ 1` and compact `A ⊆ ℝ^n` whose connected components are each a point or a hereditarily
indecomposable continuum, does there exist a hereditarily indecomposable continuum `M ⊆ ℝ^{n+1}`
containing `A × {0}`? -/
def BellamyCompactHiComponentsContainedInHiContinuum : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ A : Set (Fin n → ℝ), IsCompact A →
    (∀ x ∈ A, (connectedComponentIn A x).Subsingleton ∨
      IsHereditarilyIndecomposable ↥(connectedComponentIn A x)) →
    ∃ M : Set ((Fin n → ℝ) × ℝ), IsCompact M ∧ IsConnected M ∧ IsHereditarilyIndecomposable ↥M ∧
      ∀ a ∈ A, (a, (0 : ℝ)) ∈ M

/-- Embedding finite-dimensional hereditarily indecomposable continua into finite powers of `P`
[pearl-2007-open-problems-ii, Ch. 30 (Bellamy), Conjecture 5, p. 259; Type A (ZFC)]. Does every
finite-dimensional hereditarily indecomposable metric continuum embed into a finite product of
pseudo-arcs? -/
def BellamyFiniteDimHiEmbedsFiniteProductPseudoArcs : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHereditarilyIndecomposable X →
    (∃ n : ℕ, CoveringDimLe n X) →
    ∃ (k : ℕ) (e : X → (Fin k → PseudoArcConstruction.Space)), IsEmbedding e

/-- Embedding `n`-dimensional hereditarily indecomposable continua into `P^{2n+1}`
[pearl-2007-open-problems-ii, Ch. 30 (Bellamy), Conjecture 6, p. 260; Type A (ZFC)]. Does every
`n`-dimensional hereditarily indecomposable metric continuum embed into a product of `2n + 1`
copies of the pseudo-arc? -/
def BellamyNDimHiEmbedsTwoNPlusOnePseudoArcs : Prop :=
  ∀ (n : ℕ) (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    IsHereditarilyIndecomposable X → CoveringDimLe n X →
    ∃ e : X → (Fin (2 * n + 1) → PseudoArcConstruction.Space), IsEmbedding e

/-- Embedding planar hereditarily indecomposable continua into `P × P`
[pearl-2007-open-problems-ii, Ch. 30 (Bellamy), Conjecture 7, p. 260; Type A (ZFC)]. Does every
planar hereditarily indecomposable metric continuum embed into the product of two pseudo-arcs? -/
def BellamyPlanarHiEmbedsProductTwoPseudoArcs : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHereditarilyIndecomposable X →
    IsPlanarSpace X →
    ∃ e : X → PseudoArcConstruction.Space × PseudoArcConstruction.Space, IsEmbedding e

/-- Base of connected open neighborhoods of the diagonal for chainable continua
[pearl-2007-open-problems-ii, Ch. 30 (Bellamy), Conjecture 8, p. 260; Type A (ZFC)]. For every
chainable metric continuum `X`, does the diagonal `Δ ⊆ X × X` admit a neighborhood base of
connected open sets? -/
def BellamyChainableDiagonalBaseConnectedOpen : Prop :=
  ∀ (X : Type) [MetricSpace X], IsChainableContinuum X →
    ∀ U : Set (X × X), IsOpen U → {p : X × X | p.1 = p.2} ⊆ U →
      ∃ V : Set (X × X), IsOpen V ∧ IsConnected V ∧ {p : X × X | p.1 = p.2} ⊆ V ∧ V ⊆ U

/-- Connectedness of autohomeomorphism orbits of `β[0, ∞) \ [0, ∞)`
[pearl-2007-open-problems-ii, Ch. 30 (Bellamy), Problem 9, p. 260; Type A (ZFC)]. Is the orbit of
every point of `H* = β[0, ∞) \ [0, ∞)` under the autohomeomorphism group of `H*` connected? -/
def BellamyHalfLineRemainderHomeoOrbitConnected : Prop :=
  let H := ↥(Set.Ici (0 : ℝ))
  let Hstar := {p : StoneCech H // p ∉ range (stoneCechUnit : H → StoneCech H)}
  ∀ p : Hstar, IsConnected {q : Hstar | ∃ h : Hstar ≃ₜ Hstar, h p = q}

/-- Nadler's problem on invertible chainable continua [pearl-2007-open-problems-ii, Ch. 30
(Bellamy), Problem 10, p. 260; Type A (ZFC)]. Is the pseudo-arc the only invertible chainable
metric continuum? -/
def NadlerInvertibleChainableIsPseudoArc : Prop :=
  ∀ (X : Type) [MetricSpace X], IsChainableContinuum X →
    (∀ U : Set X, IsOpen U → U.Nonempty → ∃ h : X ≃ₜ X, h '' Uᶜ ⊆ U) →
    Nonempty (X ≃ₜ PseudoArcConstruction.Space)

/-- Planar dendroid whose accessible points are its totally disconnected endpoint set
[pearl-2007-open-problems-ii, Ch. 30 (Bellamy), Problem 12, p. 260; Type A (ZFC)]. Does there exist
a planar dendroid `M ⊆ ℝ²` whose accessible points are precisely its endpoints and whose set of
endpoints is totally disconnected? -/
def BellamyPlanarDendroidAccessibleEqualsTotallyDisconnectedEndpoints : Prop :=
  ∃ M : Set (ℝ × ℝ), IsDendroid ↥M ∧
    (∀ x : ↥M, IsEndpointInDendroid x ↔
      ∃ e : unitInterval → ℝ × ℝ, IsEmbedding e ∧ e 1 = x.val ∧
        ∀ t : unitInterval, t ≠ 1 → e t ∉ M) ∧
    TotallyDisconnectedSpace ↥{x : ↥M | IsEndpointInDendroid x}

/-- Dense embedding of widely connected separable metric spaces into indecomposable continua
[pearl-2007-open-problems-ii, Ch. 30 (Bellamy), Conjecture 13, p. 261; Type A (ZFC)]. Can every
nondegenerate widely connected separable metrizable space be densely embedded into a metric
indecomposable continuum? -/
def BellamyWidelyConnectedSeparableMetricEmbedsIndecomposable : Prop :=
  ∀ (W : Type) [TopologicalSpace W], Nontrivial W → SeparableSpace W → MetrizableSpace W →
    ConnectedSpace W →
    (∀ C : Set W, IsConnected C → C.Nontrivial → Dense C) →
    ∃ (X : Type) (_ : TopologicalSpace X) (e : W → X),
      IsMetricContinuum X ∧ IsIndecomposableContinuum X ∧ IsEmbedding e ∧ Dense (range e)

/-- Stone–Čech compactification of a widely connected normal space [pearl-2007-open-problems-ii,
Ch. 30 (Bellamy), Problem 14, p. 261; Type A (ZFC)]. Is the Stone–Čech compactification `βW` of
every nondegenerate normal `T₁` widely connected space an indecomposable continuum? -/
def BellamyStoneCechWidelyConnectedIsIndecomposable : Prop :=
  ∀ (W : Type) [TopologicalSpace W], Nontrivial W → NormalSpace W → T1Space W →
    ConnectedSpace W →
    (∀ C : Set W, IsConnected C → C.Nontrivial → Dense C) →
    IsIndecomposableContinuum (StoneCech W)

/-- Widely connected spaces of arbitrarily large cardinality [pearl-2007-open-problems-ii, Ch. 30
(Bellamy), Problem 15, p. 261; Type A (ZFC)]. Do there exist Tychonoff widely connected spaces of
arbitrarily large cardinality? -/
def BellamyWidelyConnectedArbitrarilyLargeCard : Prop :=
  ∀ κ : Cardinal.{0}, ∃ (W : Type) (_ : TopologicalSpace W),
    T35Space W ∧ Nontrivial W ∧ ConnectedSpace W ∧ κ ≤ #W ∧
    ∀ C : Set W, IsConnected C → C.Nontrivial → Dense C

/-- De Groot's conjecture on finite-dimensional absolute suspensions [pearl-2007-open-problems-ii,
Ch. 30 (Bellamy), Conjecture 16, p. 261; Type A (ZFC)]. Is every finite-dimensional metric continuum
that is an absolute suspension homeomorphic to a sphere `S^n`? -/
def DeGrootFiniteDimAbsoluteSuspensionIsSphere : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → (∃ d : ℕ, CoveringDimLe d X) →
    (∀ p q : X, p ≠ q → ∃ (Y : Type) (_ : TopologicalSpace Y) (f : Y × unitInterval → X),
      CompactSpace Y ∧ T2Space Y ∧ Continuous f ∧ Surjective f ∧
      (∀ y, f (y, 0) = p ∧ f (y, 1) = q) ∧
      (∀ y t, t ≠ 0 → t ≠ 1 → f (y, t) ≠ p ∧ f (y, t) ≠ q) ∧
      ∀ y₁ y₂ t₁ t₂, t₁ ≠ 0 → t₁ ≠ 1 → t₂ ≠ 0 → t₂ ≠ 1 →
        f (y₁, t₁) = f (y₂, t₂) → y₁ = y₂ ∧ t₁ = t₂) →
    ∃ n : ℕ, 1 ≤ n ∧ Nonempty (X ≃ₜ OnePoint (Fin n → ℝ))

/-- Lysko's conjecture on the suspension of an absolute suspension [pearl-2007-open-problems-ii,
Ch. 30 (Bellamy), Conjecture 17, p. 261; Type A (ZFC)]. Is the suspension of an absolute suspension
always an absolute suspension? -/
def LyskoSuspensionOfAbsoluteSuspension : Prop :=
  ∀ (X S : Type) [TopologicalSpace X] [TopologicalSpace S],
    IsMetricContinuum X → IsMetricContinuum S →
    (∀ p q : X, p ≠ q → ∃ (Y : Type) (_ : TopologicalSpace Y) (f : Y × unitInterval → X),
      CompactSpace Y ∧ T2Space Y ∧ Continuous f ∧ Surjective f ∧
      (∀ y, f (y, 0) = p ∧ f (y, 1) = q) ∧
      (∀ y t, t ≠ 0 → t ≠ 1 → f (y, t) ≠ p ∧ f (y, t) ≠ q) ∧
      ∀ y₁ y₂ t₁ t₂, t₁ ≠ 0 → t₁ ≠ 1 → t₂ ≠ 0 → t₂ ≠ 1 →
        f (y₁, t₁) = f (y₂, t₂) → y₁ = y₂ ∧ t₁ = t₂) →
    (∃ (a b : S) (g : X × unitInterval → S), a ≠ b ∧ Continuous g ∧ Surjective g ∧
      (∀ x, g (x, 0) = a ∧ g (x, 1) = b) ∧
      (∀ x t, t ≠ 0 → t ≠ 1 → g (x, t) ≠ a ∧ g (x, t) ≠ b) ∧
      ∀ x₁ x₂ t₁ t₂, t₁ ≠ 0 → t₁ ≠ 1 → t₂ ≠ 0 → t₂ ≠ 1 →
        g (x₁, t₁) = g (x₂, t₂) → x₁ = x₂ ∧ t₁ = t₂) →
    ∀ p q : S, p ≠ q → ∃ (Z : Type) (_ : TopologicalSpace Z) (f : Z × unitInterval → S),
      CompactSpace Z ∧ T2Space Z ∧ Continuous f ∧ Surjective f ∧
      (∀ z, f (z, 0) = p ∧ f (z, 1) = q) ∧
      (∀ z t, t ≠ 0 → t ≠ 1 → f (z, t) ≠ p ∧ f (z, t) ≠ q) ∧
      ∀ z₁ z₂ t₁ t₂, t₁ ≠ 0 → t₁ ≠ 1 → t₂ ≠ 0 → t₂ ≠ 1 →
        f (z₁, t₁) = f (z₂, t₂) → z₁ = z₂ ∧ t₁ = t₂

/-- Wilson's problem on non-metric uniquely arcwise connected homogeneous continua
[pearl-2007-open-problems-ii, Ch. 30 (Bellamy), Problem 18, p. 261; Type A (ZFC)]. Does there exist
a uniquely arcwise connected homogeneous compact Hausdorff continuum? -/
def WilsonUniquelyArcwiseConnectedHomogeneousContinuum : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsContinuum X ∧ IsHomogeneousSpace X ∧ ArcConnectedSpace X ∧
    ∀ x y : X, x ≠ y → ∀ A B : Set X,
      (∃ e : unitInterval ≃ₜ ↥A, (e 0).val = x ∧ (e 1).val = y) →
      (∃ e : unitInterval ≃ₜ ↥B, (e 0).val = x ∧ (e 1).val = y) → A = B

/-- Lum's problem on small simple closed curves in arcwise connected homogeneous continua
[pearl-2007-open-problems-ii, Ch. 30 (Bellamy), Problem 19, p. 261; Type A (ZFC)]. Must every
arcwise connected homogeneous metric continuum not homeomorphic to `S¹` contain simple closed
curves of arbitrarily small diameter? -/
def LumArcwiseConnectedHomogeneousSmallSimpleClosedCurves : Prop :=
  ∀ (X : Type) [MetricSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    ArcConnectedSpace X → ¬ Nonempty (X ≃ₜ Circle) →
    ∀ ε : ℝ, 0 < ε → ∃ e : Circle → X, IsEmbedding e ∧ ∀ z₁ z₂ : Circle, dist (e z₁) (e z₂) < ε

/-- Cyclic connectivity of arc components of open sets in arcwise connected homogeneous continua
[pearl-2007-open-problems-ii, Ch. 30 (Bellamy), Conjecture 20, p. 261; Type A (ZFC)]. In a
homogeneous arcwise connected metric continuum `X` not homeomorphic to `S¹`, is every arc component
of every open subset cyclically connected (every two distinct points lie on a simple closed curve
inside the component)? -/
def BellamyHomogeneousArcwiseConnectedOpenArcComponentCyclicallyConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    ArcConnectedSpace X → ¬ Nonempty (X ≃ₜ Circle) →
    ∀ U : Set X, IsOpen U → ∀ x y : X, x ∈ U → y ∈ U → x ≠ y →
      (∃ e : unitInterval → X, IsEmbedding e ∧ e 0 = x ∧ e 1 = y ∧ range e ⊆ U) →
      ∃ c : Circle → X, IsEmbedding c ∧ x ∈ range c ∧ y ∈ range c ∧ range c ⊆ U

/-- Cyclic connectivity of arcwise connected open subsets of arcwise connected homogeneous continua
[pearl-2007-open-problems-ii, Ch. 30 (Bellamy), Problem 21, p. 261; Type A (ZFC)]. In a homogeneous
arcwise connected metric continuum `X` not homeomorphic to `S¹`, is every arcwise connected open
subset cyclically connected? -/
def BellamyHomogeneousArcwiseConnectedOpenSubsetCyclicallyConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    ArcConnectedSpace X → ¬ Nonempty (X ≃ₜ Circle) →
    ∀ U : Set X, IsOpen U → ArcConnectedSpace ↥U →
      ∀ x y : X, x ∈ U → y ∈ U → x ≠ y →
        ∃ c : Circle → X, IsEmbedding c ∧ x ∈ range c ∧ y ∈ range c ∧ range c ⊆ U

/-- Continuity of Jones's set function `T` from `C(X)` to `2^X` [pearl-2007-open-problems-ii,
Ch. 30 (Bellamy), Conjecture 22, p. 261; Type A (ZFC)]. If Jones's set function `T` on a metric
continuum `X` is continuous when restricted to `C(X)`, must `T : 2^X → 2^X` be continuous? -/
def BellamyJonesSetFunctionContinuousOnSubcontinuaImpliesVietoris : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    (∃ Tsub : SubcontinuumHyperspace X → VietorisHyperspace X,
      Continuous Tsub ∧ ∀ K, (Tsub K).val = JonesSetFunction K.val.val) →
    ∃ Tfull : VietorisHyperspace X → VietorisHyperspace X,
      Continuous Tfull ∧ ∀ F, (Tfull F).val = JonesSetFunction F.val

/-- Continuity of Jones's set function `T` on homogeneous curves [pearl-2007-open-problems-ii,
Ch. 30 (Bellamy), Conjecture 23, p. 261; Type A (ZFC)]. Is Jones's set function `T : 2^X → 2^X`
continuous for every homogeneous one-dimensional metric continuum `X`? -/
def NadlerBellamyHomogeneousCurveJonesFunctionContinuous : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    CoveringDimLe 1 X → ¬ CoveringDimLe 0 X →
    ∃ Tfull : VietorisHyperspace X → VietorisHyperspace X,
      Continuous Tfull ∧ ∀ F, (Tfull F).val = JonesSetFunction F.val

/-- Metric continuum with a proper dense open tendril class [pearl-2007-open-problems-ii, Ch. 30
(Bellamy), Problem 24, p. 262; Type A (ZFC)]. Does there exist a metric continuum `X` having a
proper dense open tendril class (equivalence class under being joined by a nowhere dense
subcontinuum)? -/
def BellamyContinuumProperDenseOpenTendrilClass : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (x : X), IsMetricContinuum X ∧
    let C : Set X := {y : X | ∃ W : Set X, IsCompact W ∧ IsConnected W ∧ IsNowhereDense W ∧
      x ∈ W ∧ y ∈ W}
    C ≠ univ ∧ Dense C ∧ IsOpen C

/-- Multiple dense tendril classes forcing indecomposability [pearl-2007-open-problems-ii, Ch. 30
(Bellamy), Problem 25, p. 262; Type A (ZFC)]. If every tendril class of a metric continuum `X` is
dense and `X` has more than one tendril class, must `X` be indecomposable? -/
def BellamyAllTendrilClassesDenseMultipleImpliesIndecomposable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    (∀ x : X, Dense {y : X | ∃ W : Set X, IsCompact W ∧ IsConnected W ∧ IsNowhereDense W ∧
      x ∈ W ∧ y ∈ W}) →
    (∃ x y : X, ∀ W : Set X, IsCompact W → IsConnected W → IsNowhereDense W → ¬ (x ∈ W ∧ y ∈ W)) →
    IsIndecomposableContinuum X

/-- Doyle's problem on infinite thin spaces [pearl-2007-open-problems-ii, Ch. 30 (Bellamy),
Problem 26, p. 262; Type A (ZFC)]. Does there exist an infinite topological space `X` such that
whenever two subsets `A, B ⊆ X` are homeomorphic, some self-homeomorphism of `X` carries `A` onto
`B`? -/
def DoyleInfiniteThinSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧
    ∀ A B : Set X, Nonempty (↥A ≃ₜ ↥B) → ∃ h : X ≃ₜ X, h '' A = B

/-! ### Chapter 31: An Update on the Elusive Fixed-Point Property (C. L. Hagopian) -/

/-- Bing's question (a) on inverse limits of triods fixing endpoints [pearl-2007-open-problems-ii,
Ch. 31 (Hagopian), p. 263; Type A (ZFC)]. Does every inverse limit of simple triods whose bonding
maps fix all three endpoints have the fixed-point property? -/
def BingInverseLimitTriodsFixingEndpointsFpp : Prop :=
  ∀ f : ℕ → SimpleModSpace 3 → SimpleModSpace 3,
    (∀ n, Continuous (f n) ∧
      ∀ x : SimpleModSpace 3, (∃ i : Fin 3, x.val i = 1) → f n x = x) →
    HasFixedPointProperty {x : ℕ → SimpleModSpace 3 // ∀ n, f n (x (n + 1)) = x n}

/-- Bing's question (c) on inverse limits of triods fixing one arm [pearl-2007-open-problems-ii,
Ch. 31 (Hagopian), p. 264; Type A (ZFC)]. Does every inverse limit of simple triods whose bonding
maps fix one arm pointwise have the fixed-point property? -/
def BingInverseLimitTriodsFixingOneArmFpp : Prop :=
  ∀ f : ℕ → SimpleModSpace 3 → SimpleModSpace 3,
    (∀ n, Continuous (f n) ∧
      ∀ x : SimpleModSpace 3, (∀ j : Fin 3, j ≠ 0 → x.val j = 0) → f n x = x) →
    HasFixedPointProperty {x : ℕ → SimpleModSpace 3 // ∀ n, f n (x (n + 1)) = x n}

/-- Fixed-point property for triod-like arc continua [pearl-2007-open-problems-ii, Ch. 31
(Hagopian), Problem 3, p. 264; Type A (ZFC)]. Does every triod-like arc continuum have the
fixed-point property? -/
def HagopianTriodLikeArcContinuumFpp : Prop :=
  ∀ (X : Type) [MetricSpace X], IsSimpleModLike 3 X → IsArcContinuum X → HasFixedPointProperty X

/-- Commuting surjections of a simple triod without a coincidence point
[pearl-2007-open-problems-ii, Ch. 31 (Hagopian), Problem 4, p. 264; Type A (ZFC)]. Do there exist
two commuting continuous surjections of a simple triod onto itself having no coincidence point? -/
def DyerHagopianCommutingSurjectionsTriodNoCoincidence : Prop :=
  ∃ f g : SimpleModSpace 3 → SimpleModSpace 3,
    Continuous f ∧ Surjective f ∧ Continuous g ∧ Surjective g ∧
    (∀ x, f (g x) = g (f x)) ∧ ∀ x, f x ≠ g x

/-- Fixed-point property for fan-like continua [pearl-2007-open-problems-ii, Ch. 31 (Hagopian),
Problem 5, p. 264; Type A (ZFC)]. Does every fan-like metric continuum have the fixed-point
property? -/
def HagopianFanLikeContinuumFpp : Prop :=
  ∀ (X : Type) [MetricSpace X], IsMetricContinuum X →
    (∀ ε : ℝ, 0 < ε → ∃ (F : Type) (_ : TopologicalSpace F) (f : X → F),
      IsFanSpace F ∧ Continuous f ∧ Surjective f ∧
      ∀ y : F, ∀ x₁ x₂ : X, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε) →
    HasFixedPointProperty X

/-- Fixed-point property for weakly chainable tree-like arc continua [pearl-2007-open-problems-ii,
Ch. 31 (Hagopian), Problem 6, p. 264; Type A (ZFC)]. Does every weakly chainable tree-like arc
continuum have the fixed-point property? -/
def MincWeaklyChainableTreeLikeArcContinuumFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsWeaklyChainableContinuum X → IsTreeLikeContinuum X → IsArcContinuum X →
    HasFixedPointProperty X

/-- Tree-like arc continuum admitting a periodic-point-free homeomorphism
[pearl-2007-open-problems-ii, Ch. 31 (Hagopian), Problem 7, p. 264; Type A (ZFC)]. Does there exist
a tree-like arc continuum admitting a self-homeomorphism with no periodic points? -/
def MincTreeLikeArcContinuumPeriodicPointFreeHomeo : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (h : X ≃ₜ X),
    IsTreeLikeContinuum X ∧ IsArcContinuum X ∧
    ∀ n : ℕ, 0 < n → ∀ x : X, (h : X → X)^[n] x ≠ x

/-- Tree-likeness of absolute retracts for hereditarily unicoherent continua
[pearl-2007-open-problems-ii, Ch. 31 (Hagopian), Problem 8, p. 265; Type A (ZFC)]. Is every
absolute retract for the class of hereditarily unicoherent metric continua tree-like? -/
def CharatonikPrajsArForHereditarilyUnicoherentIsTreeLike : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHereditarilyUnicoherent X →
    (∀ (Y : Type) [TopologicalSpace Y] (e : X → Y),
      IsMetricContinuum Y → IsHereditarilyUnicoherent Y → IsEmbedding e →
      ∃ r : Y → X, Continuous r ∧ ∀ x, r (e x) = x) →
    IsTreeLikeContinuum X

/-- Fixed-point property for absolute retracts for hereditarily unicoherent continua
[pearl-2007-open-problems-ii, Ch. 31 (Hagopian), Problem 9, p. 265; Type A (ZFC)]. Does every
absolute retract for the class of hereditarily unicoherent metric continua have the fixed-point
property? -/
def CharatonikPrajsArForHereditarilyUnicoherentFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHereditarilyUnicoherent X →
    (∀ (Y : Type) [TopologicalSpace Y] (e : X → Y),
      IsMetricContinuum Y → IsHereditarilyUnicoherent Y → IsEmbedding e →
      ∃ r : Y → X, Continuous r ∧ ∀ x, r (e x) = x) →
    HasFixedPointProperty X

/-- Fixed-point property for pointwise periodic homeomorphisms of tree-like continua
[pearl-2007-open-problems-ii, Ch. 31 (Hagopian), Problem 10, p. 265; Type A (ZFC)]. Does every
pointwise periodic self-homeomorphism of a tree-like continuum have a fixed point? -/
def FugateMcLeanTreeLikePointwisePeriodicHomeoFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsTreeLikeContinuum X →
    ∀ h : X ≃ₜ X, (∀ x : X, ∃ n : ℕ, 0 < n ∧ (h : X → X)^[n] x = x) →
      ∃ x : X, h x = x

/-- Bell's cut-disk fixed-point problem [pearl-2007-open-problems-ii, Ch. 31 (Hagopian),
Problem 13, p. 267; Type A (ZFC)]. Does every cut disk (a nonseparating indecomposable plane
continuum obtained by deleting a dense simply connected open canal from a closed 2-disk) have the
fixed-point property? -/
def BellCutDiskFpp : Prop :=
  let D : Set (ℝ × ℝ) := {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 1}
  ∀ K : Set (ℝ × ℝ), K ⊆ D → IsNonseparatingPlaneContinuum K → IsIndecomposableContinuum ↥K →
    Dense ((Subtype.val : ↥D → ℝ × ℝ) ⁻¹' (D \ K)) → IsConnected (D \ K) →
    (∀ γ : Circle → ↥(D \ K), Continuous γ →
      ∃ H : Circle × unitInterval → ↥(D \ K), Continuous H ∧
        (∀ z, H (z, 0) = γ z) ∧ ∀ z₁ z₂, H (z₁, 1) = H (z₂, 1)) →
    HasFixedPointProperty ↥K

/-- Garrett's iterated almost continuous retract problem [pearl-2007-open-problems-ii, Ch. 31
(Hagopian), Problem 14, p. 267; Type A (ZFC)]. If a metric continuum `Y` is an almost continuous
retract of a closed 2-disk and a metric continuum `Z` is an almost continuous retract of `Y`, must
`Z` have the fixed-point property? -/
def GarrettIteratedAlmostContinuousRetractOfDiskFpp : Prop :=
  ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z],
    IsMetricContinuum Y → IsMetricContinuum Z →
    (∃ (e₁ : Y → unitInterval × unitInterval) (r₁ : unitInterval × unitInterval → Y),
      IsEmbedding e₁ ∧ IsAlmostContinuous (e₁ ∘ r₁) ∧ ∀ y, r₁ (e₁ y) = y) →
    (∃ (e₂ : Z → Y) (r₂ : Y → Z),
      IsEmbedding e₂ ∧ IsAlmostContinuous (e₂ ∘ r₂) ∧ ∀ z, r₂ (e₂ z) = z) →
    HasFixedPointProperty Z

/-- Plane continua of type lambda with nonseparating FPP tranches [pearl-2007-open-problems-ii,
Ch. 31 (Hagopian), Problem 15, p. 268; Type A (ZFC)]. Must a plane continuum `M` of type lambda
have the fixed-point property if none of its tranches separates the plane and every tranche has
the fixed-point property? -/
def HagopianPlaneTypeLambdaNonseparatingTranchesFpp : Prop :=
  ∀ M : Set (ℝ × ℝ), IsMetricContinuum ↥M →
    (∃ a b : ↥M, ∀ K : Set ↥M, IsCompact K → IsConnected K → a ∈ K → b ∈ K → K = univ) →
    (∀ I : Set ↥M, IsCompact I → IsConnected I → IsIndecomposableContinuum ↥I → interior I = ∅) →
    (∀ φ : ↥M → unitInterval, IsMonotoneMap φ → (∀ t, interior (φ ⁻¹' {t}) = ∅) →
      (∀ t : unitInterval, IsConnected (((Subtype.val : ↥M → ℝ × ℝ) '' (φ ⁻¹' {t}))ᶜ) ∧
        HasFixedPointProperty ↥(φ ⁻¹' {t})) →
      HasFixedPointProperty ↥M)

/-- Plane continua of type lambda with continuous decomposition into FPP tranches
[pearl-2007-open-problems-ii, Ch. 31 (Hagopian), Problem 16, p. 268; Type A (ZFC)]. Must a plane
continuum `M` of type lambda have the fixed-point property if its tranche decomposition is
continuous (open projection onto `[0, 1]`) and every tranche has the fixed-point property? -/
def HagopianPlaneTypeLambdaContinuousDecompositionFpp : Prop :=
  ∀ M : Set (ℝ × ℝ), IsMetricContinuum ↥M →
    (∃ a b : ↥M, ∀ K : Set ↥M, IsCompact K → IsConnected K → a ∈ K → b ∈ K → K = univ) →
    (∀ I : Set ↥M, IsCompact I → IsConnected I → IsIndecomposableContinuum ↥I → interior I = ∅) →
    (∀ φ : ↥M → unitInterval, IsMonotoneMap φ → IsOpenMap φ → (∀ t, interior (φ ⁻¹' {t}) = ∅) →
      (∀ t : unitInterval, HasFixedPointProperty ↥(φ ⁻¹' {t})) →
      HasFixedPointProperty ↥M)

/-- Fixed-point property for arcwise connected disk-like continua [pearl-2007-open-problems-ii,
Ch. 31 (Hagopian), Problem 18, p. 269; Type A (ZFC)]. Does every arcwise connected disk-like
continuum have the fixed-point property? -/
def HagopianArcwiseConnectedDiskLikeFpp : Prop :=
  ∀ (X : Type) [MetricSpace X], IsDiskLikeContinuum X → ArcConnectedSpace X →
    HasFixedPointProperty X

/-- Fixed-point property for disk-like products of two continua [pearl-2007-open-problems-ii,
Ch. 31 (Hagopian), Problem 19, p. 269; Type A (ZFC)]. Does every disk-like product of two
nondegenerate metric continua have the fixed-point property? -/
def HagopianDiskLikeProductTwoContinuaFpp : Prop :=
  ∀ (X Y : Type) [MetricSpace X] [MetricSpace Y],
    IsMetricContinuum X → IsMetricContinuum Y → IsDiskLikeContinuum (X × Y) →
    HasFixedPointProperty (X × Y)

/-- Continua whose subcontinuum hyperspace `ε`-maps into the plane [pearl-2007-open-problems-ii,
Ch. 31 (Hagopian), Problem 20, p. 269; Type A (ZFC)]. If `X` is a metric continuum such that `C(X)`
admits an `ε`-map into `ℝ²` for every `ε > 0`, must `X` be arc-like or circle-like? -/
def HagopianHyperspacePlaneLikeImpliesArcOrCircleLike : Prop :=
  ∀ (X : Type) [MetricSpace X], IsMetricContinuum X →
    (∀ (H : Type) [MetricSpace H], Nonempty (H ≃ₜ SubcontinuumHyperspace X) →
      ∀ ε : ℝ, 0 < ε → ∃ f : H → ℝ × ℝ, Continuous f ∧
        ∀ y : ℝ × ℝ, ∀ a b : H, f a = y → f b = y → dist a b < ε) →
    IsChainableContinuum X ∨ IsCircleLikeContinuum X

/-- Deformation fixed-point property for disk-like continua [pearl-2007-open-problems-ii, Ch. 31
(Hagopian), Problem 21, p. 270; Type A (ZFC)]. Does every disk-like continuum have the fixed-point
property for deformations? -/
def HagopianDiskLikeDeformationFpp : Prop :=
  ∀ (X : Type) [MetricSpace X], IsDiskLikeContinuum X → HasDeformationFPP X

/-- Deformation fixed-point property for hereditarily decomposable continua without circles
[pearl-2007-open-problems-ii, Ch. 31 (Hagopian), Problem 22, p. 270; Type A (ZFC)]. Does every
hereditarily decomposable metric continuum containing no simple closed curve have the fixed-point
property for deformations? -/
def HagopianHereditarilyDecomposableNoCircleDeformationFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHereditarilyDecomposable X →
    (¬ ∃ e : Circle → X, IsEmbedding e) → HasDeformationFPP X

/-- Mańka's union problem for 1-dimensional plane continua with FPP [pearl-2007-open-problems-ii,
Ch. 31 (Hagopian), Problem 23, p. 271; Type A (ZFC)]. If `X` and `Y` are 1-dimensional plane
continua with the fixed-point property whose intersection `X ∩ Y` is arcwise connected (and
nonempty), must `X ∪ Y` have the fixed-point property? -/
def MankaOneDimPlaneContinuaArcwiseConnectedIntersectionFpp : Prop :=
  ∀ X Y : Set (ℝ × ℝ), IsMetricContinuum ↥X → IsMetricContinuum ↥Y →
    CoveringDimLe 1 ↥X → CoveringDimLe 1 ↥Y →
    HasFixedPointProperty ↥X → HasFixedPointProperty ↥Y →
    (X ∩ Y).Nonempty → ArcConnectedSpace ↥(X ∩ Y) →
    HasFixedPointProperty ↥(X ∪ Y)

/-- Product of a tree-like continuum with FPP and `[0, 1]` [pearl-2007-open-problems-ii, Ch. 31
(Hagopian), Problem 24, p. 272; Type A (ZFC)]. If a tree-like continuum `M` has the fixed-point
property, must `M × [0, 1]` have the fixed-point property? -/
def HagopianTreeLikeFppProductArcFpp : Prop :=
  ∀ (M : Type) [TopologicalSpace M], IsTreeLikeContinuum M → HasFixedPointProperty M →
    HasFixedPointProperty (M × unitInterval)

/-- Product of a uniquely arcwise connected continuum with FPP and `[0, 1]`
[pearl-2007-open-problems-ii, Ch. 31 (Hagopian), Problem 25, p. 272; Type A (ZFC)]. If a uniquely
arcwise connected continuum `M` has the fixed-point property, must `M × [0, 1]` have the
fixed-point property? -/
def HagopianUniquelyArcwiseConnectedFppProductArcFpp : Prop :=
  ∀ (M : Type) [TopologicalSpace M], IsUniquelyArcwiseConnected M → HasFixedPointProperty M →
    HasFixedPointProperty (M × unitInterval)

/-- Product of a uniquely arcwise connected plane continuum and `[0, 1]`
[pearl-2007-open-problems-ii, Ch. 31 (Hagopian), Problem 26, p. 272; Type A (ZFC)]. Must the
product of every uniquely arcwise connected plane continuum and `[0, 1]` have the fixed-point
property? -/
def HagopianUniquelyArcwiseConnectedPlaneProductArcFpp : Prop :=
  ∀ M : Set (ℝ × ℝ), IsUniquelyArcwiseConnected ↥M → HasFixedPointProperty (↥M × unitInterval)

/-- Product of a simply connected plane continuum and `[0, 1]` [pearl-2007-open-problems-ii,
Ch. 31 (Hagopian), Problem 27, p. 272; Type A (ZFC)]. Must the product of every simply connected
plane continuum and `[0, 1]` have the fixed-point property? -/
def HagopianSimplyConnectedPlaneProductArcFpp : Prop :=
  ∀ M : Set (ℝ × ℝ), IsSimplyConnectedContinuum ↥M → HasFixedPointProperty (↥M × unitInterval)

/-- Fixed-point property for homeomorphisms of 2-dimensional contractible continua
[pearl-2007-open-problems-ii, Ch. 31 (Hagopian), Problem 28, p. 273; Type A (ZFC)]. Must every
self-homeomorphism of a 2-dimensional contractible metric continuum have a fixed point? -/
def LyskoMankaTwoDimContractibleHomeoFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsContractibleSpace X →
    CoveringDimLe 2 X → HasFixedPointPropertyForHomeos X

/-- Fixed-point property for cones over arc continua [pearl-2007-open-problems-ii, Ch. 31
(Hagopian), Problem 29, p. 273; Type A (ZFC)]. Must the cone over every arc continuum have the
fixed-point property? -/
def BellamyConeOverArcContinuumFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsArcContinuum X → HasFixedPointProperty (ConeSpace X)

/-- Fixed-point property for cones over uniquely arcwise connected plane continua
[pearl-2007-open-problems-ii, Ch. 31 (Hagopian), Problem 31, p. 273; Type A (ZFC)]. Must the cone
over every uniquely arcwise connected plane continuum have the fixed-point property? -/
def HagopianConeOverUniquelyArcwiseConnectedPlaneFpp : Prop :=
  ∀ M : Set (ℝ × ℝ), IsUniquelyArcwiseConnected ↥M → HasFixedPointProperty (ConeSpace ↥M)

/-- Fixed-point property for cones over simply connected plane continua
[pearl-2007-open-problems-ii, Ch. 31 (Hagopian), Problem 32, p. 273; Type A (ZFC)]. Must the cone
over every simply connected plane continuum have the fixed-point property? -/
def HagopianConeOverSimplyConnectedPlaneFpp : Prop :=
  ∀ M : Set (ℝ × ℝ), IsSimplyConnectedContinuum ↥M → HasFixedPointProperty (ConeSpace ↥M)

/-! ### Chapter 32: Hyperspaces of Continua (A. Illanes) -/

/-- Diameter as a Whitney map characterizing the arc [pearl-2007-open-problems-ii, Ch. 32
(Illanes), Problem 1, p. 279; Type A (ZFC)]. Is `[0, 1]` the only metric continuum admitting a
compatible metric for which `diam : C(X) → ℝ` is a Whitney map? -/
def IllanesDiameterWhitneyMapImpliesArc : Prop :=
  ∀ (X : Type) [MetricSpace X], IsMetricContinuum X →
    IsWhitneyMapOnSubcontinua (fun K : SubcontinuumHyperspace X => Metric.diam K.val.val) →
    Nonempty (X ≃ₜ unitInterval)

/-- Open diameter map on spheres of dimension `n ≥ 2` [pearl-2007-open-problems-ii, Ch. 32
(Illanes), Problem 3, p. 280; Type A (ZFC)]. For every `n ≥ 2`, does the `n`-sphere `S^n` admit a
compatible metric for which `diam : 2^(S^n) → [0, diam(S^n)]` is an open map? -/
def CharatonikSamulewiczSphereOpenDiameterMap : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∃ (Y : Type) (_ : MetricSpace Y),
    Nonempty (Y ≃ₜ OnePoint (Fin n → ℝ)) ∧
    IsOpenMap (fun F : VietorisHyperspace Y =>
      (⟨Metric.diam F.val, ⟨F, rfl⟩⟩ :
        ↥(range (fun G : VietorisHyperspace Y => Metric.diam G.val))))

/-- Open diameter map on dendrites [pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 4,
p. 280; Type A (ZFC)]. Does every dendrite admit a compatible metric for which the diameter map on
`2^X` onto `[0, diam(X)]` is open? -/
def CharatonikSamulewiczDendriteOpenDiameterMap : Prop :=
  ∀ (X : Type) [TopologicalSpace X], DendriteSpace X →
    ∃ (Y : Type) (_ : MetricSpace Y), Nonempty (Y ≃ₜ X) ∧
      IsOpenMap (fun F : VietorisHyperspace Y =>
        (⟨Metric.diam F.val, ⟨F, rfl⟩⟩ :
          ↥(range (fun G : VietorisHyperspace Y => Metric.diam G.val))))

/-- `n`-fold hyperspaces of the circle as cones [pearl-2007-open-problems-ii, Ch. 32 (Illanes),
Problem 5, p. 280; Type A (ZFC)]. Is `C_n(S¹)` homeomorphic to a cone over a compact metrizable
space for some `n ≥ 3`? -/
def IllanesNFoldHyperspaceCircleIsCone : Prop :=
  ∃ (n : ℕ) (Z : Type) (_ : TopologicalSpace Z), 3 ≤ n ∧
    CompactSpace Z ∧ MetrizableSpace Z ∧ Nonempty Z ∧
    Nonempty (NFoldHyperspace Circle n ≃ₜ ConeSpace Z)

/-- Finite graphs whose `n`-fold hyperspace is a cone or product [pearl-2007-open-problems-ii,
Ch. 32 (Illanes), Problem 6, p. 281; Type A (ZFC)]. Does there exist a finite graph `X` not
homeomorphic to `[0, 1]`, `S¹`, or any simple `m`-od such that `C_n(X)` is homeomorphic to a cone
or to a product of two nondegenerate continua for some `n ≥ 2`? -/
def IllanesGraphNFoldHyperspaceConeOrProduct : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ), 2 ≤ n ∧ IsFiniteGraphSpace X ∧
    ¬ Nonempty (X ≃ₜ unitInterval) ∧ ¬ Nonempty (X ≃ₜ Circle) ∧
    (∀ m : ℕ, 3 ≤ m → ¬ Nonempty (X ≃ₜ SimpleModSpace m)) ∧
    ((∃ (Z : Type) (_ : TopologicalSpace Z),
      CompactSpace Z ∧ MetrizableSpace Z ∧ Nonempty Z ∧
      Nonempty (NFoldHyperspace X n ≃ₜ ConeSpace Z)) ∨
    (∃ (A B : Type) (_ : TopologicalSpace A) (_ : TopologicalSpace B),
      IsMetricContinuum A ∧ IsMetricContinuum B ∧ Nonempty (NFoldHyperspace X n ≃ₜ A × B)))

/-- Hereditarily decomposable continua with conical `n`-fold hyperspaces
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 7, p. 281; Type A (ZFC)]. Does there exist
a hereditarily decomposable metric continuum `X` not homeomorphic to `[0, 1]`, `S¹`, or a simple
`m`-od such that `C_n(X)` is homeomorphic to the cone over a finite-dimensional continuum for some
`n ≥ 2`? -/
def IllanesHereditarilyDecomposableNFoldHyperspaceCone : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ), 2 ≤ n ∧
    IsMetricContinuum X ∧ IsHereditarilyDecomposable X ∧
    ¬ Nonempty (X ≃ₜ unitInterval) ∧ ¬ Nonempty (X ≃ₜ Circle) ∧
    (∀ m : ℕ, 3 ≤ m → ¬ Nonempty (X ≃ₜ SimpleModSpace m)) ∧
    ∃ (Z : Type) (_ : TopologicalSpace Z) (d : ℕ),
      IsMetricContinuum Z ∧ CoveringDimLe d Z ∧ Nonempty (NFoldHyperspace X n ≃ₜ ConeSpace Z)

/-- Indecomposable continua with conical `n`-fold hyperspaces [pearl-2007-open-problems-ii,
Ch. 32 (Illanes), Problem 8, p. 281; Type A (ZFC)]. Does there exist an indecomposable metric
continuum `X` such that `C_n(X)` is homeomorphic to the cone over a finite-dimensional continuum
for some `n ≥ 2`? -/
def IllanesIndecomposableNFoldHyperspaceCone : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ), 2 ≤ n ∧
    IsMetricContinuum X ∧ IsIndecomposableContinuum X ∧
    ∃ (Z : Type) (_ : TopologicalSpace Z) (d : ℕ),
      IsMetricContinuum Z ∧ CoveringDimLe d Z ∧ Nonempty (NFoldHyperspace X n ≃ₜ ConeSpace Z)

/-- Non-arc continua whose `n`-fold hyperspace is a finite-dimensional product
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 9, p. 281; Type A (ZFC)]. Does there exist
a metric continuum `X` not homeomorphic to `[0, 1]` and an integer `n ≥ 2` such that `C_n(X)` is
homeomorphic to the product of two finite-dimensional metric continua? -/
def IllanesNonArcNFoldHyperspaceProduct : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ), 2 ≤ n ∧
    IsMetricContinuum X ∧ ¬ Nonempty (X ≃ₜ unitInterval) ∧
    ∃ (A B : Type) (_ : TopologicalSpace A) (_ : TopologicalSpace B) (d₁ d₂ : ℕ),
      IsMetricContinuum A ∧ CoveringDimLe d₁ A ∧ IsMetricContinuum B ∧ CoveringDimLe d₂ B ∧
      Nonempty (NFoldHyperspace X n ≃ₜ A × B)

/-- Castañeda's problem on `F_3(X)` of finite graphs as products [pearl-2007-open-problems-ii,
Ch. 32 (Illanes), Problem 10, p. 281; Type A (ZFC)]. Is `[0, 1]` the only finite graph `X` such
that `F_3(X)` is homeomorphic to the product of two nondegenerate metric continua? -/
def CastanedaThirdSymmetricProductGraphProductIsArc : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsFiniteGraphSpace X →
    (∃ (A B : Type) (_ : TopologicalSpace A) (_ : TopologicalSpace B),
      IsMetricContinuum A ∧ IsMetricContinuum B ∧ Nonempty (SymmetricProductSpace X 3 ≃ₜ A × B)) →
    Nonempty (X ≃ₜ unitInterval)

/-- Higher symmetric products `F_n(X)` (`n ≥ 4`) of finite graphs as products
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 11, p. 281; Type A (ZFC)]. Do there exist
a finite graph `X` and an integer `n ≥ 4` such that `F_n(X)` is homeomorphic to a product of two
nondegenerate metric continua? -/
def IllanesHigherSymmetricProductGraphIsProduct : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ), 4 ≤ n ∧ IsFiniteGraphSpace X ∧
    ∃ (A B : Type) (_ : TopologicalSpace A) (_ : TopologicalSpace B),
      IsMetricContinuum A ∧ IsMetricContinuum B ∧ Nonempty (SymmetricProductSpace X n ≃ₜ A × B)

/-- Higher symmetric products `F_n(X)` (`n ≥ 3`) of finite graphs as cones
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 12, p. 281; Type A (ZFC)]. Are `[0, 1]`
and the simple `m`-ods the only finite graphs `X` for which `F_n(X)` (`n ≥ 3`) is homeomorphic to
the cone over a metric continuum? -/
def IllanesHigherSymmetricProductGraphIsCone : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (n : ℕ), 3 ≤ n → IsFiniteGraphSpace X →
    (∃ (Y : Type) (_ : TopologicalSpace Y),
      IsMetricContinuum Y ∧ Nonempty (SymmetricProductSpace X n ≃ₜ ConeSpace Y)) →
    Nonempty (X ≃ₜ unitInterval) ∨ ∃ m : ℕ, 3 ≤ m ∧ Nonempty (X ≃ₜ SimpleModSpace m)

/-- Non-conical continua with conical symmetric products [pearl-2007-open-problems-ii, Ch. 32
(Illanes), Problem 13, p. 281; Type A (ZFC)]. Does there exist a metric continuum `X` not
homeomorphic to a cone over a compactum such that `F_n(X)` is homeomorphic to the cone over a
finite-dimensional continuum for some `n ≥ 2`? -/
def IllanesNonConeSymmetricProductIsCone : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ), 2 ≤ n ∧ IsMetricContinuum X ∧
    (∀ (K : Type) [TopologicalSpace K], CompactSpace K → MetrizableSpace K → Nonempty K →
      ¬ Nonempty (X ≃ₜ ConeSpace K)) ∧
    ∃ (Z : Type) (_ : TopologicalSpace Z) (d : ℕ),
      IsMetricContinuum Z ∧ CoveringDimLe d Z ∧ Nonempty (SymmetricProductSpace X n ≃ₜ ConeSpace Z)

/-- Non-tree dendrite admitting an open mean [pearl-2007-open-problems-ii, Ch. 32 (Illanes),
Problem 16, p. 282; Type A (ZFC)]. Does there exist a dendrite `X` that is not a finite tree yet
admits an open mean `m : F_2(X) → X`? -/
def IllanesNonTreeDendriteOpenMean : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), DendriteSpace X ∧ ¬ IsFiniteTreeSpace X ∧
    ∃ m : SymmetricProductSpace X 2 → X, Continuous m ∧ IsOpenMap m ∧
      ∀ (x : X) (F : SymmetricProductSpace X 2), F.val.val = {x} → m F = x

/-- Continuum admitting a mean but no confluent mean [pearl-2007-open-problems-ii, Ch. 32
(Illanes), Problem 17, p. 282; Type A (ZFC)]. Does there exist a metric continuum `X` that admits
a mean yet admits no confluent mean `m : F_2(X) → X`? -/
def IllanesMeanWithoutConfluentMean : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsMetricContinuum X ∧ HasMean X ∧
    ∀ m : SymmetricProductSpace X 2 → X,
      (∀ (x : X) (F : SymmetricProductSpace X 2), F.val.val = {x} → m F = x) →
      ¬ IsConfluentMap m

/-- Fixed-point property for symmetric products of circle-like continua with FPP
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 19, p. 282; Type A (ZFC)]. Does `F_n(X)`
have the fixed-point property for every circle-like continuum `X` with the fixed-point property
and every `n ≥ 2`? -/
def NadlerCircleLikeFppSymmetricProductFpp : Prop :=
  ∀ (X : Type) [MetricSpace X], IsCircleLikeContinuum X → HasFixedPointProperty X →
    ∀ n : ℕ, 2 ≤ n → HasFixedPointProperty (SymmetricProductSpace X n)

/-- Fixed-point property for symmetric products of hereditarily indecomposable continua with FPP
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 20, p. 283; Type A (ZFC)]. Does `F_n(X)`
(`n ≥ 2`) have the fixed-point property whenever `X` is a hereditarily indecomposable metric
continuum with the fixed-point property? -/
def NadlerHereditarilyIndecomposableFppSymmetricProductFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHereditarilyIndecomposable X →
    HasFixedPointProperty X → ∀ n : ℕ, 2 ≤ n → HasFixedPointProperty (SymmetricProductSpace X n)

/-- 1-dimensional continuum with FPP whose symmetric product fails FPP [pearl-2007-open-problems-ii,
Ch. 32 (Illanes), Problem 21, p. 283; Type A (ZFC)]. Does there exist a 1-dimensional metric
continuum `X` with the fixed-point property such that `F_n(X)` lacks the fixed-point property for
some `n ≥ 2`? -/
def NadlerOneDimContinuumFppSymmetricProductFailsFpp : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ), 2 ≤ n ∧
    IsMetricContinuum X ∧ CoveringDimLe 1 X ∧ HasFixedPointProperty X ∧
    ¬ HasFixedPointProperty (SymmetricProductSpace X n)

/-- Fixed-point property for symmetric products of tree-like continua with FPP
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 22, p. 283; Type A (ZFC)]. If a tree-like
continuum `X` has the fixed-point property, must `F_n(X)` have the fixed-point property for every
`n ≥ 1`? -/
def NadlerTreeLikeFppSymmetricProductFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsTreeLikeContinuum X → HasFixedPointProperty X →
    ∀ n : ℕ, 1 ≤ n → HasFixedPointProperty (SymmetricProductSpace X n)

/-- Non-uniformity of FPP across symmetric products `F_n(X)` [pearl-2007-open-problems-ii, Ch. 32
(Illanes), Problem 23, p. 283; Type A (ZFC)]. Does there exist a metric continuum `X` such that
`F_n(X)` has the fixed-point property for some `n ≥ 2` while `F_m(X)` lacks it for some `m ≥ 1`? -/
def NadlerSymmetricProductFppNonUniformInN : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n m : ℕ), 2 ≤ n ∧ 1 ≤ m ∧ IsMetricContinuum X ∧
    HasFixedPointProperty (SymmetricProductSpace X n) ∧
    ¬ HasFixedPointProperty (SymmetricProductSpace X m)

/-- Continuum where `X` and `F_2(X)` have FPP while `F_3(X)` fails FPP
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 24, p. 283; Type A (ZFC)]. Does there exist
a metric continuum `X` such that `X` and `F_2(X)` have the fixed-point property while `F_3(X)`
lacks it? -/
def NadlerF2FppButF3FailsFpp : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsMetricContinuum X ∧
    HasFixedPointProperty X ∧ HasFixedPointProperty (SymmetricProductSpace X 2) ∧
    ¬ HasFixedPointProperty (SymmetricProductSpace X 3)

/-- FPP of `C(X)` implying FPP of `C_n(X)` [pearl-2007-open-problems-ii, Ch. 32 (Illanes),
Problem 25, p. 283; Type A (ZFC)]. If `C(X)` has the fixed-point property for a metric continuum
`X`, must `C_n(X)` have the fixed-point property for every `n ≥ 1`? -/
def NadlerSubcontinuaFppImpliesNFoldHyperspaceFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    HasFixedPointProperty (SubcontinuumHyperspace X) →
    ∀ n : ℕ, 1 ≤ n → HasFixedPointProperty (NFoldHyperspace X n)

/-- FPP of all `F_n(X)` implying FPP of all `C_n(X)` [pearl-2007-open-problems-ii, Ch. 32
(Illanes), Problem 26, p. 283; Type A (ZFC)]. If `F_n(X)` has the fixed-point property for every
`n ≥ 1`, must `C_n(X)` have the fixed-point property for every `n ≥ 1`? -/
def NadlerAllSymmetricProductsFppImpliesNFoldHyperspaceFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    (∀ n : ℕ, 1 ≤ n → HasFixedPointProperty (SymmetricProductSpace X n)) →
    ∀ n : ℕ, 1 ≤ n → HasFixedPointProperty (NFoldHyperspace X n)

/-- FPP of all `F_n(X)` implying FPP of `2^X` [pearl-2007-open-problems-ii, Ch. 32 (Illanes),
Problem 28, p. 283; Type A (ZFC)]. If `F_n(X)` has the fixed-point property for every `n ≥ 1`,
must `2^X` have the fixed-point property? -/
def NadlerAllSymmetricProductsFppImpliesVietorisFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    (∀ n : ℕ, 1 ≤ n → HasFixedPointProperty (SymmetricProductSpace X n)) →
    HasFixedPointProperty (VietorisHyperspace X)

/-- Surjection between continua inducing a surjection between subcontinuum hyperspaces
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 30, p. 284; Type A (ZFC)]. Whenever there is
a continuous surjection `X → Y` between metric continua, must there exist a continuous surjection
`C(X) → C(Y)`? -/
def NadlerSurjectionContinuaImpliesSurjectionHyperspaces : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    IsMetricContinuum X → IsMetricContinuum Y →
    (∃ f : X → Y, Continuous f ∧ Surjective f) →
    ∃ g : SubcontinuumHyperspace X → SubcontinuumHyperspace Y, Continuous g ∧ Surjective g

/-- Continuous surjection from `C(X)` onto `C(C(X))` [pearl-2007-open-problems-ii, Ch. 32
(Illanes), Problem 31, p. 284; Type A (ZFC)]. For every metric continuum `X`, does there exist a
continuous surjection from `C(X)` onto `C(C(X))`? -/
def KrzeminskaPrajsSurjectionHyperspaceOntoIteratedHyperspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    ∃ f : SubcontinuumHyperspace X → SubcontinuumHyperspace (SubcontinuumHyperspace X),
      Continuous f ∧ Surjective f

/-- Hereditarily unicoherent continuum whose second symmetric product is not unicoherent
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 33, p. 284; Type A (ZFC)]. Does there exist
a hereditarily unicoherent metric continuum `X` whose second symmetric product `F_2(X)` is not
unicoherent? -/
def CastanedaHereditarilyUnicoherentNonUnicoherentF2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsMetricContinuum X ∧ IsHereditarilyUnicoherent X ∧
    ¬ IsUnicoherent (SymmetricProductSpace X 2)

/-- Lambda-dendroid whose second symmetric product is not unicoherent
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 34, p. 284; Type A (ZFC)]. Does there
exist a hereditarily unicoherent, hereditarily decomposable metric continuum `X` whose second
symmetric product `F_2(X)` is not unicoherent? -/
def CharatonikLambdaDendroidNonUnicoherentF2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsMetricContinuum X ∧ IsHereditarilyUnicoherent X ∧ IsHereditarilyDecomposable X ∧
    ¬ IsUnicoherent (SymmetricProductSpace X 2)

/-- Planar neighborhood of the top point `X` in `C(X)` [pearl-2007-open-problems-ii, Ch. 32
(Illanes), Problem 35, p. 284; Type A (ZFC)]. If the point `X ∈ C(X)` has a neighborhood in `C(X)`
embeddable in `ℝ²`, must `X` have a neighborhood in `C(X)` homeomorphic to `[0, 1]²`? -/
def LopezPlanarNeighborhoodOfTopInHyperspaceIsTwoCell : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    ∀ top : SubcontinuumHyperspace X, top.val.val = univ →
      (∃ D : Set (SubcontinuumHyperspace X), top ∈ interior D ∧ IsPlanarSpace ↥D) →
      ∃ E : Set (SubcontinuumHyperspace X),
        top ∈ interior E ∧ Nonempty (↥E ≃ₜ unitInterval × unitInterval)

/-- Locating `m`-cells in `C_n(X)` via pairwise disjoint `r_i`-ods [pearl-2007-open-problems-ii,
Ch. 32 (Illanes), Problem 36, p. 285; Type A (ZFC)]. If `C_n(X)` contains an embedded `m`-cell
`[0, 1]^m`, must there exist pairwise disjoint subcontinua `B_1, …, B_k` (`k ≤ n`) of `X` such that
each `B_i` is an `r_i`-od with `r_1 + … + r_k = m`? -/
def IllanesMCellInNFoldHyperspaceFromDisjointOds : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (n m : ℕ), 1 ≤ n → 1 ≤ m → IsMetricContinuum X →
    (∃ e : (Fin m → unitInterval) → NFoldHyperspace X n, IsEmbedding e) →
    ∃ (k : ℕ) (B : Fin k → Set X) (r : Fin k → ℕ), k ≤ n ∧
      Pairwise (fun i j => Disjoint (B i) (B j)) ∧
      Nonempty (Fin m ≃ Σ i : Fin k, Fin (r i)) ∧
      ∀ i : Fin k, IsCompact (B i) ∧ IsConnected (B i) ∧
        ∃ (A : Set X) (c : Fin (r i) → X), IsCompact A ∧ IsConnected A ∧ A ⊆ B i ∧
          (∀ j, c j ∈ B i \ A) ∧
          Pairwise (fun j₁ j₂ =>
            connectedComponentIn (B i \ A) (c j₁) ≠ connectedComponentIn (B i \ A) (c j₂))

/-- Uniqueness of `C_2(X)` for dendrites with closed endpoint sets [pearl-2007-open-problems-ii,
Ch. 32 (Illanes), Problem 38, p. 285; Type A (ZFC)]. If `X` and `Y` are dendrites whose sets of
endpoints are closed and `C_2(X) ≃ₜ C_2(Y)`, must `X ≃ₜ Y`? -/
def HerreraCarrascoDendriteClosedEndpointsUniqueC2 : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    DendriteSpace X → DendriteSpace Y →
    IsClosed {p : X | IsEndpointInDendroid p} → IsClosed {q : Y | IsEndpointInDendroid q} →
    Nonempty (NFoldHyperspace X 2 ≃ₜ NFoldHyperspace Y 2) → Nonempty (X ≃ₜ Y)

/-- Preservation of dendrites under homeomorphisms of `F_n(X)` for `n ≥ 3`
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 39, p. 285; Type A (ZFC)]. If `X` is a
dendrite, `Y` is a metric continuum, and `F_n(X) ≃ₜ F_n(Y)` for some `n ≥ 3`, must `Y` be a
dendrite? -/
def IllanesHigherSymmetricProductPreservesDendrite : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (n : ℕ), 3 ≤ n →
    DendriteSpace X → IsMetricContinuum Y →
    Nonempty (SymmetricProductSpace X n ≃ₜ SymmetricProductSpace Y n) → DendriteSpace Y

/-- Uniqueness of `F_n(X)` (`n ≥ 3`) for dendrites with open sets of ordinary points
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 40, p. 285; Type A (ZFC)]. If `X` and `Y`
are dendrites whose sets of ordinary points are open and `F_n(X) ≃ₜ F_n(Y)` for some `n ≥ 3`, must
`X ≃ₜ Y`? -/
def IllanesDendriteOpenOrdinaryPointsUniqueHigherFn : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (n : ℕ), 3 ≤ n →
    DendriteSpace X → DendriteSpace Y →
    IsOpen {p : X | ¬ IsEndpointInDendroid p ∧ ¬ IsRamificationPoint p} →
    IsOpen {q : Y | ¬ IsEndpointInDendroid q ∧ ¬ IsRamificationPoint q} →
    Nonempty (SymmetricProductSpace X n ≃ₜ SymmetricProductSpace Y n) → Nonempty (X ≃ₜ Y)

/-- Uniqueness of `F_3(X)` for metric compactifications of `[0, ∞)` [pearl-2007-open-problems-ii,
Ch. 32 (Illanes), Problem 41, p. 285; Type A (ZFC)]. If `X` and `Y` are metric compactifications
of `[0, ∞)` with `F_3(X) ≃ₜ F_3(Y)`, must `X ≃ₜ Y`? -/
def IllanesRayCompactificationUniqueF3 : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    IsRayCompactification X → IsRayCompactification Y →
    Nonempty (SymmetricProductSpace X 3 ≃ₜ SymmetricProductSpace Y 3) → Nonempty (X ≃ₜ Y)

/-- Preservation of metric compactifications of `[0, ∞)` under `F_n(X)`
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 42, p. 285; Type A (ZFC)]. If `X` is a
metric compactification of `[0, ∞)`, `Y` is a metric continuum, and `F_n(X) ≃ₜ F_n(Y)` for some
`n ≥ 2`, must `Y` be a metric compactification of `[0, ∞)`? -/
def IllanesSymmetricProductPreservesRayCompactification : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (n : ℕ), 2 ≤ n →
    IsRayCompactification X → IsMetricContinuum Y →
    Nonempty (SymmetricProductSpace X n ≃ₜ SymmetricProductSpace Y n) → IsRayCompactification Y

/-- Embedding `F_2(X)` of every finite graph in `ℝ⁴` [pearl-2007-open-problems-ii, Ch. 32
(Illanes), Problem 43, p. 286; Type A (ZFC)]. Does `F_2(X)` embed topologically in `ℝ⁴` for every
finite graph `X`? -/
def IllanesFiniteGraphSecondSymmetricProductEmbedsR4 : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsFiniteGraphSpace X →
    ∃ e : SymmetricProductSpace X 2 → (Fin 4 → ℝ), IsEmbedding e

/-- Hereditary arcwise connectedness as a sequential decreasing Whitney property
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 44, p. 286; Type A (ZFC)]. If `μ` is a
Whitney map for `C(X)`, `t_n ↓ t`, and every Whitney level `μ⁻¹(t_n)` is hereditarily arcwise
connected, must `μ⁻¹(t)` be hereditarily arcwise connected? -/
def OrozcoZitliHereditarilyArcwiseConnectedSeqDecreasingWhitney : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (μ : SubcontinuumHyperspace X → ℝ) (t : ℝ) (s : ℕ → ℝ),
    IsMetricContinuum X → IsWhitneyMapOnSubcontinua μ →
    (∀ n, t < s n) → Tendsto s atTop (𝓝 t) →
    (∀ n, ∀ K : Set (SubcontinuumHyperspace X),
      K ⊆ μ ⁻¹' {s n} → IsCompact K → IsConnected K → ArcConnectedSpace ↥K) →
    ∀ K : Set (SubcontinuumHyperspace X),
      K ⊆ μ ⁻¹' {t} → IsCompact K → IsConnected K → ArcConnectedSpace ↥K

/-- Soto's problem on dendroids with `F_2(X) ≃ₜ A_s(X)` [pearl-2007-open-problems-ii, Ch. 32
(Illanes), Problem 45, p. 286; Type A (ZFC)]. If `X` is a dendroid such that `F_2(X)` is
homeomorphic to the hyperspace of arcs and singletons `A_s(X)`, must `X` be a dendrite? -/
def SotoDendroidF2HomeoArcHyperspaceIsDendrite : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDendroid X →
    Nonempty (SymmetricProductSpace X 2 ≃ₜ
      {K : SubcontinuumHyperspace X //
        K.val.val.Subsingleton ∨ Nonempty (↥K.val.val ≃ₜ unitInterval)}) →
    DendriteSpace X

/-- Zero-dimensional closed-set aposyndesis of `F_n(X)` for `n ≥ 3` [pearl-2007-open-problems-ii,
Ch. 32 (Illanes), Problem 47, p. 286; Type A (ZFC)]. For every metric continuum `X` and `n ≥ 3`, is
`F_n(X)` zero-dimensional closed-set aposyndetic? -/
def MartinezMontejanoHigherSymmetricProductZeroDimAposyndetic : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (n : ℕ), 3 ≤ n → IsMetricContinuum X →
    ∀ (A : Set (SymmetricProductSpace X n)) (p : SymmetricProductSpace X n),
      IsClosed A → CoveringDimLe 0 ↥A → p ∉ A →
      ∃ M : Set (SymmetricProductSpace X n),
        IsCompact M ∧ IsConnected M ∧ p ∈ interior M ∧ Disjoint M A

/-- Homeomorphism between distinct finite-dimensional `n`-fold hyperspaces
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 48, p. 286; Type A (ZFC)]. Do there exist
integers `1 < n < m` and metric continua `X, Y` with `dim C(X) < ∞` such that `C_n(X) ≃ₜ C_m(Y)`?
-/
def IllanesDistinctFoldHyperspacesHomeomorphicFiniteDim : Prop :=
  ∃ (n m : ℕ) (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (d : ℕ),
    1 < n ∧ n < m ∧ IsMetricContinuum X ∧ IsMetricContinuum Y ∧
    CoveringDimLe d (SubcontinuumHyperspace X) ∧
    Nonempty (NFoldHyperspace X n ≃ₜ NFoldHyperspace Y m)

/-- Non-homeomorphic continua with homeomorphic finite-dimensional `C_n`
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 49, p. 287; Type A (ZFC)]. Do there exist
non-homeomorphic metric continua `X, Y` and `n ≥ 2` with `dim C_n(X) < ∞` such that
`C_n(X) ≃ₜ C_n(Y)`? -/
def IllanesNonHomeomorphicContinuaHomeomorphicFiniteDimCn : Prop :=
  ∃ (n : ℕ) (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (d : ℕ),
    2 ≤ n ∧ IsMetricContinuum X ∧ IsMetricContinuum Y ∧ ¬ Nonempty (X ≃ₜ Y) ∧
    CoveringDimLe d (NFoldHyperspace X n) ∧ Nonempty (NFoldHyperspace X n ≃ₜ NFoldHyperspace Y n)

/-- Pellicer-Covarrubias deformation retraction in `F_2(X)` implying contractibility
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 50, p. 287; Type A (ZFC)]. If for a point
`p` of a metric continuum `X` the copy `φ_p(X) = { {p, x} | x ∈ X }` is a strong deformation retract
of `F_2(X)`, must `X` be contractible? -/
def PellicerCovarrubiasDeformationRetractInF2ImpliesContractible : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (p : X), IsMetricContinuum X →
    let Im : Set (SymmetricProductSpace X 2) := {F | ∃ x : X, F.val.val = {p, x}}
    (∃ H : SymmetricProductSpace X 2 × unitInterval → SymmetricProductSpace X 2,
      Continuous H ∧ (∀ F, H (F, 0) = F) ∧ (∀ F, H (F, 1) ∈ Im) ∧
      ∀ F ∈ Im, ∀ t : unitInterval, H (F, t) = F) →
    IsContractibleSpace X

/-- Uniqueness of the hyperspace `K(T)` for the simple triod `T` [pearl-2007-open-problems-ii,
Ch. 32 (Illanes), Problem 51, p. 287; Type A (ZFC)]. Does there exist a metric continuum `X` not
homeomorphic to the simple triod `T` whose space `K(X) = {C(p, X) | p ∈ X}` is homeomorphic to
`K(T)`? -/
def PellicerCovarrubiasSimpleTriodUniqueKSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsMetricContinuum X ∧
    ¬ Nonempty (X ≃ₜ SimpleModSpace 3) ∧
    (∀ p : X, ∃ q : SimpleModSpace 3,
      Nonempty ({A : SubcontinuumHyperspace X // p ∈ A.val.val} ≃ₜ
        {B : SubcontinuumHyperspace (SimpleModSpace 3) // q ∈ B.val.val})) ∧
    (∀ q : SimpleModSpace 3, ∃ p : X,
      Nonempty ({A : SubcontinuumHyperspace X // p ∈ A.val.val} ≃ₜ
        {B : SubcontinuumHyperspace (SimpleModSpace 3) // q ∈ B.val.val}))

/-- Uniqueness of the hyperspace `K(G)` for finite graphs `G` [pearl-2007-open-problems-ii,
Ch. 32 (Illanes), Problem 52, p. 287; Type A (ZFC)]. Does there exist a finite graph `G` and a
metric continuum `X` not homeomorphic to `G` such that `K(X) ≃ₜ K(G)`? -/
def PellicerCovarrubiasFiniteGraphUniqueKSpace : Prop :=
  ∃ (G X : Type) (_ : TopologicalSpace G) (_ : TopologicalSpace X),
    IsFiniteGraphSpace G ∧ IsMetricContinuum X ∧ ¬ Nonempty (X ≃ₜ G) ∧
    (∀ p : X, ∃ q : G, Nonempty ({A : SubcontinuumHyperspace X // p ∈ A.val.val} ≃ₜ
      {B : SubcontinuumHyperspace G // q ∈ B.val.val})) ∧
    (∀ q : G, ∃ p : X, Nonempty ({A : SubcontinuumHyperspace X // p ∈ A.val.val} ≃ₜ
      {B : SubcontinuumHyperspace G // q ∈ B.val.val}))

/-- Uncountably many non-homeomorphic ray compactifications with prescribed remainder
[pearl-2007-open-problems-ii, Ch. 32 (Illanes), Problem 53, p. 287; Type A (ZFC)]. Does every
metric continuum `X` occur as the remainder of an uncountable family of pairwise non-homeomorphic
metric compactifications of `[0, ∞)`? -/
def IllanesUncountableRayCompactificationsWithPrescribedRemainder : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    ∃ (ι : Type) (Y : ι → Type) (_ : ∀ i, TopologicalSpace (Y i)),
      ¬ Countable ι ∧
      (∀ i, IsMetricContinuum (Y i) ∧
        ∃ e : ↥(Set.Ici (0 : ℝ)) → Y i, IsEmbedding e ∧ Dense (range e) ∧ IsOpen (range e) ∧
          Nonempty (↥((range e)ᶜ) ≃ₜ X)) ∧
      Pairwise (fun i j => ¬ Nonempty (Y i ≃ₜ Y j))

/-! ### Chapter 33: Inverse Limits (W. T. Ingram, Pure Continuum-Theory Problems) -/

/-- Raines's problem on composants of tent-core inverse limits with dense critical orbit
[pearl-2007-open-problems-ii, Ch. 33 (Ingram), Problem 5, p. 295; Type A (ZFC)]. If a rescaled tent
core `f_s` (`1 < s ≤ 2`) has critical point `c = 1 - 1/s` with `ω(c) = [0, 1]`, does every
composant of `lim← f_s` contain a copy of every tent-core inverse limit `lim← f_t`? -/
def RainesTentCoreDenseOrbitEveryComposantUniversal : Prop :=
  ∀ (s : ℝ) (f : unitInterval → unitInterval), 1 < s → s ≤ 2 → Continuous f →
    (∀ x : unitInterval,
      (x.val ≤ 1 - 1 / s → (f x).val = s * x.val + 2 - s) ∧
      (1 - 1 / s ≤ x.val → (f x).val = s - s * x.val)) →
    ∀ c : unitInterval, c.val = 1 - 1 / s →
      (⋂ n : ℕ, closure {y : unitInterval | ∃ k : ℕ, n ≤ k ∧ f^[k] c = y}) = univ →
      let LimF := {x : ℕ → unitInterval // ∀ n, f (x (n + 1)) = x n}
      ∀ p : LimF,
        let CompP : Set LimF := {q : LimF | ∃ K : Set LimF,
          IsCompact K ∧ IsConnected K ∧ K ≠ univ ∧ p ∈ K ∧ q ∈ K}
        ∀ (t : ℝ) (g : unitInterval → unitInterval), 1 < t → t ≤ 2 → Continuous g →
          (∀ x : unitInterval,
            (x.val ≤ 1 - 1 / t → (g x).val = t * x.val + 2 - t) ∧
            (1 - 1 / t ≤ x.val → (g x).val = t - t * x.val)) →
          ∃ e : {x : ℕ → unitInterval // ∀ n, g (x (n + 1)) = x n} → ↥CompP, IsEmbedding e

/-- Property of Kelley for inverse limits of permutation maps [pearl-2007-open-problems-ii, Ch. 33
(Ingram), Problem 10, p. 296; Type A (ZFC)]. Does every permutation map `f_σ : [0, 1] → [0, 1]`
produce an inverse limit `lim← f_σ` with the Property of Kelley? -/
def IngramPermutationMapInverseLimitPropertyOfKelley : Prop :=
  ∀ (n : ℕ) (σ : Equiv.Perm (Fin n)) (f : unitInterval → unitInterval), 2 ≤ n → Continuous f →
    (∀ (i : ℕ) (hi : i + 1 < n) (t x : unitInterval),
      x.val = ((i : ℝ) + t.val) / ((n - 1 : ℕ) : ℝ) →
      (f x).val =
        (1 - t.val) * (((σ ⟨i, Nat.lt_of_succ_lt hi⟩).val : ℝ) / ((n - 1 : ℕ) : ℝ)) +
        t.val * (((σ ⟨i + 1, hi⟩).val : ℝ) / ((n - 1 : ℕ) : ℝ))) →
    HasPropertyOfKelley {x : ℕ → unitInterval // ∀ k, f (x (k + 1)) = x k}

/-! ### Chapter 34: Indecomposable Continua (W. Lewis) -/

/-- Weakly chainable hereditarily indecomposable continua [pearl-2007-open-problems-ii, Ch. 34
(Lewis), Question 2, p. 303; Type A (ZFC)]. Is the pseudo-arc the only nondegenerate hereditarily
indecomposable weakly chainable metric continuum? -/
def LewisHereditarilyIndecomposableWeaklyChainableIsPseudoArc : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsHereditarilyIndecomposable X → IsWeaklyChainableContinuum X →
    Nonempty (X ≃ₜ PseudoArcConstruction.Space)

/-- Mohler's question on weakly chainable atriodic tree-like continua [pearl-2007-open-problems-ii,
Ch. 34 (Lewis), Question 7, p. 305; Type A (ZFC)]. Is every weakly chainable atriodic tree-like
metric continuum chainable? -/
def MohlerWeaklyChainableAtriodicTreeLikeIsChainable : Prop :=
  ∀ (X : Type) [MetricSpace X], IsWeaklyChainableContinuum X → IsAtriodicContinuum X →
    IsTreeLikeContinuum X → IsChainableContinuum X

/-- Rogers's question on homogeneous indecomposable cell-like continua [pearl-2007-open-problems-ii,
Ch. 34 (Lewis), Question 9, p. 305; Type A (ZFC)]. Is every homogeneous indecomposable cell-like
metric continuum tree-like? -/
def RogersHomogeneousIndecomposableCellLikeIsTreeLike : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsHomogeneousSpace X → IsIndecomposableContinuum X →
    (∃ e : X → (ℕ → unitInterval), IsEmbedding e ∧
      ∀ U : Set (ℕ → unitInterval), IsOpen U → range e ⊆ U →
        ∃ H : X × unitInterval → ↥U, Continuous H ∧
          (∀ x, (H (x, 0)).val = e x) ∧ ∀ x₁ x₂, H (x₁, 1) = H (x₂, 1)) →
    IsTreeLikeContinuum X

/-- Circle-likeness of homogeneous indecomposable continua [pearl-2007-open-problems-ii, Ch. 34
(Lewis), Question 10, p. 305; Type A (ZFC)]. Is every nondegenerate homogeneous indecomposable
metric continuum circle-like? -/
def LewisHomogeneousIndecomposableIsCircleLike : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsMetricContinuum X → IsHomogeneousSpace X → IsIndecomposableContinuum X →
    IsCircleLikeContinuum X

/-- Hereditarily indecomposable continuum homogeneous under continuous surjections but not
homeomorphisms [pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 12, p. 306; Type A (ZFC)].
Does there exist a hereditarily indecomposable metric continuum that is not homogeneous yet is
homogeneous with respect to continuous surjections? -/
def CharatonikHereditarilyIndecomposableContinuousHomogeneousNotHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsMetricContinuum X ∧ IsHereditarilyIndecomposable X ∧ ¬ IsHomogeneousSpace X ∧
    ∀ x y : X, ∃ f : X → X, Continuous f ∧ Surjective f ∧ f x = y

/-- Characterization of the pseudo-arc via `ε`-premaps [pearl-2007-open-problems-ii, Ch. 34
(Lewis), Question 13, p. 306; Type A (ZFC)]. Is the pseudo-arc the only nondegenerate metric
continuum `X` such that every continuous surjection `f : X → Y` onto a nondegenerate metric
continuum `Y` admits, for every `ε > 0`, a homeomorphism `h : X ≃ₜ X` making `f ∘ h` an `ε`-map?
-/
def LewisEpsilonPremapCharacterizesPseudoArc : Prop :=
  ∀ (X : Type) [MetricSpace X], IsMetricContinuum X →
    (∀ (Y : Type) [TopologicalSpace Y] (f : X → Y), IsMetricContinuum Y →
      Continuous f → Surjective f → ∀ ε : ℝ, 0 < ε →
        ∃ h : X ≃ₜ X, ∀ y : Y, ∀ x₁ x₂ : X, f (h x₁) = y → f (h x₂) = y → dist x₁ x₂ < ε) →
    Nonempty (X ≃ₜ PseudoArcConstruction.Space)

/-- Lysko's partner problem for non-productivity of the fixed-point property
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 15, p. 307; Type A (ZFC)]. For every
nondegenerate metric continuum `X` with the fixed-point property, does there exist a nondegenerate
metric continuum `Y` with the fixed-point property such that `X × Y` lacks the fixed-point
property? -/
def LyskoFppContinuumHasFppPartnerFailingProductFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → HasFixedPointProperty X →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      IsMetricContinuum Y ∧ HasFixedPointProperty Y ∧ ¬ HasFixedPointProperty (X × Y)

/-- Martin–Nadler complete invariance property for the pseudo-arc [pearl-2007-open-problems-ii,
Ch. 34 (Lewis), Question 16, p. 307; Type A (ZFC)]. Is every nonempty closed subset of the
pseudo-arc the exact fixed-point set of some continuous self-map of the pseudo-arc? -/
def MartinNadlerPseudoArcCompleteInvarianceProperty : Prop :=
  let P := PseudoArcConstruction.Space
  ∀ F : Set P, IsClosed F → F.Nonempty →
    ∃ f : P → P, Continuous f ∧ {x : P | f x = x} = F

/-- Factorwise rigidity of products of hereditarily indecomposable continua
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 17, p. 307; Type A (ZFC)]. For any product
`X = ∏ i, X i` of nondegenerate hereditarily indecomposable metric continua, is every
self-homeomorphism of `X` a composition of factor homeomorphisms with a permutation of factors? -/
def LewisProductHereditarilyIndecomposableFactorwiseRigid : Prop :=
  ∀ (ι : Type) (X : ι → Type) [∀ i, TopologicalSpace (X i)],
    (∀ i, IsMetricContinuum (X i) ∧ IsHereditarilyIndecomposable (X i)) →
    ∀ h : (∀ i, X i) ≃ₜ (∀ i, X i),
      ∃ (σ : Equiv.Perm ι) (g : ∀ i, X i ≃ₜ X (σ i)), ∀ x i, h x (σ i) = g i (x i)

/-- Bellamy's problem on subcontinua of finite powers of the pseudo-arc
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 18, p. 307; Type A (ZFC)]. Does every
nondegenerate subcontinuum of a finite power `P^n` of the pseudo-arc contain an embedded copy of
the pseudo-arc? -/
def BellamySubcontinuumFinitePowerPseudoArcContainsPseudoArc : Prop :=
  let P := PseudoArcConstruction.Space
  ∀ (n : ℕ) (K : Set (Fin n → P)), IsCompact K → IsConnected K → K.Nontrivial →
    ∃ e : P → ↥K, IsEmbedding e

/-- Existence of a pseudo-contractible indecomposable continuum [pearl-2007-open-problems-ii,
Ch. 34 (Lewis), Question 19, p. 308; Type A (ZFC)]. Does there exist a nondegenerate indecomposable
metric continuum `X` that is pseudo-contractible (admits a continuous `f : X × Y → X` for a metric
continuum `Y` with `f(·, a) = id` and `f(·, b)` constant)? -/
def LewisIndecomposablePseudoContractibleContinuum : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsMetricContinuum X ∧ IsIndecomposableContinuum X ∧
    ∃ (Y : Type) (_ : TopologicalSpace Y) (a b : Y) (x₀ : X) (f : X × Y → X),
      IsMetricContinuum Y ∧ Continuous f ∧ (∀ x, f (x, a) = x) ∧ ∀ x, f (x, b) = x₀

/-- Lysko's problem on retractions of `P × P` onto the diagonal [pearl-2007-open-problems-ii,
Ch. 34 (Lewis), Question 20, p. 308; Type A (ZFC)]. Must every continuous retraction of `P × P`
onto its diagonal be one of the two coordinate projections `(x, y) ↦ (x, x)` or `(x, y) ↦ (y, y)`?
-/
def LyskoPseudoArcSquareRetractionOntoDiagonalTrivial : Prop :=
  let P := PseudoArcConstruction.Space
  ∀ r : P × P → P × P, Continuous r → (∀ p, (r p).1 = (r p).2) → (∀ x, r (x, x) = (x, x)) →
    (∀ x y, r (x, y) = (x, x)) ∨ (∀ x y, r (x, y) = (y, y))

/-- Nondegenerate connected subsets of `C(P, P)` [pearl-2007-open-problems-ii, Ch. 34 (Lewis),
Question 22, p. 308; Type A (ZFC)]. Must every nondegenerate connected subset of the space
`C(P, P)` of continuous self-maps of the pseudo-arc consist solely of constant maps? -/
def LewisPseudoArcSelfMapsNoNonconstantConnectedSet : Prop :=
  let P := PseudoArcConstruction.Space
  ∀ S : Set (C(P, P)), IsConnected S → S.Nontrivial → ∀ f ∈ S, ∃ c : P, ∀ x : P, f x = c

/-- Effective actions of compact zero-dimensional groups on the pseudo-arc
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 24, p. 309; Type A (ZFC)]. Does every
compact metrizable zero-dimensional topological group act continuously and faithfully on the
pseudo-arc? -/
def LewisCompactZeroDimGroupActsEffectivelyOnPseudoArc : Prop :=
  let P := PseudoArcConstruction.Space
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → CompactSpace G → MetrizableSpace G → SmallInductiveDimLe 0 G →
    ∃ act : G × P → P, Continuous act ∧ (∀ x, act (1, x) = x) ∧
      (∀ g h x, act (g * h, x) = act (g, act (h, x))) ∧
      ∀ g : G, (∀ x, act (g, x) = x) → g = 1

/-- Brechner's square-root problem for periodic homeomorphisms of the pseudo-arc
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 25, p. 309; Type A (ZFC)]. Does every
periodic self-homeomorphism `h` of the pseudo-arc admit a square root `g` (`g ∘ g = h`)? -/
def BrechnerPeriodicHomeoPseudoArcHasSquareRoot : Prop :=
  let P := PseudoArcConstruction.Space
  ∀ h : P ≃ₜ P, (∃ n : ℕ, 0 < n ∧ ∀ x : P, (h : P → P)^[n] x = x) →
    ∃ g : P ≃ₜ P, ∀ x : P, g (g x) = h x

/-- Atriodic simple `(n+1)`-od-like non-simple-`n`-od-like continua [pearl-2007-open-problems-ii,
Ch. 34 (Lewis), Question 26, p. 310; Type A (ZFC)]. For every `n ≥ 2`, does there exist an
atriodic simple `(n+1)`-od-like metric continuum that is not simple `n`-od-like? -/
def LewisAtriodicNOdLikeHierarchy : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∃ (X : Type) (_ : MetricSpace X),
    IsAtriodicContinuum X ∧ IsSimpleModLike (n + 1) X ∧ ¬ IsSimpleModLike n X

/-- Krasinkiewicz's problem on products inside `C(X)` for hereditarily indecomposable `X`
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 29, p. 311; Type A (ZFC)]. Can the
subcontinuum hyperspace `C(X)` of a hereditarily indecomposable metric continuum contain an
embedded product of two nondegenerate metric continua? -/
def KrasinkiewiczHiHyperspaceNoProductTwoContinua : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHereditarilyIndecomposable X →
    ∀ (A B : Type) [TopologicalSpace A] [TopologicalSpace B],
      IsMetricContinuum A → IsMetricContinuum B →
      ¬ ∃ e : A × B → SubcontinuumHyperspace X, IsEmbedding e

/-- Krasinkiewicz's problem on essential maps of `n`-dimensional HI continua onto `S^n`
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 30, p. 311; Type A (ZFC)]. Does every
hereditarily indecomposable metric continuum `X` of covering dimension `n ≥ 2` admit an essential
(non-null-homotopic) continuous map onto `S^n`? -/
def KrasinkiewiczHiDimNEssentialMapToSphere : Prop :=
  ∀ (n : ℕ) (X : Type) [TopologicalSpace X], 2 ≤ n →
    IsMetricContinuum X → IsHereditarilyIndecomposable X →
    CoveringDimLe n X → ¬ CoveringDimLe (n - 1) X →
    ∃ f : X → OnePoint (Fin n → ℝ), Continuous f ∧
      ∀ H : X × unitInterval → OnePoint (Fin n → ℝ),
        Continuous H → (∀ x, H (x, 0) = f x) → ¬ ∀ x₁ x₂, H (x₁, 1) = H (x₂, 1)

/-- Continuous surjections from higher-dimensional HI continua onto solenoids
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 33, p. 312; Type A (ZFC)]. Does every
hereditarily indecomposable metric continuum of dimension at least 2 map continuously onto a
nontrivial solenoid (inverse limit of circles with covering bonding maps of degree `≥ 2`)? -/
def KrasinkiewiczHigherDimHiMapsOntoSolenoid : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsHereditarilyIndecomposable X → ¬ CoveringDimLe 1 X →
    ∃ (b : ℕ → Circle → Circle),
      (∀ n, IsCoveringMap (b n) ∧
        ∀ z : Circle, (2 : Cardinal.{0}) ≤ #((b n ⁻¹' {z} : Set Circle))) ∧
      ∃ f : X → {s : ℕ → Circle // ∀ n, b n (s (n + 1)) = s n}, Continuous f ∧ Surjective f

/-- Every finite group as the full homeomorphism group of a hereditarily indecomposable continuum
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 34, p. 312; Type A (ZFC)]. Does every finite
group arise as the complete autohomeomorphism group of some hereditarily indecomposable metric
continuum? -/
def LewisEveryFiniteGroupIsHomeoGroupOfHiContinuum : Prop :=
  ∀ (G : Type) [Group G], Finite G →
    ∃ (X : Type) (_ : TopologicalSpace X) (φ : G → (X ≃ₜ X)),
      IsMetricContinuum X ∧ IsHereditarilyIndecomposable X ∧ Bijective φ ∧
      ∀ g h : G, ∀ x : X, φ (g * h) x = φ g (φ h x)

/-- Rigid higher-dimensional hereditarily indecomposable Cantor manifolds
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 35, p. 312; Type A (ZFC)]. For every
`m ≥ 2`, does there exist an `m`-dimensional hereditarily indecomposable Cantor manifold whose
only continuous self-surjection is the identity? -/
def LewisHiCantorManifoldRigidSelfSurjections : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∃ (X : Type) (_ : TopologicalSpace X),
    IsMetricContinuum X ∧ IsHereditarilyIndecomposable X ∧
    CoveringDimLe m X ∧ ¬ CoveringDimLe (m - 1) X ∧
    (∀ F : Set X, IsClosed F → CoveringDimLe (m - 2) ↥F → IsConnected Fᶜ) ∧
    ∀ f : X → X, Continuous f → Surjective f → f = id

/-- Indecomposable non-metric continua with finitely many composants [pearl-2007-open-problems-ii,
Ch. 34 (Lewis), Question 37, p. 313; Type A (ZFC)]. If an indecomposable non-metric Hausdorff
continuum has only finitely many composants, must it have at most two composants? -/
def LewisFiniteComposantsIndecomposableAtMostTwo : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsIndecomposableContinuum X → ¬ MetrizableSpace X →
    let Comps : Set (Set X) :=
      {C : Set X | ∃ x : X, C = {y : X | ∃ K : Set X,
        IsCompact K ∧ IsConnected K ∧ K ≠ univ ∧ x ∈ K ∧ y ∈ K}}
    Comps.Finite → Comps.ncard ≤ 2

/-- Cardinalities of infinite composant sets of non-metric indecomposable continua
[pearl-2007-open-problems-ii, Ch. 34 (Lewis), Question 38, p. 313; Type A (ZFC)]. If an
indecomposable non-metric Hausdorff continuum has infinitely many composants, must the number of
composants equal `2^α` for some infinite cardinal `α`? -/
def LewisInfiniteComposantsIndecomposablePowerOfTwo : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsIndecomposableContinuum X → ¬ MetrizableSpace X →
    let Comps : Set (Set X) :=
      {C : Set X | ∃ x : X, C = {y : X | ∃ K : Set X,
        IsCompact K ∧ IsConnected K ∧ K ≠ univ ∧ x ∈ K ∧ y ∈ K}}
    Comps.Infinite → ∃ α : Cardinal.{0}, ℵ₀ ≤ α ∧ #Comps = (2 : Cardinal.{0}) ^ α

/-! ### Chapter 35: Open Problems on Dendroids (Martínez-de-la-Vega & Martínez-Montejano) -/

/-- Knaster's `ε`-retraction problem for dendroids [pearl-2007-open-problems-ii, Ch. 35
(Martínez–Martínez), Problem 1, p. 319; Type A (ZFC)]. For every metric dendroid `(X, d)` and
every `ε > 0`, do there exist a finite-tree subcontinuum `T ⊆ X` and a continuous retraction
`r : X → ↥T` whose point-preimages all have diameter `< ε`? -/
def KnasterDendroidEpsilonRetractionOntoSubtree : Prop :=
  ∀ (X : Type) [MetricSpace X], IsDendroid X → ∀ ε : ℝ, 0 < ε →
    ∃ (T : Set X) (r : X → ↥T), IsCompact T ∧ IsFiniteTreeSpace ↥T ∧ Continuous r ∧
      (∀ t : ↥T, r t.val = t) ∧ ∀ t : ↥T, ∀ x₁ x₂ : X, r x₁ = t → r x₂ = t → dist x₁ x₂ < ε

/-- Semi-confluent images of dendrites onto order-3 discrete-ramification dendrites
[pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez), Problem 8, p. 321; Type A (ZFC)]. Let
`Y` be a dendrite whose ramification points all have order 3 and form a discrete set. If a dendrite
`X` maps onto `Y` by a semi-confluent continuous surjection, must `X` contain a homeomorphic copy
of `Y`? -/
def CharatonikSemiConfluentDendriteContainsOrderThreeTarget : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    DendriteSpace X → DendriteSpace Y → IsDiscrete {p : Y | IsRamificationPoint p} →
    (∀ p : Y, IsRamificationPoint p →
      ¬ ∃ e : Fin 4 → unitInterval → Y,
        (∀ i, IsEmbedding (e i) ∧ e i 0 = p) ∧ ∀ i j, i ≠ j → range (e i) ∩ range (e j) = {p}) →
    ∀ f : X → Y, Continuous f → Surjective f →
      (∀ Q : Set Y, IsCompact Q → IsConnected Q →
        ∀ x₁ ∈ f ⁻¹' Q, ∀ x₂ ∈ f ⁻¹' Q,
          f '' connectedComponentIn (f ⁻¹' Q) x₁ ⊆ f '' connectedComponentIn (f ⁻¹' Q) x₂ ∨
          f '' connectedComponentIn (f ⁻¹' Q) x₂ ⊆ f '' connectedComponentIn (f ⁻¹' Q) x₁) →
      ∃ e : Y → X, IsEmbedding e

/-- Discreteness of ramification points from the monotone copy property in dendrites
[pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez), Problem 10, p. 321; Type A (ZFC)]. If a
dendrite `Y` has the property that every dendrite mapping monotonically onto `Y` contains a copy of
`Y`, must `Y` either be an arc or have a discrete set of ramification points? -/
def CharatonikMonotoneCopyPropertyDendriteDiscreteRamification : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], DendriteSpace Y →
    (∀ (X : Type) [TopologicalSpace X] (f : X → Y),
      DendriteSpace X → IsMonotoneMap f → ∃ e : Y → X, IsEmbedding e) →
    Nonempty (Y ≃ₜ unitInterval) ∨ IsDiscrete {p : Y | IsRamificationPoint p}

/-- Tree self-map with infinite non-wandering set and finite periodic set
[pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez), Problem 12, p. 322; Type A (ZFC)]. Do
there exist a finite tree `X` and a continuous map `f : X → X` whose non-wandering set `Ω(f)` is
infinite while its set of periodic points `P(f)` is finite? -/
def CharatonikIllanesTreeMapInfiniteNonwanderingFinitePeriodic : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (f : X → X),
    IsFiniteTreeSpace X ∧ Continuous f ∧
    {x : X | ∀ U : Set X, IsOpen U → x ∈ U → ∃ y ∈ U, ∃ n : ℕ, 0 < n ∧ f^[n] y ∈ U}.Infinite ∧
    {x : X | ∃ n : ℕ, 0 < n ∧ f^[n] x = x}.Finite

/-- Cardinality equality between periodic and non-wandering sets on finite trees
[pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez), Problem 13, p. 322; Type A (ZFC)]. For
every finite tree `X` and every continuous map `f : X → X`, does `#P(f) = #Ω(f)` hold? -/
def CharatonikIllanesTreeMapPeriodicCardEqualsNonwanderingCard : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (f : X → X), IsFiniteTreeSpace X → Continuous f →
    #({x : X | ∃ n : ℕ, 0 < n ∧ f^[n] x = x} : Set X) =
    #({x : X | ∀ U : Set X, IsOpen U → x ∈ U → ∃ y ∈ U, ∃ n : ℕ, 0 < n ∧ f^[n] y ∈ U} : Set X)

/-- Conjecture characterizing dendrites isolated under monotone mappings
[pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez), Problem 16 / Conjecture 3.7, p. 323;
Type A (ZFC)]. Is a dendrite `X` isolated with respect to monotone surjections if and only if its
set of ramification points is finite? -/
def CharatonikDendriteMonotoneIsolatedIffFiniteRamification : Prop :=
  ∀ (X : Type) [TopologicalSpace X], DendriteSpace X →
    ((∀ (Y : Type) [TopologicalSpace Y], DendriteSpace Y →
      (∃ f : X → Y, IsMonotoneMap f) → (∃ g : Y → X, IsMonotoneMap g) →
      Nonempty (X ≃ₜ Y)) ↔
      {p : X | IsRamificationPoint p}.Finite)

/-- Heath–Nall problem on `≤ 2`-to-1 maps from indecomposable continua onto dendroids
[pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez), Problem 18, p. 324; Type A (ZFC)]. Does
there exist an indecomposable metric continuum `I` admitting a continuous surjection onto a
dendroid `X` whose point-preimages all have cardinality at most 2? -/
def HeathNallIndecomposableTwoOrOneToOneOntoDendroid : Prop :=
  ∃ (I X : Type) (_ : TopologicalSpace I) (_ : TopologicalSpace X) (f : I → X),
    IsMetricContinuum I ∧ IsIndecomposableContinuum I ∧ IsDendroid X ∧
    Continuous f ∧ Surjective f ∧
    ∀ y : X, ∀ a b c : I, f a = y → f b = y → f c = y → a = b ∨ a = c ∨ b = c

/-- Minc's characterization of hereditarily decomposable chainable continua via `≤ 2`-to-1 maps
onto dendroids [pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez), Problem 19, p. 324;
Type A (ZFC)]. Is a chainable metric continuum hereditarily decomposable if and only if it admits
a continuous surjection onto a dendroid whose point-preimages have cardinality at most 2? -/
def MincChainableHereditarilyDecomposableIffTwoOrOneToOneDendroid : Prop :=
  ∀ (X : Type) [MetricSpace X], IsChainableContinuum X →
    (IsHereditarilyDecomposable X ↔
      ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
        IsDendroid Y ∧ Continuous f ∧ Surjective f ∧
        ∀ y : Y, ∀ a b c : X, f a = y → f b = y → f c = y → a = b ∨ a = c ∨ b = c)

/-- Nonemptiness of the kernel of steadiness for non-contractible dendroids
[pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez), Problem 21, p. 325; Type A (ZFC)]. Does
every non-contractible dendroid have a nonempty kernel of steadiness `K(X)`? -/
def CharatonikIllanesNonContractibleDendroidNonemptyKernelOfSteadiness : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDendroid X → ¬ IsContractibleSpace X →
    ∃ x : X, ∀ H : X × unitInterval → X, Continuous H → (∀ y, H (y, 0) = y) →
      ∃ y : X, H (y, 1) = x

/-- Existence of a homotopically fixed subset implying a homotopically steady subset in dendroids
[pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez), Problem 22(a), p. 325; Type A (ZFC)]. If
a dendroid contains a nonempty proper homotopically fixed subset, must it contain a nonempty
homotopically steady subset? -/
def CharatonikIllanesHomotopicallyFixedImpliesSteadyInDendroid : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDendroid X →
    (∃ A : Set X, A.Nonempty ∧ A ≠ univ ∧
      ∀ H : X × unitInterval → X, Continuous H → (∀ y, H (y, 0) = y) →
        H '' (A ×ˢ univ) = A) →
    ∃ B : Set X, B.Nonempty ∧
      ∀ H : X × unitInterval → X, Continuous H → (∀ y, H (y, 0) = y) →
        ∀ b ∈ B, ∃ y : X, H (y, 1) = b

/-- Contractibility of the quotient of a dendroid by its kernel of steadiness
[pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez), Problem 23, p. 325; Type A (ZFC)]. If a
dendroid `X` has a nondegenerate kernel of steadiness `K(X)`, must the quotient space `X / K(X)` be
contractible? -/
def CharatonikDendroidQuotientByKernelOfSteadinessContractible : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y], IsDendroid X →
    let K : Set X := {x : X | ∀ H : X × unitInterval → X,
      Continuous H → (∀ y, H (y, 0) = y) → ∃ y : X, H (y, 1) = x}
    K.Nontrivial → IsMetricContinuum Y →
    ∀ (q : X → Y) (p : Y), Continuous q → Surjective q → q ⁻¹' {p} = K →
      (∀ x₁ x₂ : X, x₁ ∉ K → x₂ ∉ K → q x₁ = q x₂ → x₁ = x₂) →
      IsContractibleSpace Y

/-- Pointwise smoothness implying hereditary contractibility for dendroids
[pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez), Problem 25, p. 326; Type A (ZFC)]. Must
every pointwise smooth dendroid be hereditarily contractible? -/
def CzubaPointwiseSmoothDendroidHereditarilyContractible : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDendroid X →
    (∀ x : X, ∃ p : X, ∀ s : ℕ → X, Tendsto s atTop (𝓝 x) →
      ∀ (K : ℕ → SubcontinuumHyperspace X) (L : SubcontinuumHyperspace X),
        (∀ n, p ∈ (K n).val.val ∧ s n ∈ (K n).val.val ∧
          ∀ M : Set X, IsCompact M → IsConnected M → p ∈ M → s n ∈ M → (K n).val.val ⊆ M) →
        (p ∈ L.val.val ∧ x ∈ L.val.val ∧
          ∀ M : Set X, IsCompact M → IsConnected M → p ∈ M → x ∈ M → L.val.val ⊆ M) →
        Tendsto K atTop (𝓝 L)) →
    ∀ K : Set X, IsCompact K → IsConnected K → K.Nonempty → IsContractibleSpace ↥K

/-- Fixed-point property for symmetric products `F_n(X)` of dendroids
[pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez), Problem 27, p. 326; Type A (ZFC)]. Does
the `n`-th symmetric product `F_n(X)` have the fixed-point property for every dendroid `X` and
every `n ≥ 1`? -/
def NadlerDendroidSymmetricProductFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (n : ℕ), 1 ≤ n → IsDendroid X →
    HasFixedPointProperty (SymmetricProductSpace X n)

/-- Vietoris retraction for dendroids with the Property of Kelley [pearl-2007-open-problems-ii,
Ch. 35 (Martínez–Martínez), Problem 32, p. 328; Type A (ZFC)]. Does every dendroid `X` with the
Property of Kelley admit a continuous retraction `r : 2^X → X` (`r({x}) = x`)? -/
def CharatonikKelleyDendroidAdmitsVietorisRetraction : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDendroid X → HasPropertyOfKelley X →
    ∃ r : VietorisHyperspace X → X, Continuous r ∧ ∀ (x : X) (F : VietorisHyperspace X),
      F.val = {x} → r F = x

/-- Dendroid admitting a mean but no retraction from `2^X` onto `X` [pearl-2007-open-problems-ii,
Ch. 35 (Martínez–Martínez), Problem 34, p. 328; Type A (ZFC)]. Does there exist a dendroid `X`
that admits a mean yet admits no continuous retraction `2^X → X`? -/
def CharatonikDendroidMeanWithoutVietorisRetraction : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsDendroid X ∧ HasMean X ∧
    ¬ ∃ r : VietorisHyperspace X → X, Continuous r ∧ ∀ (x : X) (F : VietorisHyperspace X),
      F.val = {x} → r F = x

/-- Uniform arcwise connectedness of dendroids admitting a mean [pearl-2007-open-problems-ii,
Ch. 35 (Martínez–Martínez), Problem 35, p. 328; Type A (ZFC)]. Must every dendroid admitting a
mean be uniformly arcwise connected? -/
def CharatonikDendroidWithMeanUniformlyArcwiseConnected : Prop :=
  ∀ (X : Type) [MetricSpace X], IsDendroid X → HasMean X →
    ∀ ε : ℝ, 0 < ε → ∃ n : ℕ, 0 < n ∧ ∀ e : unitInterval → X, IsEmbedding e →
      ∃ t : Fin (n + 1) → unitInterval, StrictMono t ∧
        t ⟨0, Nat.zero_lt_succ n⟩ = 0 ∧ t ⟨n, Nat.lt_succ_self n⟩ = 1 ∧
        ∀ k : Fin n, ∀ a b : unitInterval,
          t k.castSucc ≤ a → a ≤ t k.succ → t k.castSucc ≤ b → b ≤ t k.succ →
          dist (e a) (e b) < ε

/-- Existence of a mean on dendroids with the Property of Kelley [pearl-2007-open-problems-ii,
Ch. 35 (Martínez–Martínez), Problem 36, p. 328; Type A (ZFC)]. Does every dendroid with the
Property of Kelley admit a mean? -/
def CharatonikKelleyDendroidAdmitsMean : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDendroid X → HasPropertyOfKelley X → HasMean X

/-- Means implying associative means on Peano continua [pearl-2007-open-problems-ii, Ch. 35
(Martínez–Martínez), Problem 37(a), p. 329; Type A (ZFC)]. Does every locally connected metric
continuum admitting a mean also admit an associative mean? -/
def CharatonikPeanoContinuumMeanImpliesAssociativeMean : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsPeanoContinuum X → HasMean X →
    ∃ m : X × X → X, Continuous m ∧ (∀ x, m (x, x) = x) ∧
      (∀ x y, m (x, y) = m (y, x)) ∧ ∀ x y z, m (x, m (y, z)) = m (m (x, y), z)

/-- Associative means characterizing ARs among Peano continua [pearl-2007-open-problems-ii,
Ch. 35 (Martínez–Martínez), Problem 37(b), p. 329; Type A (ZFC)]. Must every locally connected
metric continuum admitting an associative mean be an absolute retract? -/
def CharatonikPeanoContinuumAssociativeMeanImpliesAr : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsPeanoContinuum X →
    (∃ m : X × X → X, Continuous m ∧ (∀ x, m (x, x) = x) ∧
      (∀ x y, m (x, y) = m (y, x)) ∧ ∀ x y z, m (x, m (y, z)) = m (m (x, y), z)) →
    IsAbsoluteRetractCompactMetric X

/-- Bell–Watson problem on means for selectible dendroids [pearl-2007-open-problems-ii, Ch. 35
(Martínez–Martínez), Problem 39(a), p. 329; Type A (ZFC)]. Does every selectible dendroid admit a
mean? -/
def BellWatsonSelectibleDendroidAdmitsMean : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDendroid X → IsSelectibleContinuum X → HasMean X

/-- Bell–Watson problem on means for contractible dendroids [pearl-2007-open-problems-ii, Ch. 35
(Martínez–Martínez), Problem 39(b), p. 329; Type A (ZFC)]. Does every contractible dendroid admit
a mean? -/
def BellWatsonContractibleDendroidAdmitsMean : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDendroid X → IsContractibleSpace X → HasMean X

/-- Planar contractible non-selectible dendroid [pearl-2007-open-problems-ii, Ch. 35
(Martínez–Martínez), Problem 41(a), p. 330; Type A (ZFC)]. Does there exist a planar contractible
dendroid that is not selectible? -/
def CharatonikPlanarContractibleNonSelectibleDendroid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsDendroid X ∧ IsPlanarSpace X ∧ IsContractibleSpace X ∧ ¬ IsSelectibleContinuum X

/-- Hereditarily contractible non-selectible dendroid [pearl-2007-open-problems-ii, Ch. 35
(Martínez–Martínez), Problem 41(b), p. 330; Type A (ZFC)]. Does there exist a hereditarily
contractible dendroid that is not selectible? -/
def CharatonikHereditarilyContractibleNonSelectibleDendroid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsDendroid X ∧ ¬ IsSelectibleContinuum X ∧
    ∀ K : Set X, IsCompact K → IsConnected K → K.Nonempty → IsContractibleSpace ↥K

/-- Contractible non-selectible fan [pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez),
Problem 41(c), p. 330; Type A (ZFC)]. Does there exist a contractible fan that is not selectible?
-/
def CharatonikContractibleNonSelectibleFan : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsFanSpace X ∧ IsContractibleSpace X ∧ ¬ IsSelectibleContinuum X

/-- Open continuous selections on finite trees [pearl-2007-open-problems-ii, Ch. 35
(Martínez–Martínez), Problem 42, p. 330; Type A (ZFC)]. Does every finite tree `X` admit an open
continuous selection on `C(X)`? -/
def MackowiakFiniteTreeAdmitsOpenSelection : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsFiniteTreeSpace X →
    ∃ s : SubcontinuumHyperspace X → X, Continuous s ∧ IsOpenMap s ∧ ∀ K, s K ∈ K.val.val

/-- Non-locally-connected dendroid admitting an open continuous selection
[pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez), Problem 43, p. 330; Type A (ZFC)]. Can a
non-locally-connected dendroid `X` admit an open continuous selection on `C(X)`? -/
def MackowiakNonLocallyConnectedDendroidOpenSelection : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsDendroid X ∧ ¬ LocallyConnectedSpace X ∧
    ∃ s : SubcontinuumHyperspace X → X, Continuous s ∧ IsOpenMap s ∧ ∀ K, s K ∈ K.val.val

/-- Selection space `Σ(D)` of a dendrite homeomorphic to `ℓ²` (`ℝ^ℕ`)
[pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez), Problem 44, p. 330; Type A (ZFC)]. For
every nondegenerate dendrite `D`, is the space `Σ(D)` of continuous selections on `C(D)` (with the
compact-open topology) homeomorphic to `ℝ^ℕ` (equivalently `ℓ²`)? -/
def MartinezDendriteSelectionSpaceHomeoHilbertSpace : Prop :=
  ∀ (D : Type) [TopologicalSpace D], DendriteSpace D → Nontrivial D →
    Nonempty ({s : C(SubcontinuumHyperspace D, D) // ∀ K, s K ∈ K.val.val} ≃ₜ (ℕ → ℝ))

/-- Common continuous model for the class of all dendroids [pearl-2007-open-problems-ii, Ch. 35
(Martínez–Martínez), Problem 45, p. 331; Type A (ZFC)]. Does there exist a dendroid `M` that maps
continuously onto every dendroid? -/
def MartinezCommonModelForDendroids : Prop :=
  ∃ (M : Type) (_ : TopologicalSpace M), IsDendroid M ∧
    ∀ (X : Type) [TopologicalSpace X], IsDendroid X →
      ∃ f : M → X, Continuous f ∧ Surjective f

/-- Common continuous model for the class of all fans [pearl-2007-open-problems-ii, Ch. 35
(Martínez–Martínez), Problem 45, p. 331; Type A (ZFC)]. Does there exist a fan `M` that maps
continuously onto every fan? -/
def MartinezCommonModelForFans : Prop :=
  ∃ (M : Type) (_ : TopologicalSpace M), IsFanSpace M ∧
    ∀ (X : Type) [TopologicalSpace X], IsFanSpace X →
      ∃ f : M → X, Continuous f ∧ Surjective f

/-- Existence of a universal fan [pearl-2007-open-problems-ii, Ch. 35 (Martínez–Martínez),
Problem 46, p. 331; Type A (ZFC)]. Does there exist a fan `U` into which every fan embeds
topologically? -/
def MartinezUniversalFan : Prop :=
  ∃ (U : Type) (_ : TopologicalSpace U), IsFanSpace U ∧
    ∀ (X : Type) [TopologicalSpace X], IsFanSpace X → ∃ e : X → U, IsEmbedding e

/-- Existence of a universal uniformly arcwise connected dendroid [pearl-2007-open-problems-ii,
Ch. 35 (Martínez–Martínez), Problem 46, p. 331; Type A (ZFC)]. Does there exist a uniformly
arcwise connected dendroid into which every uniformly arcwise connected dendroid embeds? -/
def MartinezUniversalUniformlyArcwiseConnectedDendroid : Prop :=
  ∃ (U : Type) (_ : MetricSpace U), IsDendroid U ∧ IsUniformlyPathConnected U ∧
    ∀ (X : Type) [MetricSpace X], IsDendroid X → IsUniformlyPathConnected X →
      ∃ e : X → U, IsEmbedding e

/-- Dendroid whose endpoint set is not `G_{δσδ}` [pearl-2007-open-problems-ii, Ch. 35
(Martínez–Martínez), Problem 49, p. 331; Type A (ZFC)]. Does there exist a dendroid `X` whose set
of endpoints `E(X)` fails to be a `G_{δσδ}`-set? -/
def LelekDendroidEndpointsNotGDeltaSigmaDelta : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsDendroid X ∧
    ¬ ∃ U : ℕ → ℕ → ℕ → Set X, (∀ i j k, IsOpen (U i j k)) ∧
      {p : X | IsEndpointInDendroid p} = ⋂ i, ⋃ j, ⋂ k, U i j k

/-- Preservation of planability of dendroids under open mappings [pearl-2007-open-problems-ii,
Ch. 35 (Martínez–Martínez), Problem 50, p. 331; Type A (ZFC)]. If `X` is a planar dendroid and
`f : X → Y` is an open continuous surjection onto a dendroid `Y`, must `Y` be planar? -/
def MackowiakOpenImagePlanarDendroidPlanar : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsDendroid X → IsPlanarSpace X → IsDendroid Y → Continuous f → Surjective f → IsOpenMap f →
    IsPlanarSpace Y

/-- Union of two disjoint closed shore subsets of a dendroid [pearl-2007-open-problems-ii, Ch. 35
(Martínez–Martínez), Problem 51, p. 332; Type A (ZFC)]. If `A` and `B` are disjoint closed shore
subsets of a metric dendroid `X`, must `A ∪ B` also be a shore subset of `X`? -/
def IllanesUnionTwoDisjointClosedShoreSetsIsShore : Prop :=
  ∀ (X : Type) [MetricSpace X], IsDendroid X → ∀ A B : Set X,
    IsClosed A → IsClosed B → Disjoint A B →
    (∀ ε : ℝ, 0 < ε → ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ K.Nonempty ∧
      Disjoint K A ∧ ∀ x : X, ∃ k ∈ K, dist x k < ε) →
    (∀ ε : ℝ, 0 < ε → ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ K.Nonempty ∧
      Disjoint K B ∧ ∀ x : X, ∃ k ∈ K, dist x k < ε) →
    ∀ ε : ℝ, 0 < ε → ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ K.Nonempty ∧
      Disjoint K (A ∪ B) ∧ ∀ x : X, ∃ k ∈ K, dist x k < ε

/-! ### Chapter 36: `1/2`-Homogeneous Continua (S. B. Nadler, Jr.) -/

/-- `1/2`-homogeneous indecomposable arc-like continuum [pearl-2007-open-problems-ii, Ch. 36
(Nadler), Problem 3.12, p. 339; Type A (ZFC)]. Does there exist a `1/2`-homogeneous indecomposable
chainable metric continuum? -/
def NadlerHalfHomogeneousIndecomposableChainable : Prop :=
  ∃ (X : Type) (_ : MetricSpace X),
    IsChainableContinuum X ∧ IsIndecomposableContinuum X ∧ IsHalfHomogeneous X

/-- `1/2`-homogeneous indecomposable circle-like continuum [pearl-2007-open-problems-ii, Ch. 36
(Nadler), Problem 3.13, p. 340; Type A (ZFC)]. Does there exist a `1/2`-homogeneous indecomposable
circle-like metric continuum? -/
def NadlerHalfHomogeneousIndecomposableCircleLike : Prop :=
  ∃ (X : Type) (_ : MetricSpace X),
    IsCircleLikeContinuum X ∧ IsIndecomposableContinuum X ∧ IsHalfHomogeneous X

/-- Uniqueness of the Hawaiian earring among `1/2`-homogeneous hereditarily locally connected
non-graphs [pearl-2007-open-problems-ii, Ch. 36 (Nadler), Problem 3.15, p. 340; Type A (ZFC)]. Is
the Hawaiian earring the only `1/2`-homogeneous hereditarily locally connected metric continuum
that is not a finite graph? -/
def NadlerHalfHomogeneousHereditarilyLocallyConnectedNonGraphIsHawaiianEarring : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHalfHomogeneous X →
    ¬ IsFiniteGraphSpace X →
    (∀ K : Set X, IsCompact K → IsConnected K → LocallyConnectedSpace ↥K) →
    Nonempty (X ≃ₜ HawaiianEarringSpace)

/-- `1/2`-homogeneous cones over 2- and 3-dimensional continua [pearl-2007-open-problems-ii,
Ch. 36 (Nadler), Problem 4.3, p. 341; Type A (ZFC)]. If `X` is a metric continuum of dimension
`n ∈ {2, 3}` whose cone is `1/2`-homogeneous, must `X` be homeomorphic to `[0, 1]^n` or `S^n`? -/
def NadlerHalfHomogeneousConeDimTwoOrThreeIsCellOrSphere : Prop :=
  ∀ (n : ℕ) (X : Type) [TopologicalSpace X], (n = 2 ∨ n = 3) →
    IsMetricContinuum X → CoveringDimLe n X → ¬ CoveringDimLe (n - 1) X →
    IsHalfHomogeneous (ConeSpace X) →
    Nonempty (X ≃ₜ (Fin n → unitInterval)) ∨ Nonempty (X ≃ₜ OnePoint (Fin n → ℝ))

/-- `1/2`-homogeneous cones over finite-dimensional continua as cells
[pearl-2007-open-problems-ii, Ch. 36 (Nadler), Problem 4.4, p. 341; Type A (ZFC)]. If `X` is a
finite-dimensional metric continuum whose cone is `1/2`-homogeneous, must `Cone(X)` be
homeomorphic to `[0, 1]^n` for some `n ≥ 1`? -/
def NadlerHalfHomogeneousConeFiniteDimIsCell : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → (∃ d : ℕ, CoveringDimLe d X) →
    IsHalfHomogeneous (ConeSpace X) →
    ∃ n : ℕ, 1 ≤ n ∧ Nonempty (ConeSpace X ≃ₜ (Fin n → unitInterval))

/-- Contractible continua with `1/2`-homogeneous cones as ARs [pearl-2007-open-problems-ii, Ch. 36
(Nadler), Problem 4.13, p. 342; Type A (ZFC)]. If `X` is a contractible metric continuum whose
cone is `1/2`-homogeneous, must `X` be an absolute retract? -/
def NadlerHalfHomogeneousConeContractibleImpliesAr : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsContractibleSpace X →
    IsHalfHomogeneous (ConeSpace X) → IsAbsoluteRetractCompactMetric X

/-- Continua with `1/2`-homogeneous subcontinuum hyperspaces [pearl-2007-open-problems-ii, Ch. 36
(Nadler), Problem 5.5, p. 343; Type A (ZFC)]. If `X` is a metric continuum such that `C(X)` is
`1/2`-homogeneous, must `X` be homeomorphic to `[0, 1]` or `S¹`? -/
def NadlerHalfHomogeneousHyperspaceImpliesArcOrCircle : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    IsHalfHomogeneous (SubcontinuumHyperspace X) →
    Nonempty (X ≃ₜ unitInterval) ∨ Nonempty (X ≃ₜ Circle)

/-- Finite-dimensionality of `1/2`-homogeneous hyperspaces `C(X)` [pearl-2007-open-problems-ii,
Ch. 36 (Nadler), Problem 5.8, p. 344; Type A (ZFC)]. If `X` is a metric continuum such that `C(X)`
is `1/2`-homogeneous, must `C(X)` be finite-dimensional (in fact 2-dimensional)? -/
def NadlerHalfHomogeneousHyperspaceImpliesFiniteDimHyperspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    IsHalfHomogeneous (SubcontinuumHyperspace X) →
    ∃ n : ℕ, CoveringDimLe n (SubcontinuumHyperspace X)

/-- Decomposability of continua with `1/2`-homogeneous hyperspaces [pearl-2007-open-problems-ii,
Ch. 36 (Nadler), Problem 5.8, p. 344; Type A (ZFC)]. If `X` is a metric continuum such that `C(X)`
is `1/2`-homogeneous, must `X` be decomposable? -/
def NadlerHalfHomogeneousHyperspaceImpliesDecomposable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X →
    IsHalfHomogeneous (SubcontinuumHyperspace X) → IsDecomposableContinuum X

/-- Finite-dimensional hyperspace where every singleton lies in the interior of a 2-cell
[pearl-2007-open-problems-ii, Ch. 36 (Nadler), Problem 5.10, p. 344; Type A (ZFC)]. Does there
exist a metric continuum `X` with `dim C(X) < ∞` such that every singleton `{x}` lies in the
manifold interior of some embedded 2-cell in `C(X)`? -/
def NadlerFiniteDimHyperspaceEverySingletonInTwoCellInterior : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (d : ℕ),
    IsMetricContinuum X ∧ CoveringDimLe d (SubcontinuumHyperspace X) ∧
    ∀ x : X, ∃ (e : unitInterval × unitInterval → SubcontinuumHyperspace X)
      (p : unitInterval × unitInterval),
      IsEmbedding e ∧ 0 < p.1.val ∧ p.1.val < 1 ∧ 0 < p.2.val ∧ p.2.val < 1 ∧
      (e p).val.val = {x}

/-! ### Chapter 37: Thirty Open Problems on Homogeneous Continua (J. R. Prajs) -/

/-- Simply connected homogeneous continua in `ℝ³` [pearl-2007-open-problems-ii, Ch. 37 (Prajs),
Question 2, p. 347; Type A (ZFC)]. Is every nondegenerate simply connected homogeneous continuum
in `ℝ³` homeomorphic to the 2-sphere `S²`? -/
def PrajsSimplyConnectedHomogeneousInR3IsS2 : Prop :=
  ∀ X : Set (Fin 3 → ℝ), IsSimplyConnectedContinuum ↥X → IsHomogeneousSpace ↥X →
    Nonempty (↥X ≃ₜ OnePoint (Fin 2 → ℝ))

/-- Uniform path-connectedness of path-connected homogeneous continua [pearl-2007-open-problems-ii,
Ch. 37 (Prajs), Question 4, p. 347; Type A (ZFC)]. Is every path-connected homogeneous metric
continuum uniformly path-connected? -/
def PrajsPathConnectedHomogeneousUniformlyPathConnected : Prop :=
  ∀ (X : Type) [MetricSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    PathPreconnectedSpace X → IsUniformlyPathConnected X

/-- Weak chainability of path-connected homogeneous continua [pearl-2007-open-problems-ii, Ch. 37
(Prajs), Question 5, p. 347; Type A (ZFC)]. Is every path-connected homogeneous metric continuum
weakly chainable? -/
def PrajsPathConnectedHomogeneousWeaklyChainable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    PathPreconnectedSpace X → IsWeaklyChainableContinuum X

/-- Open map with unique path lifting onto a Peano continuum for path-connected homogeneous curves
[pearl-2007-open-problems-ii, Ch. 37 (Prajs), Question 6, p. 348; Type A (ZFC)]. Does every
1-dimensional path-connected homogeneous metric continuum `X` admit an open continuous surjection
`f : X → Y` onto a locally connected metric continuum `Y` with the unique path lifting property? -/
def PrajsPathConnectedHomogeneousOpenMapUniquePathLifting : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    PathPreconnectedSpace X → CoveringDimLe 1 X → ¬ CoveringDimLe 0 X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
      IsPeanoContinuum Y ∧ Continuous f ∧ Surjective f ∧ IsOpenMap f ∧
      ∀ (γ : unitInterval → Y) (x₀ : X), Continuous γ → f x₀ = γ 0 →
        ∃! α : unitInterval → X, Continuous α ∧ α 0 = x₀ ∧ ∀ t, f (α t) = γ t

/-- Confluent graph-likeness of homogeneous curves containing an arc [pearl-2007-open-problems-ii,
Ch. 37 (Prajs), Question 7, p. 348; Type A (ZFC)]. Is every homogeneous 1-dimensional metric
continuum containing an arc confluently graph-like? -/
def PrajsHomogeneousCurveWithArcConfluentlyGraphLike : Prop :=
  ∀ (X : Type) [MetricSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    CoveringDimLe 1 X → ¬ CoveringDimLe 0 X → (∃ e : unitInterval → X, IsEmbedding e) →
    ∀ ε : ℝ, 0 < ε → ∃ (G : Type) (_ : TopologicalSpace G) (f : X → G),
      IsFiniteGraphSpace G ∧ IsConfluentMap f ∧
      ∀ y : G, ∀ x₁ x₂ : X, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε

/-- Inverse-limit covering representation for homogeneous continua with `n`-manifold neighborhood
components [pearl-2007-open-problems-ii, Ch. 37 (Prajs), Question 9, p. 348; Type A (ZFC)]. If
every point of a homogeneous metric continuum `X` has an open neighborhood whose components are
`n`-manifolds, must `X` be an inverse limit of compact `n`-manifolds with covering bonding maps? -/
def PrajsHomogeneousLocallyNManifoldComponentsInverseLimitCovering : Prop :=
  ∀ (n : ℕ) (X : Type) [TopologicalSpace X], 1 ≤ n → IsMetricContinuum X → IsHomogeneousSpace X →
    (∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, IsTopologicalNManifold n ↥(connectedComponentIn U y)) →
    ∃ (M : ℕ → Type) (_ : ∀ k, TopologicalSpace (M k)) (b : ∀ k, M (k + 1) → M k),
      (∀ k, CompactSpace (M k) ∧ IsTopologicalNManifold n (M k) ∧ IsCoveringMap (b k)) ∧
      Nonempty (X ≃ₜ {s : ∀ k, M k // ∀ k, b k (s (k + 1)) = s k})

/-- Existence of nondegenerate weakly chainable subcontinua in homogeneous continua
[pearl-2007-open-problems-ii, Ch. 37 (Prajs), Question 10, p. 348; Type A (ZFC)]. Does every
nondegenerate 1-dimensional homogeneous metric continuum contain a nondegenerate weakly chainable
subcontinuum? -/
def PrajsHomogeneousContinuumContainsWeaklyChainableSubcontinuum : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    CoveringDimLe 1 X → ¬ CoveringDimLe 0 X →
    ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ K.Nontrivial ∧ IsWeaklyChainableContinuum ↥K

/-- Arc or indecomposable subcontinuum inside every homogeneous continuum
[pearl-2007-open-problems-ii, Ch. 37 (Prajs), Question 11, p. 348; Type A (ZFC)]. Does every
nondegenerate homogeneous metric continuum contain either an embedded arc or a nondegenerate
indecomposable subcontinuum? -/
def PrajsHomogeneousContinuumContainsArcOrIndecomposable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∃ e : unitInterval → X, IsEmbedding e) ∨
    ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ IsIndecomposableContinuum ↥K

/-- Arc or proper nondegenerate terminal subcontinuum in homogeneous curves
[pearl-2007-open-problems-ii, Ch. 37 (Prajs), Question 12, p. 348; Type A (ZFC)]. Does every
homogeneous 1-dimensional metric continuum contain either an arc or a proper nondegenerate
terminal subcontinuum? -/
def PrajsHomogeneousCurveContainsArcOrTerminalSubcontinuum : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    CoveringDimLe 1 X → ¬ CoveringDimLe 0 X →
    (∃ e : unitInterval → X, IsEmbedding e) ∨
    ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ K.Nontrivial ∧ K ≠ univ ∧
      ∀ L : Set X, IsCompact L → IsConnected L → (K ∩ L).Nonempty → K ⊆ L ∨ L ⊆ K

/-- Homogeneous finite unions of indecomposable subcontinua [pearl-2007-open-problems-ii, Ch. 37
(Prajs), Question 13, p. 348; Type A (ZFC)]. If a homogeneous metric continuum `X` is a finite
union of indecomposable subcontinua, must `X` itself be indecomposable? -/
def PrajsHomogeneousFiniteUnionIndecomposableIsIndecomposable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∃ (n : ℕ) (K : Fin n → Set X),
      (∀ i, IsCompact (K i) ∧ IsConnected (K i) ∧ IsIndecomposableContinuum ↥(K i)) ∧
      ⋃ i, K i = univ) →
    IsIndecomposableContinuum X

/-- Path-connectedness of homogeneous continua with `κ(X) = 1` [pearl-2007-open-problems-ii,
Ch. 37 (Prajs), Question 14(a), p. 349; Type A (ZFC)]. If `X` is a homogeneous metric continuum in
which all nondegenerate subcontinua induce the same `K`-component equivalence relation (`κ(X) = 1`),
must `X` be path-connected? -/
def PrajsHomogeneousKappaOnePathConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∀ K₁ K₂ : Set X, IsCompact K₁ → IsConnected K₁ → K₁.Nontrivial →
      IsCompact K₂ → IsConnected K₂ → K₂.Nontrivial →
      ∀ x y : X,
        (x = y ∨ ∃ (m : ℕ) (h : Fin m → (X ≃ₜ X)),
          IsConnected (⋃ i, h i '' K₁) ∧ x ∈ (⋃ i, h i '' K₁) ∧ y ∈ (⋃ i, h i '' K₁)) ↔
        (x = y ∨ ∃ (m : ℕ) (h : Fin m → (X ≃ₜ X)),
          IsConnected (⋃ i, h i '' K₂) ∧ x ∈ (⋃ i, h i '' K₂) ∧ y ∈ (⋃ i, h i '' K₂))) →
    PathPreconnectedSpace X

/-- Local connectedness of homogeneous continua with `κ(X) = 1` [pearl-2007-open-problems-ii,
Ch. 37 (Prajs), Question 14(b), p. 349; Type A (ZFC)]. If `X` is a homogeneous metric continuum
with `κ(X) = 1`, must `X` be locally connected? -/
def PrajsHomogeneousKappaOneLocallyConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∀ K₁ K₂ : Set X, IsCompact K₁ → IsConnected K₁ → K₁.Nontrivial →
      IsCompact K₂ → IsConnected K₂ → K₂.Nontrivial →
      ∀ x y : X,
        (x = y ∨ ∃ (m : ℕ) (h : Fin m → (X ≃ₜ X)),
          IsConnected (⋃ i, h i '' K₁) ∧ x ∈ (⋃ i, h i '' K₁) ∧ y ∈ (⋃ i, h i '' K₁)) ↔
        (x = y ∨ ∃ (m : ℕ) (h : Fin m → (X ≃ₜ X)),
          IsConnected (⋃ i, h i '' K₂) ∧ x ∈ (⋃ i, h i '' K₂) ∧ y ∈ (⋃ i, h i '' K₂))) →
    LocallyConnectedSpace X

/-- Dichotomy between filament additivity and filament connectedness [pearl-2007-open-problems-ii,
Ch. 37 (Prajs), Question 15, p. 352; Type A (ZFC)]. Is every homogeneous metric continuum either
filament additive or filament connected? -/
def PrajsHomogeneousFilamentAdditiveOrFilamentConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∀ F₁ F₂ : Set X, IsFilamentSubcontinuum F₁ → IsFilamentSubcontinuum F₂ →
      (F₁ ∩ F₂).Nonempty → IsFilamentSubcontinuum (F₁ ∪ F₂)) ∨
    (∀ x y : X, ∃ F : Set X, IsFilamentSubcontinuum F ∧ x ∈ F ∧ y ∈ F)

/-- Heredity of almost-filament subcontinua in homogeneous continua [pearl-2007-open-problems-ii,
Ch. 37 (Prajs), Question 16, p. 352; Type A (ZFC)]. In a homogeneous metric continuum, is every
subcontinuum of an almost filament subcontinuum almost filament? -/
def PrajsSubcontinuumOfAlmostFilamentIsAlmostFilament : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    ∀ K L : SubcontinuumHyperspace X,
      IsAlmostFilamentSubcontinuum L → K.val.val ⊆ L.val.val → IsAlmostFilamentSubcontinuum K

/-- Dense filament composants forcing the whole continuum to be almost filament
[pearl-2007-open-problems-ii, Ch. 37 (Prajs), Question 17, p. 352; Type A (ZFC)]. If `X` is a
homogeneous metric continuum whose filament composants are dense, must `X` itself be an almost
filament element of `C(X)`? -/
def PrajsDenseFilamentComposantsImpliesAlmostFilament : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∀ x : X, Dense (FilamentComposant x)) →
    ∀ top : SubcontinuumHyperspace X, top.val.val = univ → IsAlmostFilamentSubcontinuum top

/-- Meagreness of filament composants inside their closures [pearl-2007-open-problems-ii, Ch. 37
(Prajs), Question 18, p. 352; Type A (ZFC)]. In a homogeneous metric continuum `X`, is every
filament composant `Fcs(x)` a meagre (first-category) subset of `closure (Fcs(x))`? -/
def PrajsFilamentComposantMeagreInClosure : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    ∀ x : X, IsMeagre ((Subtype.val : ↥(closure (FilamentComposant x)) → X) ⁻¹' FilamentComposant x)

/-- Nondegenerate subcontinuum preserving filament unions in non-locally-connected homogeneous
continua [pearl-2007-open-problems-ii, Ch. 37 (Prajs), Question 19, p. 353; Type A (ZFC)]. Does
every non-locally-connected homogeneous metric continuum contain a nondegenerate subcontinuum `K`
such that `K ∪ F` is filament for every filament subcontinuum `F` meeting `K`? -/
def PrajsHomogeneousNonLcSubcontinuumPreservingFilamentUnion : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    ¬ LocallyConnectedSpace X →
    ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ K.Nontrivial ∧
      ∀ F : Set X, IsFilamentSubcontinuum F → (K ∩ F).Nonempty → IsFilamentSubcontinuum (K ∪ F)

/-- Projections of filament subcontinua in products of homogeneous continua
[pearl-2007-open-problems-ii, Ch. 37 (Prajs), Question 20, p. 353; Type A (ZFC)]. For homogeneous
metric continua `X, Y` and a filament subcontinuum `F ⊆ X × Y`, must either `π_X(F)` be almost
filament in `X` or `π_Y(F)` be almost filament in `Y`? -/
def PrajsProductFilamentSubcontinuumProjectionAlmostFilament : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    IsMetricContinuum X → IsHomogeneousSpace X → IsMetricContinuum Y → IsHomogeneousSpace Y →
    ∀ F : Set (X × Y), IsFilamentSubcontinuum F →
      (∃ A : SubcontinuumHyperspace X, A.val.val = Prod.fst '' F ∧ IsAlmostFilamentSubcontinuum A) ∨
      (∃ B : SubcontinuumHyperspace Y, B.val.val = Prod.snd '' F ∧ IsAlmostFilamentSubcontinuum B)

/-- Minimal ample subcontinuum with nonempty interior implying indecomposability
[pearl-2007-open-problems-ii, Ch. 37 (Prajs), Question 22, p. 353; Type A (ZFC)]. If a homogeneous
metric continuum has a minimal ample subcontinuum with nonempty interior, must it be
indecomposable? -/
def PrajsMinimalAmpleNonemptyInteriorImpliesIndecomposable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∃ A : Set X, IsMinimalAmpleSubcontinuum A ∧ (interior A).Nonempty) →
    IsIndecomposableContinuum X

/-- Finite co-filament set implying indecomposability [pearl-2007-open-problems-ii, Ch. 37
(Prajs), Question 23, p. 353; Type A (ZFC)]. If a homogeneous metric continuum `X` has a finite
co-filament subset `C` (every subcontinuum of `X \ C` is filament), must `X` be indecomposable? -/
def PrajsFiniteCofilamentSetImpliesIndecomposable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∃ C : Set X, C.Finite ∧ ∀ F : Set X,
      IsCompact F → IsConnected F → F.Nonempty → F ⊆ Cᶜ → IsFilamentSubcontinuum F) →
    IsIndecomposableContinuum X

/-- Indecomposable subcontinuum with nonempty interior as a minimal ample subcontinuum
[pearl-2007-open-problems-ii, Ch. 37 (Prajs), Question 24, p. 353; Type A (ZFC)]. Must every
indecomposable subcontinuum with nonempty interior of a homogeneous metric continuum be a minimal
ample subcontinuum? -/
def PrajsIndecomposableNonemptyInteriorIsMinimalAmple : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    ∀ Y : Set X, IsCompact Y → IsConnected Y → IsIndecomposableContinuum ↥Y →
      (interior Y).Nonempty → IsMinimalAmpleSubcontinuum Y

/-- Infinite closed co-filament sets forcing minimal ample subcontinua to have empty interior
[pearl-2007-open-problems-ii, Ch. 37 (Prajs), Question 25, p. 354; Type A (ZFC)]. If every closed
co-filament subset of a homogeneous metric continuum `X` is infinite, must every minimal ample
subcontinuum of `X` have empty interior? -/
def PrajsInfiniteClosedCofilamentImpliesMinimalAmpleEmptyInterior : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∀ C : Set X, IsClosed C →
      (∀ F : Set X, IsCompact F → IsConnected F → F.Nonempty → F ⊆ Cᶜ → IsFilamentSubcontinuum F) →
      C.Infinite) →
    ∀ A : Set X, IsMinimalAmpleSubcontinuum A → interior A = ∅

/-- Indecomposable minimal ample subcontinua implying filament additivity
[pearl-2007-open-problems-ii, Ch. 37 (Prajs), Question 26, p. 354; Type A (ZFC)]. If every minimal
ample subcontinuum of a homogeneous metric continuum `X` is indecomposable, must `X` be filament
additive? -/
def PrajsIndecomposableMinimalAmpleImpliesFilamentAdditive : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∀ A : Set X, IsMinimalAmpleSubcontinuum A → IsIndecomposableContinuum ↥A) →
    ∀ F₁ F₂ : Set X, IsFilamentSubcontinuum F₁ → IsFilamentSubcontinuum F₂ →
      (F₁ ∩ F₂).Nonempty → IsFilamentSubcontinuum (F₁ ∪ F₂)

/-- Ample subcontinua as a deformation retract of `C(X)` [pearl-2007-open-problems-ii, Ch. 37
(Prajs), Question 27, p. 354; Type A (ZFC)]. For every homogeneous metric continuum `X`, is the
subspace `A(X)` of ample subcontinua a strong deformation retract of `C(X)`? -/
def PrajsAmpleSubcontinuaDeformationRetractOfHyperspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    let AmpleSet : Set (SubcontinuumHyperspace X) := {K | IsAmpleSubcontinuum K.val.val}
    ∃ H : SubcontinuumHyperspace X × unitInterval → SubcontinuumHyperspace X,
      Continuous H ∧ (∀ K, H (K, 0) = K) ∧ (∀ K, H (K, 1) ∈ AmpleSet) ∧
      ∀ K ∈ AmpleSet, ∀ t : unitInterval, H (K, t) = K

/-- Closed collection of minimal ample subcontinua forming a partition [pearl-2007-open-problems-ii,
Ch. 37 (Prajs), Question 28, p. 354; Type A (ZFC)]. If the collection `A₀(X)` of minimal ample
subcontinua of a homogeneous metric continuum `X` is closed in `C(X)`, must `A₀(X)` partition `X`?
-/
def PrajsClosedMinimalAmpleCollectionIsPartition : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    let A0 : Set (SubcontinuumHyperspace X) := {K | IsMinimalAmpleSubcontinuum K.val.val}
    IsClosed A0 →
    (⋃ K ∈ A0, K.val.val = univ) ∧
    ∀ K₁ ∈ A0, ∀ K₂ ∈ A0, K₁ ≠ K₂ → Disjoint K₁.val.val K₂.val.val

/-- Ample locally connected subcontinuum implying path-connectedness [pearl-2007-open-problems-ii,
Ch. 37 (Prajs), Question 29, p. 354; Type A (ZFC)]. If a homogeneous metric continuum `X` contains
an ample locally connected subcontinuum, must `X` be path-connected? -/
def PrajsAmpleLocallyConnectedSubcontinuumImpliesPathConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∃ A : Set X, IsAmpleSubcontinuum A ∧ LocallyConnectedSpace ↥A) →
    PathPreconnectedSpace X

/-- Inverse-limit covering representation for micro-locally connected homogeneous continua
[pearl-2007-open-problems-ii, Ch. 37 (Prajs), Question 30, p. 354; Type A (ZFC)]. Must every
micro-locally connected homogeneous metric continuum be homeomorphic to an inverse limit of
locally connected metric continua with covering bonding maps? -/
def PrajsMicroLocallyConnectedHomogeneousInverseLimitCovering : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∀ p : X, ∃ U : Set X, IsOpen U ∧ p ∈ U ∧
      ∀ V : Set X, IsOpen V → p ∈ V →
        ∃ C : Set X, C ⊆ V ∩ connectedComponentIn U p ∧ IsConnected C ∧
          ∃ W : Set X, IsOpen W ∧ p ∈ W ∧ W ∩ connectedComponentIn U p ⊆ C) →
    ∃ (Y : ℕ → Type) (_ : ∀ k, TopologicalSpace (Y k)) (b : ∀ k, Y (k + 1) → Y k),
      (∀ k, IsPeanoContinuum (Y k) ∧ IsCoveringMap (b k)) ∧
      Nonempty (X ≃ₜ {s : ∀ k, Y k // ∀ k, b k (s (k + 1)) = s k})

end TopologyByExample.OpenProblems.Opit2Ch18To37
