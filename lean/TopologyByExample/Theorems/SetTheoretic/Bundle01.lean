/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Order
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.Cofinal
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.SetTheory.Ordinal.Family
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.Maps.Basic
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Piecewise
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.PerfectlyNormal
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Spaces.NovakInvolution
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.SetTheoretic.Bundle01`

Consolidated from 34 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CardinalInvariantDefinitions
section _Consolidated_001

/-!
# Cardinal invariants of a topology

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems

universe u

/-- The *pseudocharacter* `ψ(X)` (for `T₁` spaces): minimum `κ` such that every singleton is
an intersection of at most `κ` open sets. -/
noncomputable def topPseudocharacter (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ x : X, sInf {κ : Cardinal.{u} | ∃ 𝒰 : Set (Set X),
    (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x} ∧ #𝒰 = κ}

/-- The *tightness* `t(X)`: minimum `κ` such that `x ∈ closure A` implies `x ∈ closure B` for
some `B ⊆ A` with `#B ≤ κ`. -/
noncomputable def topTightness (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∀ (A : Set X) (x : X), x ∈ closure A →
    ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B}

/-- The *Lindelöf degree* `L(X)`: minimum `κ` such that every open cover has a subcover of
cardinality at most `κ`. -/
noncomputable def topLindelofDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 ⊆ 𝒰, #𝒱 ≤ κ ∧ ⋃₀ 𝒱 = univ}

/-- The *`π`-character* `πχ(x, X)` at `x : X`: minimum cardinality of a local `π`-base at `x`. -/
noncomputable def topPiCharacterAt (X : Type u) [TopologicalSpace X] (x : X) : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ P : Set (Set X),
    (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
    (∀ V, IsOpen V → x ∈ V → ∃ U ∈ P, U ⊆ V) ∧ #P = κ}

/-- The *`π`-character* `πχ(X) = sup_{x ∈ X} πχ(x, X)`. -/
noncomputable def topPiCharacter (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ x : X, topPiCharacterAt X x

/-- The *weight* `w(X)` of a topological space: the minimum cardinality of a topological basis
(the raw, unfloored cardinal given by `sInf`). -/
noncomputable def topWeight (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ}

/-- The *cellularity* `c(X)` (Souslin number): the supremum of cardinalities of pairwise
disjoint families of nonempty open sets. -/
noncomputable def topCellularity (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sSup {κ : Cardinal.{u} | ∃ 𝒰 : Set (Set X),
    (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ}

/-- The *extent* `e(X)`: supremum of cardinalities of closed discrete subspaces of `X`. -/
noncomputable def topExtent (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sSup {κ : Cardinal.{u} | ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ #D = κ}

end TopologyByExample.OpenProblems

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CardinalityAlephOne
section _Consolidated_002

/-!
# Spaces of cardinality aleph one

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample.CardinalityAlephOne

universe u v
variable {X : Type u} {Y : Type v}

/-- Homeomorphisms preserve cardinality aleph one. -/
theorem invariant [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    #X = aleph 1 ↔ #Y = aleph 1 := by
  have h : (lift.{v} #X = lift.{v} (aleph.{u} 1)) ↔
      (lift.{u} #Y = lift.{u} (aleph.{v} 1)) := by
    rw [e.toEquiv.lift_cardinal_eq, lift_aleph, lift_aleph, Ordinal.lift_one, Ordinal.lift_one]
  simpa only [lift_inj] using h

/-- A set of cardinality aleph one is uncountable. -/
theorem not_countable (h : #X = aleph 1) : ¬ Countable X := by
  rw [← mk_le_aleph0_iff, h]
  exact aleph0_lt_aleph_one.not_ge

/-- A set of cardinality aleph one has size at most continuum. -/
theorem atMostContinuum (h : #X = aleph 1) : #X ≤ 𝔠 :=
  h.le.trans aleph_one_le_continuum

/-- Adding a single point preserves cardinality aleph one. -/
theorem onePoint (h : #X = aleph 1) : #(OnePoint X) = aleph 1 := by
  change #(Option X) = aleph 1
  rw [mk_option, h]
  exact add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))

/-- A product of two sets of size aleph one has size aleph one. -/
theorem prod (h : #X = aleph 1) (k : #Y = aleph 1) : #(X × Y) = aleph 1 := by
  rw [mk_prod, h, k, lift_aleph, lift_aleph, Ordinal.lift_one, Ordinal.lift_one,
    mul_eq_self (aleph0_le_aleph _)]

/-- Multiplication by a nonempty countable set preserves cardinality aleph one. -/
theorem prod_countable (h : #X = aleph 1) (k : Countable Y) :
    IsEmpty Y ∨ #(X × Y) = aleph 1 := by
  rcases isEmpty_or_nonempty Y with he | hn
  · exact .inl he
  right
  rw [mk_prod, h, lift_aleph, Ordinal.lift_one]
  exact mul_eq_left (aleph0_le_aleph _)
    ((show lift.{u} #Y ≤ ℵ₀ by simp).trans (aleph0_le_aleph _)) (by simp [mk_ne_zero Y])

/-- Aleph two strictly exceeds aleph one. -/
theorem ne_of_alephTwo (h : #X = aleph 2) : #X ≠ aleph 1 := by
  rw [h]
  exact (aleph.strictMono one_lt_two).ne'

/-- A power set of a set of size aleph one has larger cardinality. -/
theorem ne_of_power (h : #X = 2 ^ aleph 1) : #X ≠ aleph 1 := by
  rw [h]
  exact (cantor _).ne'

/-- The cardinality of sequences of elements of aleph omega exceeds aleph one. -/
theorem ne_of_sequences (h : #X = aleph Ordinal.omega0 ^ ℵ₀) : #X ≠ aleph 1 := by
  rw [h]
  exact ((aleph.strictMono Ordinal.one_lt_omega0).trans_le (self_le_power _ one_le_aleph0)).ne'

end TopologyByExample.CardinalityAlephOne

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.ChartCardinality
section _Consolidated_003

/-!
# Cardinality predicates from the book charts

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample

universe u v

/-- The underlying set has cardinality strictly smaller than the continuum. -/
def CardinalityLessThanContinuum (X : Type u) : Prop := #X < 𝔠

/-- The underlying set has cardinality equal to the continuum. -/
def CardinalityContinuum (X : Type u) : Prop := #X = 𝔠

/-- The underlying set has cardinality at most the cardinality of the power set of the reals. -/
def CardinalityAtMostTwoToContinuum (X : Type u) : Prop := #X ≤ 2 ^ 𝔠

variable {X : Type u} {Y : Type v}

/-- Every countable set has cardinality smaller than the continuum. -/
theorem countable_cardinalityLessThanContinuum [Countable X] :
    CardinalityLessThanContinuum X :=
  mk_le_aleph0.trans_lt aleph0_lt_continuum

/-- A cardinal smaller than the continuum is at most two to the continuum. -/
theorem cardinalityLessThanContinuum_atMost (h : CardinalityLessThanContinuum X) :
    CardinalityAtMostTwoToContinuum X :=
  h.le.trans (cantor 𝔠).le

/-- A set of continuum cardinality has cardinality at most two to the continuum. -/
theorem cardinalityContinuum_atMost (h : CardinalityContinuum X) :
    CardinalityAtMostTwoToContinuum X := by
  change #X ≤ 2 ^ 𝔠
  rw [h]
  exact (cantor 𝔠).le

/-- Continuum cardinality excludes cardinality smaller than the continuum. -/
theorem cardinalityContinuum_not_less (h : CardinalityContinuum X) :
    ¬ CardinalityLessThanContinuum X := by
  change ¬ #X < 𝔠
  rw [h]
  exact lt_irrefl _

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- Cardinality smaller than the continuum is invariant under homeomorphism. -/
theorem cardinalityLessThanContinuum_iff (e : X ≃ₜ Y) :
    CardinalityLessThanContinuum X ↔ CardinalityLessThanContinuum Y := by
  have h := e.toEquiv.lift_cardinal_eq
  simpa [CardinalityLessThanContinuum] using
    (show (lift.{v} #X < 𝔠) ↔ (lift.{u} #Y < 𝔠) by rw [h])

/-- Continuum cardinality is invariant under homeomorphism. -/
theorem cardinalityContinuum_iff (e : X ≃ₜ Y) :
    CardinalityContinuum X ↔ CardinalityContinuum Y := by
  have h := e.toEquiv.lift_cardinal_eq
  have h' : (lift.{v} #X = lift.{v} (𝔠 : Cardinal.{u})) ↔
      (lift.{u} #Y = lift.{u} (𝔠 : Cardinal.{v})) := by
    simp only [lift_continuum]
    rw [h]
  simpa only [lift_inj, CardinalityContinuum] using h'

/-- Cardinality at most two to the continuum is invariant under homeomorphism. -/
theorem cardinalityAtMostTwoToContinuum_iff (e : X ≃ₜ Y) :
    CardinalityAtMostTwoToContinuum X ↔ CardinalityAtMostTwoToContinuum Y := by
  have h := e.toEquiv.lift_cardinal_eq
  have h' : (lift.{v} #X ≤ lift.{v} (2 ^ 𝔠 : Cardinal.{u})) ↔
      (lift.{u} #Y ≤ lift.{u} (2 ^ 𝔠 : Cardinal.{v})) := by
    simp only [lift_power, lift_ofNat, lift_continuum]
    rw [h]
  simpa only [lift_le, CardinalityAtMostTwoToContinuum] using h'

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CardinalityBounds
section _Consolidated_004

/-!
# Cardinal bounds from countability and separation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Cardinal Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- A second countable T0 space has cardinality at most continuum. -/
theorem cardinal_mk_le_continuum_of_secondCountable_t0
    [SecondCountableTopology X] [T0Space X] : #X ≤ 𝔠 := by
  obtain ⟨b, hbc, _, hb⟩ := TopologicalSpace.exists_countable_basis X
  let : Countable b := hbc.to_subtype
  let f : X → Set b := fun x => {s | x ∈ (s : Set X)}
  have hf : Function.Injective f := by
    intro x y hxy
    apply hb.eq_iff.mpr
    intro s hs
    exact Set.ext_iff.mp hxy ⟨s, hs⟩
  calc
    #X ≤ #(Set b) := mk_le_of_injective hf
    _ = 2 ^ #b := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

/-- A separable Hausdorff space has cardinality at most two to continuum. -/
theorem cardinalityAtMostTwoToContinuum_of_separable_t2
    [TopologicalSpace.SeparableSpace X] [T2Space X] : CardinalityAtMostTwoToContinuum X := by
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense X
  let : Countable D := hDc.to_subtype
  let f : X → Set (Set D) := fun x => {s | x ∈ closure (Subtype.val '' s)}
  have hf : Function.Injective f := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hne
    let s : Set D := Subtype.val ⁻¹' U
    have hs : Subtype.val '' s = U ∩ D := by ext z; simp [s, and_comm]
    have hx : s ∈ f x := by
      change x ∈ closure (Subtype.val '' s)
      rw [hs]
      exact hDd.open_subset_closure_inter hU hxU
    have hy : y ∈ closure (Subtype.val '' s) := (Set.ext_iff.mp hxy s).mp hx
    obtain ⟨z, hzV, hz⟩ := mem_closure_iff.mp hy V hV hyV
    rw [hs] at hz
    exact Set.disjoint_left.mp hUV hz.1 hzV
  change #X ≤ 2 ^ 𝔠
  calc
    #X ≤ #(Set (Set D)) := mk_le_of_injective hf
    _ = (2 : Cardinal) ^ ((2 : Cardinal) ^ #D) := by rw [mk_set, mk_set]
    _ ≤ (2 : Cardinal) ^ ((2 : Cardinal) ^ ℵ₀) := power_le_power_left two_ne_zero
      (power_le_power_left two_ne_zero mk_le_aleph0)
    _ = 2 ^ 𝔠 := by rw [two_power_aleph0]

/-- The second countable T0 bound implies the larger chart bound. -/
theorem cardinalityAtMostTwoToContinuum_of_secondCountable_t0
    [SecondCountableTopology X] [T0Space X] : CardinalityAtMostTwoToContinuum X :=
  cardinal_mk_le_continuum_of_secondCountable_t0.trans (cantor 𝔠).le

/-- A second countable T0 space not smaller than continuum has exactly that cardinality. -/
theorem cardinalityContinuum_of_secondCountable_t0_not_less
    [SecondCountableTopology X] [T0Space X] (h : ¬ CardinalityLessThanContinuum X) :
    CardinalityContinuum X :=
  le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 (not_lt.mp h)

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.ClosedDiscreteNaturals
section _Consolidated_005

/-!
# Closed copies of the naturals from failure of countable compactness

A T1 space that is not countably compact has an infinite set without an
accumulation point. Every subset of that set is closed. Selecting a countably
infinite subset therefore gives a closed embedding of the discrete naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- Failure of countable compactness in a T1 space supplies a closed discrete
copy of the naturals. -/
theorem exists_isClosedEmbedding_nat_of_not_countablyCompact
    {X : Type*} [TopologicalSpace X] [T1Space X] (hX : ¬CountablyCompactSpace X) :
    ∃ f : ℕ → X, IsClosedEmbedding f := by
  classical
  have hex : ∃ S : Set X, S.Infinite ∧ ∀ x, ¬AccPt x (𝓟 S) := by
    by_contra! hn
    apply hX
    apply isCountablyCompact_univ_iff.1
    apply isCountablyCompact_iff_infinite_subset_has_accPt.2
    intro S _ hS
    obtain ⟨x, hx⟩ := hn S hS
    exact ⟨x, mem_univ x, hx⟩
  obtain ⟨S, hS, hno⟩ := hex
  let : Infinite S := hS.to_subtype
  let e : ℕ ↪ S := Infinite.natEmbedding S
  let f : ℕ → X := fun n ↦ (e n).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have hclosed (A : Set X) (hAS : A ⊆ S) : IsClosed A := by
    apply isClosed_iff_accPt.2
    intro x hx
    exact False.elim (hno x (hx.mono (principal_mono.2 hAS)))
  refine ⟨f, .of_continuous_injective_isClosedMap continuous_of_discreteTopology hf ?_⟩
  intro A _
  apply hclosed
  rintro _ ⟨n, _, rfl⟩
  exact (e n).property

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.ClosedDiscreteSubset
section _Consolidated_006

/-!
# Closed discrete subsets of noncompact Lindelöf spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Filter Topology
namespace TopologyByExample

/-- A noncompact Lindelöf T₁ space contains an infinite closed discrete subset. -/
theorem exists_infinite_closed_discrete_of_not_compact
    (X : Type*) [TopologicalSpace X] [T1Space X] [LindelofSpace X]
    (h : ¬ CompactSpace X) :
    ∃ D : Set X, D.Infinite ∧ IsClosed D ∧ IsDiscrete D := by
  have hn : ¬ IsCountablyCompact (Set.univ : Set X) := by
    intro hc
    exact h ⟨isLindelof_univ.isCompact hc⟩
  rw [isCountablyCompact_iff_infinite_subset_has_accPt] at hn
  push Not at hn
  obtain ⟨D, _, hD, ha⟩ := hn
  refine ⟨D, hD, ?_⟩
  apply compl_mem_codiscrete_iff.mp
  rw [mem_codiscrete_accPt]
  simpa using fun x => ha x (Set.mem_univ x)

/-- The closed discrete subset may be chosen countable and to contain a prescribed point. -/
theorem exists_countable_infinite_closed_discrete_containing
    {X : Type*} [TopologicalSpace X] [T1Space X] [LindelofSpace X]
    (h : ¬ CompactSpace X) (p : X) :
    ∃ A : Set X, p ∈ A ∧ A.Countable ∧ A.Infinite ∧ IsClosed A ∧ IsDiscrete A := by
  obtain ⟨D, hD, hc, hd⟩ := exists_infinite_closed_discrete_of_not_compact X h
  obtain ⟨E, hED, hEc, hEi⟩ := hD.exists_subset_countable_infinite
  have hEclosed := isClosed_of_subset_discrete_closed hED hd hc
  have hEdiscrete := hd.mono hED
  refine ⟨{p} ∪ E, by simp, (Set.countable_singleton p).union hEc,
    hEi.mono Set.subset_union_right, isClosed_singleton.union hEclosed, ?_⟩
  exact (Set.subsingleton_singleton.isDiscrete).union hEdiscrete
    isClosed_singleton hEclosed

/-- A discrete subset of a perfect space has empty interior. -/
theorem interior_eq_empty_of_isDiscrete
    {X : Type*} [TopologicalSpace X] [PerfectSpace X]
    {A : Set X} (hA : IsDiscrete A) : interior A = ∅ := by
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨U, hU, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hA x
    (interior_subset hx)
  have he' : U ∩ interior A = {x} := by
    apply Set.Subset.antisymm
    · exact (Set.inter_subset_inter_right _ interior_subset).trans he.le
    · rw [Set.singleton_subset_iff]
      exact ⟨(he.ge (Set.mem_singleton x)).1, hx⟩
  exact not_isOpen_singleton x (he' ▸ hU.inter isOpen_interior)

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.ContinuousMapSecondCountable
section _Consolidated_007

/-!
# Countability of spaces of continuous maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
namespace TopologyByExample
open TopologicalSpace

/-- Continuous maps from a locally compact second-countable space to a second-countable
space form a second-countable separable space in the compact-open topology. -/
theorem continuousMap_secondCountable_separable {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [SecondCountableTopology X]
    [LocallyCompactSpace X] [SecondCountableTopology Y] :
    SecondCountableTopology C(X, Y) ∧ SeparableSpace C(X, Y) :=
  ⟨inferInstance, inferInstance⟩

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CountableComplementDense
section _Consolidated_008

/-!
# Complements of countable sets in Baire spaces without isolated points

* `TopologyByExample.dense_compl_of_countable_of_baireSpace`: in a Baire `T₁` space without
  isolated points, the complement of a countable set is dense.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a Baire `T₁` space without isolated points, the complement of a countable set is
dense. -/
theorem dense_compl_of_countable_of_baireSpace [T1Space X] [BaireSpace X] [PerfectSpace X]
    {D : Set X} (hD : D.Countable) : Dense Dᶜ := by
  have h : Dᶜ = ⋂ d ∈ D, ({d}ᶜ : Set X) := by
    ext x
    simp only [mem_compl_iff, mem_iInter, mem_singleton_iff]
    exact ⟨fun hx d hd hxd ↦ hx (hxd ▸ hd), fun hx hxD ↦ hx x hxD rfl⟩
  rw [h]
  exact dense_biInter_of_isOpen (fun _ _ ↦ isOpen_compl_singleton) hD
    fun d _ ↦ dense_compl_singleton d

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.CountableEndomorphisms
section _Consolidated_009

/-!
# Spaces with countably many continuous self-maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- There are at most countably many continuous endomorphisms of the space. -/
class CountableEndomorphisms (X : Type*) [TopologicalSpace X] : Prop where
  /-- Countability of the set of continuous self-maps. -/
  out : Countable C(X, X)

/-- Conjugation identifies the sets of continuous self-maps. -/
theorem Homeomorph.countableEndomorphisms_iff (e : X ≃ₜ Y) :
    CountableEndomorphisms X ↔ CountableEndomorphisms Y := by
  let f := e.continuousMapCongr e
  constructor
  · intro h
    have := h.out
    exact ⟨f.symm.injective.countable⟩
  · intro h
    have := h.out
    exact ⟨f.injective.countable⟩

/-- On a finite space there are only finitely many functions to begin with. -/
theorem countableEndomorphisms_of_finite [Finite X] : CountableEndomorphisms X :=
  ⟨Function.Injective.countable (f := fun f : C(X, X) ↦ (f : X → X))
    (fun _ _ h ↦ DFunLike.coe_injective h)⟩

/-- Constant maps detect every point. -/
theorem countable_of_countableEndomorphisms [h : CountableEndomorphisms X] : Countable X := by
  have := h.out
  exact Function.Injective.countable (f := ContinuousMap.const X)
    (fun x _ he ↦ DFunLike.congr_fun he x)

/-- Homeomorphisms form a subset of the continuous self-maps. -/
theorem countableHomeos_of_countableEndomorphisms [h : CountableEndomorphisms X] :
    CountableHomeomorphismGroup X := by
  have := h.out
  exact ⟨Function.Injective.countable (f := fun g : X ≃ₜ X ↦ g.toContinuousMap)
    (fun _ _ he ↦ Homeomorph.ext fun x ↦ DFunLike.congr_fun he x)⟩

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.CountableExtent
section _Consolidated_010

/-!
# Countable extent

A topological space has *countable extent* if every uncountable subset has an accumulation
point; equivalently, every closed discrete subset is countable. We state it as
`∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)`.

## Main statements

* `TopologyByExample.isClosed_and_isDiscrete_iff_forall_not_accPt`: a set is closed and discrete
  iff it has no accumulation point.
* `TopologyByExample.countableExtent_iff`: the two forms of countable extent agree.
* `TopologyByExample.countableExtent_of_lindelofSpace`: a Lindelöf space has countable extent.
* `TopologyByExample.countable_of_countableExtent`: a discrete space with countable extent is
  countable.

## Tags

extent, closed discrete set, accumulation point, Lindelöf

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A set is closed and discrete if and only if no point is an accumulation point of it. -/
theorem isClosed_and_isDiscrete_iff_forall_not_accPt {s : Set X} :
    IsClosed s ∧ IsDiscrete s ↔ ∀ x, ¬AccPt x (𝓟 s) := by
  rw [isClosed_and_discrete_iff]
  refine forall_congr' fun x ↦ ?_
  rw [AccPt, not_neBot, disjoint_iff]

/-- Every uncountable set has an accumulation point if and only if every closed discrete set is
countable. -/
theorem countableExtent_iff :
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ↔
      ∀ s : Set X, IsClosed s → IsDiscrete s → s.Countable := by
  refine forall_congr' fun s ↦ ?_
  rw [not_imp_comm, not_exists, ← isClosed_and_isDiscrete_iff_forall_not_accPt, and_imp]

/-- A Lindelöf space has countable extent: a closed discrete subset of it is Lindelöf and
discrete, hence countable. -/
theorem countableExtent_of_lindelofSpace [LindelofSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  countableExtent_iff.2 fun _ hc hd ↦ hc.isLindelof.countable_of_isDiscrete hd

/-- A discrete space with countable extent is countable, the whole space being closed and
discrete. -/
theorem countable_of_countableExtent [DiscreteTopology X]
    (h : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : Countable X :=
  countable_univ_iff.1 (countableExtent_iff.1 h _ isClosed_univ IsDiscrete.univ)

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.CountableExtentCover
section _Consolidated_011

/-!
# Countable covers by countably compact sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- A countable union of countably compact sets has countable extent. -/
theorem countableExtent_of_countable_countablyCompact_cover {X ι : Type*}
    [TopologicalSpace X] [Countable ι] (K : ι → Set X)
    (hK : ∀ i, IsCountablyCompact (K i)) (hcover : ⋃ i, K i = univ) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_iff.2
  intro s hs hd
  have hn := isClosed_and_isDiscrete_iff_forall_not_accPt.1 ⟨hs, hd⟩
  have hf (i : ι) : (s ∩ K i).Finite := by
    by_contra h
    obtain ⟨x, _, hx⟩ := (hK i).exists_accPt_of_infinite inter_subset_right h
    exact hn x (hx.mono (principal_mono.mpr inter_subset_left))
  have he : s = ⋃ i, s ∩ K i := by rw [← inter_iUnion, hcover, inter_univ]
  rw [he]
  exact countable_iUnion fun i ↦ (hf i).countable

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.CountableExtentRemainders
section _Consolidated_012

/-!
# Countable extent from a countably compact part and Lindelöf remainder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- A countably compact subset with Lindelöf complement gives countable extent. -/
theorem countableExtent_of_countablyCompact_of_lindelof_compl {X : Type*}
    [TopologicalSpace X] {K : Set X} (hK : IsCountablyCompact K)
    (hL : IsLindelof Kᶜ) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_iff.2
  intro s hs hd
  have hf : (s ∩ K).Finite := by
    by_contra h
    obtain ⟨x, _, hx⟩ := hK.exists_accPt_of_infinite inter_subset_right h
    exact isClosed_and_isDiscrete_iff_forall_not_accPt.1 ⟨hs, hd⟩ x
      (hx.mono (principal_mono.mpr inter_subset_left))
  have hc : (Kᶜ ∩ s).Countable :=
    (hL.inter_right hs).countable_of_isDiscrete (hd.mono inter_subset_right)
  have he : s = (s ∩ K) ∪ (Kᶜ ∩ s) := by
    ext x
    simp only [mem_union, mem_inter_iff, mem_compl_iff]
    tauto
  rw [he]
  exact hf.countable.union hc

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.DiscreteFamilies
section _Consolidated_013

/-!
# Discrete families of subsets

A family is discrete if every point has an open neighbourhood meeting at most
one member. For closed members this is equivalent to pairwise disjointness and
closedness of the union of every subfamily. This is the family formulation used
in Rudin's collectionwise-normality proof and in Bing's examples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- Every point has an open neighbourhood meeting at most one member of the family. -/
def IsDiscreteFamily (F : ι → Set X) : Prop :=
  ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧
    ∀ i j, (U ∩ F i).Nonempty → (U ∩ F j).Nonempty → i = j

/-- Distinct members of a discrete family are disjoint. -/
theorem IsDiscreteFamily.pairwiseDisjoint {F : ι → Set X} (hF : IsDiscreteFamily F) :
    Pairwise (fun i j ↦ Disjoint (F i) (F j)) := by
  intro i j hij
  rw [disjoint_left]
  intro x hxi hxj
  obtain ⟨U, -, hxU, hU⟩ := hF x
  exact hij (hU i j ⟨x, hxU, hxi⟩ ⟨x, hxU, hxj⟩)

/-- A discrete family is locally finite. -/
theorem IsDiscreteFamily.locallyFinite {F : ι → Set X} (hF : IsDiscreteFamily F) :
    LocallyFinite F := by
  intro x
  obtain ⟨U, hUo, hxU, hU⟩ := hF x
  refine ⟨U, hUo.mem_nhds hxU, Set.Subsingleton.finite ?_⟩
  intro i hi j hj
  change (F i ∩ U).Nonempty at hi
  change (F j ∩ U).Nonempty at hj
  exact hU i j (by simpa only [inter_comm] using hi) (by simpa only [inter_comm] using hj)

/-- Every subfamily of a discrete family is discrete. -/
theorem IsDiscreteFamily.comp_injective {F : ι → Set X} (hF : IsDiscreteFamily F)
    {κ : Type*} {g : κ → ι} (hg : Function.Injective g) : IsDiscreteFamily (F ∘ g) := by
  intro x
  obtain ⟨U, hUo, hxU, hU⟩ := hF x
  exact ⟨U, hUo, hxU, fun i j hi hj ↦ hg (hU (g i) (g j) hi hj)⟩

/-- A union of any subfamily of a discrete closed family is closed. -/
theorem IsDiscreteFamily.isClosed_biUnion {F : ι → Set X} (hF : IsDiscreteFamily F)
    (hFc : ∀ i, IsClosed (F i)) (J : Set ι) : IsClosed (⋃ i ∈ J, F i) := by
  have hlf := (hF.comp_injective (g := fun i : J ↦ i.val) Subtype.val_injective).locallyFinite
  simpa only [iUnion_subtype, Function.comp_def] using hlf.isClosed_iUnion (fun i ↦ hFc i.val)

/-- Pairwise disjoint sets whose every subfamily has closed union form a discrete family. -/
theorem isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion {F : ι → Set X}
    (hpair : Pairwise (fun i j ↦ Disjoint (F i) (F j)))
    (hclosed : ∀ J : Set ι, IsClosed (⋃ i ∈ J, F i)) :
    IsDiscreteFamily F := by
  classical
  intro x
  by_cases hx : ∃ i, x ∈ F i
  · obtain ⟨i, hxi⟩ := hx
    let U := (⋃ j ∈ ({i}ᶜ : Set ι), F j)ᶜ
    have hxU : x ∈ U := by
      intro hxU
      obtain ⟨j, hji, hxj⟩ := mem_iUnion₂.1 hxU
      exact disjoint_left.1 (hpair (fun h ↦ hji h.symm)) hxi hxj
    refine ⟨U, (hclosed _).isOpen_compl, hxU, ?_⟩
    intro j k hj hk
    have he : ∀ j, (U ∩ F j).Nonempty → j = i := by
      rintro j ⟨y, hyU, hyj⟩
      by_contra hji
      exact hyU (mem_iUnion₂.2 ⟨j, hji, hyj⟩)
    exact (he j hj).trans (he k hk).symm
  · refine ⟨(⋃ i, F i)ᶜ, ?_, ?_, ?_⟩
    · simpa using (hclosed univ).isOpen_compl
    · intro h
      exact hx (mem_iUnion.1 h)
    · rintro i j ⟨y, hyU, hyi⟩ _
      exact False.elim (hyU (mem_iUnion.2 ⟨i, hyi⟩))

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.DiscreteOpenPartition
section _Consolidated_014

/-!
# Topological sums from open partitions

The disjoint union of an open partition is homeomorphic to the original space.
A discrete family of clopen sets can be completed by its open complement to
obtain such a partition. This separates the pieces in the Nyikos extension step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- An open partition identifies a space with the topological sum of its pieces. -/
def homeomorphOfOpenPartition (P : ι → Set X) (ho : ∀ i, IsOpen (P i))
    (hd : Pairwise (fun i j ↦ Disjoint (P i) (P j))) (hc : ⋃ i, P i = univ) :
    (Σ i, P i) ≃ₜ X := by
  classical
  let f : (Σ i, P i) → X := fun x ↦ x.2.val
  have hf : Function.Bijective f := by
    constructor
    · rintro ⟨i, x⟩ ⟨j, y⟩ he
      change x.val = y.val at he
      have hij : i = j := by
        by_contra hij
        exact disjoint_left.1 (hd hij) x.property (he ▸ y.property)
      subst j
      congr 1
      exact Subtype.ext he
    · intro x
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hc.symm ▸ mem_univ x)
      exact ⟨⟨i, x, hi⟩, rfl⟩
  exact (Equiv.ofBijective f hf).toHomeomorphOfContinuousOpen
    (continuous_sigma fun _ ↦ continuous_subtypeVal)
    (isOpenMap_sigma.2 fun i ↦ (ho i).isOpenMap_subtypeVal)

/-- The complement of a discrete union of clopen sets is open. -/
theorem IsDiscreteFamily.isOpen_compl_iUnion {P : ι → Set X}
    (hd : IsDiscreteFamily P) (hcl : ∀ i, IsClopen (P i)) :
    IsOpen (⋃ i, P i)ᶜ :=
  (hd.locallyFinite.isClosed_iUnion (fun i ↦ (hcl i).isClosed)).isOpen_compl

/-- Shrinking the members of a discrete family preserves discreteness. -/
theorem IsDiscreteFamily.mono {F G : ι → Set X} (hF : IsDiscreteFamily F)
    (hGF : ∀ i, G i ⊆ F i) : IsDiscreteFamily G := by
  intro x
  obtain ⟨U, hUo, hxU, hU⟩ := hF x
  exact ⟨U, hUo, hxU, fun i j hi hj ↦ hU i j
    (hi.mono (inter_subset_inter_right U (hGF i)))
    (hj.mono (inter_subset_inter_right U (hGF j)))⟩

/-- An arbitrary topological sum of weakly locally compact spaces is weakly locally compact. -/
theorem weaklyLocallyCompactSpace_sigma (Y : ι → Type*) [∀ i, TopologicalSpace (Y i)]
    [∀ i, WeaklyLocallyCompactSpace (Y i)] : WeaklyLocallyCompactSpace (Σ i, Y i) := by
  constructor
  rintro ⟨i, y⟩
  obtain ⟨K, hKc, hKy⟩ := exists_compact_mem_nhds y
  exact ⟨Sigma.mk i '' K, hKc.image continuous_sigmaMk,
    IsOpenEmbedding.sigmaMk.image_mem_nhds.2 hKy⟩

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.InfiniteClosedDiscrete
section _Consolidated_015

/-!
# Infinite closed discrete sets in non-compact σ-compact spaces

A non-compact σ-compact weakly locally compact `T₁` space has an infinite set all of
whose subsets are closed (`TopologyByExample.CofiniteTrace.exists_infinite_discrete`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CofiniteTrace

variable {D : Type} [TopologicalSpace D]

/-- A non-compact σ-compact locally compact `T₁` space has an infinite set all of whose
subsets are closed. -/
theorem exists_infinite_discrete [T1Space D] [WeaklyLocallyCompactSpace D] [SigmaCompactSpace D]
    (hnc : ¬CompactSpace D) : ∃ A : Set D, A.Infinite ∧ ∀ S ⊆ A, IsClosed S := by
  let K := CompactExhaustion.choice D
  have hK : ∀ n, ∃ x, x ∉ K n := fun n ↦ by
    by_contra hall
    push Not at hall
    exact hnc ⟨by
      have : K n = univ := eq_univ_of_forall hall
      exact this ▸ K.isCompact n⟩
  choose x hx using hK
  refine ⟨range x, fun hfin ↦ ?_, fun S hS ↦ ?_⟩
  · obtain ⟨m, hm⟩ := K.exists_superset_of_isCompact hfin.isCompact
    exact hx m (hm (mem_range_self m))
  · refine isClosed_of_closure_subset fun p hp ↦ ?_
    obtain ⟨m, hm⟩ := K.exists_mem_nhds p
    have hfin : (S ∩ K m).Finite := by
      refine ((finite_Iio m).image x).subset fun y hy ↦ ?_
      obtain ⟨n, rfl⟩ := hS hy.1
      refine ⟨n, ?_, rfl⟩
      by_contra hn
      exact hx n (K.subset (not_lt.1 hn) hy.2)
    have hp' : p ∈ closure (S ∩ K m) := mem_closure_iff_nhds.2 fun t ht ↦ by
      obtain ⟨y, ⟨hyt, hyK⟩, hyS⟩ := mem_closure_iff_nhds.1 hp _ (inter_mem ht hm)
      exact ⟨y, hyt, hyS, hyK⟩
    rw [hfin.isClosed.closure_eq] at hp'
    exact hp'.1

end TopologyByExample.CofiniteTrace

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.KatetovUltrafilter
section _Consolidated_016

/-!
# Katětov's theorem on ultrafilters fixed by a self-map of `ℕ`

If a map `g : ℕ → ℕ` fixes an ultrafilter `U` (`U.map g = U`), then `g n = n` for `U`-almost all `n`
(`TopologyByExample.KatetovUltrafilter.fixed_mem`). Otherwise `g` moves `U`-almost every point
downwards or `U`-almost every point upwards. In each case a parity colouring of `ℕ` (of the
length of a descending chain, or of the index of a block of an increasing sequence of blocks) is
changed by `g` at `U`-almost every point, which is impossible since `U.map g = U`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.KatetovUltrafilter

variable {U : Ultrafilter ℕ} {g : ℕ → ℕ}

/-- If `g` fixes `U`, then `g` cannot change a two-colouring at `U`-almost every point. -/
theorem false_of_colouring (hU : U.map g = U) {W : Set ℕ} (hW : W ∈ U) (c : ℕ → Bool)
    (hc : ∀ n ∈ W, c (g n) ≠ c n) : False := by
  have key : ∀ b : Bool, {n | c n = b} ∈ U → False := fun b h ↦ by
    have h2 : g ⁻¹' {n | c n = b} ∈ U := by
      have : {n | c n = b} ∈ U.map g := by rw [hU]; exact h
      exact Ultrafilter.mem_map.1 this
    obtain ⟨n, ⟨hnW, hn1⟩, hn2⟩ := Ultrafilter.nonempty_of_mem (inter_mem (inter_mem hW h) h2)
    simp only [mem_ofPred_eq, mem_preimage] at hn1 hn2
    exact hc n hnW (hn2.trans hn1.symm)
  rcases U.mem_or_compl_mem {n | c n = true} with h | h
  · exact key true h
  · exact key false (by
      convert h using 1
      ext n
      simp)

/-- The length of the descent of `n` along `g` while the measure `μ` decreases. -/
def descLen (g μ : ℕ → ℕ) (n : ℕ) : ℕ :=
  if h : μ (g n) < μ n then descLen g μ (g n) + 1 else 0
termination_by μ n
decreasing_by exact h

/-- One step of descent. -/
theorem descLen_of_lt {μ : ℕ → ℕ} {n : ℕ} (h : μ (g n) < μ n) :
    descLen g μ n = descLen g μ (g n) + 1 := by
  rw [descLen]
  simp only [h, ↓reduceDIte]

/-- If `g` fixes `U`, it cannot decrease a measure at `U`-almost every point. -/
theorem false_of_decreasing (hU : U.map g = U) {W : Set ℕ} (hW : W ∈ U) (μ : ℕ → ℕ)
    (hμ : ∀ n ∈ W, μ (g n) < μ n) : False := by
  refine false_of_colouring hU hW (fun n ↦ (descLen g μ n).bodd) fun n hn ↦ ?_
  simp only [descLen_of_lt (hμ n hn), Nat.bodd_succ]
  cases (descLen g μ (g n)).bodd <;> simp

/-- The block endpoints: every `i < b k` has `g i < b (k + 1)`. -/
def blocks (g : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => blocks g k + 1 + ∑ i ∈ Finset.range (blocks g k), g i

/-- Each block endpoint is smaller than the next. -/
theorem blocks_succ_gt (k : ℕ) : blocks g k < blocks g (k + 1) := by
  simp only [blocks]
  omega

/-- The block endpoints are strictly increasing. -/
theorem blocks_mono : StrictMono (blocks g) := strictMono_nat_of_lt_succ blocks_succ_gt

/-- The `k`-th block endpoint is at least `k`. -/
theorem le_blocks (k : ℕ) : k ≤ blocks g k := blocks_mono.le_apply

/-- A point before the `k`-th block endpoint is sent before the next one. -/
theorem apply_lt_blocks {i k : ℕ} (hi : i < blocks g k) : g i < blocks g (k + 1) := by
  have : g i ≤ ∑ j ∈ Finset.range (blocks g k), g j :=
    Finset.single_le_sum (fun _ _ ↦ Nat.zero_le _) (Finset.mem_range.2 hi)
  simp only [blocks]
  omega

/-- Every natural number lies before some block endpoint. -/
theorem exists_lt_blocks (n : ℕ) : ∃ k, n < blocks g (k + 1) :=
  ⟨n, (le_blocks n).trans_lt (blocks_succ_gt n)⟩

/-- The index of the block containing `n`. -/
def blockOf (g : ℕ → ℕ) (n : ℕ) : ℕ := Nat.find (exists_lt_blocks (g := g) n)

/-- A number lies before the end of its block. -/
theorem lt_blocks_blockOf (n : ℕ) : n < blocks g (blockOf g n + 1) :=
  Nat.find_spec (exists_lt_blocks n)

/-- A number lies at or after the start of its block. -/
theorem blocks_blockOf_le (n : ℕ) : blocks g (blockOf g n) ≤ n := by
  rcases h : blockOf g n with _ | k
  · simp [blocks]
  · have := Nat.find_min (exists_lt_blocks (g := g) n) (m := k)
      (by unfold blockOf at h; omega)
    omega

/-- If `g` fixes `U`, it cannot increase `U`-almost every point. -/
theorem false_of_increasing (hU : U.map g = U) {W : Set ℕ} (hW : W ∈ U)
    (hgt : ∀ n ∈ W, n < g n) : False := by
  have hge : ∀ n ∈ W, blockOf g n ≤ blockOf g (g n) := fun n hn ↦ by
    by_contra h
    push Not at h
    have h1 := lt_blocks_blockOf (g := g) (g n)
    have h2 := (blocks_mono (g := g)).monotone (show blockOf g (g n) + 1 ≤ blockOf g n by omega)
    have h3 := blocks_blockOf_le (g := g) n
    have := hgt n hn
    omega
  have hle : ∀ n ∈ W, blockOf g (g n) ≤ blockOf g n + 1 := fun n _ ↦
    Nat.find_min' _ (apply_lt_blocks (lt_blocks_blockOf n))
  have hsplit : {n ∈ W | blockOf g (g n) = blockOf g n} ∪
      {n ∈ W | blockOf g (g n) = blockOf g n + 1} ∈ U := by
    refine mem_of_superset hW fun n hn ↦ ?_
    rcases (hge n hn).eq_or_lt with h | h
    · exact Or.inl ⟨hn, h.symm⟩
    · exact Or.inr ⟨hn, le_antisymm (hle n hn) h⟩
  rcases Ultrafilter.union_mem_iff.1 hsplit with h | h
  · refine false_of_decreasing hU h (fun n ↦ blocks g (blockOf g n + 1) - n) fun n hn ↦ ?_
    have h1 := lt_blocks_blockOf (g := g) (g n)
    rw [hn.2] at h1
    have := hgt n hn.1
    simp only [hn.2]
    omega
  · refine false_of_colouring hU h (fun n ↦ (blockOf g n).bodd) fun n hn ↦ ?_
    simp only [hn.2, Nat.bodd_succ]
    cases (blockOf g n).bodd <;> simp

/-- Katětov's theorem: a self-map of `ℕ` fixing an ultrafilter `U` is the identity on a member
of `U`. -/
theorem fixed_mem (hU : U.map g = U) : {n | g n = n} ∈ U := by
  by_contra h
  have hW : {n | g n < n} ∪ {n | n < g n} ∈ U := by
    refine mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 h) fun n hn ↦ ?_
    rcases lt_or_gt_of_ne (show g n ≠ n from hn) with h' | h'
    · exact Or.inl h'
    · exact Or.inr h'
  rcases Ultrafilter.union_mem_iff.1 hW with h' | h'
  · exact false_of_decreasing hU h' id fun n hn ↦ hn
  · exact false_of_increasing hU h' fun n hn ↦ hn

end TopologyByExample.KatetovUltrafilter

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.MillerGraphPerturbations
section _Consolidated_017

/-!
# Finite graph perturbations on a compact zero-dimensional space

A small clopen modification changes one value while preserving any finite
set of previously fixed values. It can insert a prescribed dense-set point
in any nonempty open horizontal region, or avoid one forbidden point.
These are the actual extension steps for the countable graph construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [ZeroDimensionalSpace X] [T1Space X]

/-- A clopen modification sets one new value and preserves finitely many old graph values. -/
theorem exists_pinned_modification (f : C(X, ℝ)) (F : Finset (X × ℝ)) {x : X} {y ε : ℝ}
    (hε : 0 < ε) (hx : ∀ p ∈ F, p.1 ≠ x) (hy : dist y (f x) < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ g x = y ∧ ∀ p ∈ F, g p.1 = f p.1 := by
  classical
  let A : Set X := Prod.fst '' (F : Set (X × ℝ))
  have hAc : IsClosed A := (F.finite_toSet.image Prod.fst).isClosed
  have hxA : x ∉ A := by
    rintro ⟨p, hp, he⟩
    exact hx p hp he
  obtain ⟨U, hU, hxU, hUsub⟩ := exists_isClopen_mem_of_isOpen
    ((Metric.isOpen_ball.preimage f.continuous).inter hAc.isOpen_compl)
    (show x ∈ (f ⁻¹' Metric.ball y ε) ∩ Aᶜ from ⟨by simpa [dist_comm] using hy, hxA⟩)
  let g : C(X, ℝ) :=
    ⟨fun z ↦ if z ∈ U then y else f z, by
      apply Continuous.if _ continuous_const f.continuous
      intro z hz
      change z ∈ frontier U at hz
      rw [hU.frontier_eq] at hz
      exact hz.elim⟩
  refine ⟨g, (ContinuousMap.dist_lt_iff hε).mpr ?_, ?_, ?_⟩
  · intro z
    change dist (if z ∈ U then y else f z) (f z) < ε
    by_cases hz : z ∈ U
    · rw [ite_eq_left hz, dist_comm]
      exact (hUsub hz).1
    · rw [ite_eq_right hz, dist_self]
      exact hε
  · exact ite_eq_left hxU
  · intro p hp
    change (if p.1 ∈ U then y else f p.1) = f p.1
    apply ite_eq_right
    intro hpu
    exact (hUsub hpu).2 ⟨p, hp, rfl⟩

/-- A dense set supplies one exact graph point in any prescribed open horizontal region. -/
theorem exists_pinned_hit (T : Set (X × ℝ)) (hT : Dense T) (f : C(X, ℝ))
    (F : Finset (X × ℝ)) (hFT : ∀ p ∈ F, p ∈ T) (hF : ∀ p ∈ F, f p.1 = p.2)
    {U : Set X} (hU : IsOpen U) (hUne : U.Nonempty) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), ∃ p ∈ T, p.1 ∈ U ∧ g p.1 = p.2 ∧
      dist g f < ε ∧ ∀ q ∈ F, g q.1 = q.2 := by
  classical
  by_cases hp : ∃ p ∈ F, p.1 ∈ U
  · obtain ⟨p, hpF, hpU⟩ := hp
    exact ⟨f, p, hFT p hpF, hpU, hF p hpF, by simpa using hε, hF⟩
  · let V : Set (X × ℝ) := {p | p.1 ∈ U ∧ dist p.2 (f p.1) < ε}
    have hVo : IsOpen V := (hU.preimage continuous_fst).inter
      (isOpen_lt (continuous_snd.dist (f.continuous.comp continuous_fst)) continuous_const)
    obtain ⟨x, hx⟩ := hUne
    have hVne : V.Nonempty := ⟨(x, f x), hx, by simpa using hε⟩
    obtain ⟨p, hpV, hpT⟩ := hT.inter_open_nonempty V hVo hVne
    have hnew : ∀ q ∈ F, q.1 ≠ p.1 := by
      intro q hq he
      apply hp
      exact ⟨q, hq, he ▸ hpV.1⟩
    obtain ⟨g, hgdist, hgp, hgF⟩ := exists_pinned_modification f F hε hnew hpV.2
    exact ⟨g, p, hpT, hpV.1, hgp, hgdist, fun q hq ↦ (hgF q hq).trans (hF q hq)⟩

/-- There is a nearby real value different from one specified forbidden value. -/
theorem exists_near_value_ne (a b : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ y : ℝ, dist y a < ε ∧ y ≠ b := by
  by_cases hp : a + ε / 2 = b
  · refine ⟨a - ε / 2, ?_, by linarith⟩
    rw [Real.dist_eq, show a - ε / 2 - a = -(ε / 2) by ring, abs_neg,
      abs_of_pos (half_pos hε)]
    linarith
  · refine ⟨a + ε / 2, ?_, hp⟩
    rw [Real.dist_eq, show a + ε / 2 - a = ε / 2 by ring, abs_of_pos (half_pos hε)]
    linarith

/-- One forbidden point can be avoided while retaining all previously pinned graph points. -/
theorem exists_pinned_avoid (f : C(X, ℝ)) (F : Finset (X × ℝ))
    (hF : ∀ p ∈ F, f p.1 = p.2) (q : X × ℝ) (hq : q ∉ F)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ g q.1 ≠ q.2 ∧ ∀ p ∈ F, g p.1 = p.2 := by
  classical
  by_cases hx : ∃ p ∈ F, p.1 = q.1
  · obtain ⟨p, hp, hpx⟩ := hx
    refine ⟨f, by simpa using hε, ?_, hF⟩
    intro he
    have hpy : p.2 = q.2 := (hF p hp).symm.trans (hpx ▸ he)
    exact hq ((Prod.ext hpx hpy) ▸ hp)
  · obtain ⟨y, hy, hyq⟩ := exists_near_value_ne (f q.1) q.2 hε
    obtain ⟨g, hg, hgy, hgF⟩ := exists_pinned_modification f F hε
      (fun p hp he ↦ hx ⟨p, hp, he⟩) hy
    exact ⟨g, hg, hgy ▸ hyq, fun p hp ↦ (hgF p hp).trans (hF p hp)⟩

/-- An arbitrarily small extension inserts a dense-set graph point and avoids a forbidden point. -/
theorem exists_pinned_hit_avoid (T : Set (X × ℝ)) (hT : Dense T) (f : C(X, ℝ))
    (F : Finset (X × ℝ)) (hFT : ∀ p ∈ F, p ∈ T) (hF : ∀ p ∈ F, f p.1 = p.2)
    {U : Set X} (hU : IsOpen U) (hUne : U.Nonempty) (q : X × ℝ) (hq : q ∉ T)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), ∃ p ∈ T, p.1 ∈ U ∧ g p.1 = p.2 ∧
      dist g f < ε ∧ g q.1 ≠ q.2 ∧ ∀ z ∈ F, g z.1 = z.2 := by
  classical
  obtain ⟨g, p, hpT, hpU, hgp, hgf, hgF⟩ := exists_pinned_hit T hT f F hFT hF
    hU hUne (half_pos hε)
  let G : Finset (X × ℝ) := insert p F
  have hG : ∀ z ∈ G, g z.1 = z.2 := by
    intro z hz
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact hgp
    · exact hgF z hz
  have hqG : q ∉ G := by
    intro h
    rcases Finset.mem_insert.mp h with rfl | h
    · exact hq hpT
    · exact hq (hFT q h)
  obtain ⟨h, hhg, hhq, hhG⟩ := exists_pinned_avoid g G hG q hqG (half_pos hε)
  refine ⟨h, p, hpT, hpU, hhG p (Finset.mem_insert_self _ _), ?_, hhq, ?_⟩
  · exact (dist_triangle h g f).trans_lt (by linarith)
  · intro z hz
    exact hhG z (Finset.mem_insert_of_mem hz)

end TopologyByExample.MillerGraphs

end
end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.MillerGraphStages
section _Consolidated_018

/-!
# Recursive graph stages with retained avoidance radii

Each finite stage stores exact graph points in the prescribed dense set and
an avoidance margin for its newest forbidden point. Extensions preserve
all old graph points and all stored margins, while making a perturbation
small enough for every earlier geometric tail bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [TopologicalSpace X]

/-- A finite graph approximation with exact pins and a new positive avoidance margin. -/
structure Stage (T : Set (X × ℝ)) (q : ℕ → X × ℝ) (n : ℕ) where
  /-- The actual continuous graph function. -/
  map : C(X, ℝ)
  /-- Finitely many exact points already required to remain on the graph. -/
  pins : Finset (X × ℝ)
  /-- Every retained point lies in the prescribed set. -/
  pins_mem : ∀ p ∈ pins, p ∈ T
  /-- The graph contains every retained point exactly. -/
  pins_eq : ∀ p ∈ pins, map p.1 = p.2
  /-- Positive radii retained for all earlier stages. -/
  radius : ℕ → ℝ
  /-- All stored radii are positive. -/
  radius_pos : ∀ i, 0 < radius i
  /-- The current forbidden point is separated by more than twice its stored radius. -/
  avoids : 2 * radius n < dist (map (q n).1) (q n).2

variable [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]

/-- Start arbitrarily close to a supplied function, with enough spare room for the uniform tail. -/
theorem exists_initial_stage (T : Set (X × ℝ)) (q : ℕ → X × ℝ) (f : C(X, ℝ))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ P : Stage T q 0, dist P.map f + P.radius 0 < ε := by
  classical
  obtain ⟨g, hgf, hgq, _⟩ := exists_pinned_avoid f ∅ (by simp) (q 0) (by simp)
    (half_pos hε)
  let r : ℝ := min (ε / 4) (dist (g (q 0).1) (q 0).2 / 4)
  have hgap : 0 < dist (g (q 0).1) (q 0).2 := dist_pos.mpr hgq
  have hr : 0 < r := lt_min (by positivity) (by positivity)
  have hrg : r ≤ dist (g (q 0).1) (q 0).2 / 4 := min_le_right _ _
  have hrε : r ≤ ε / 4 := min_le_left _ _
  refine ⟨{ map := g
            pins := ∅
            pins_mem := by simp
            pins_eq := by simp
            radius := fun _ ↦ r
            radius_pos := fun _ ↦ hr
            avoids := by linarith }, ?_⟩
  dsimp
  linarith

/-- Extend by an exact dense-set hit and a forbidden-point avoidance, retaining old bounds. -/
theorem exists_next_stage (T : Set (X × ℝ)) (hT : Dense T) (q : ℕ → X × ℝ)
    (hq : ∀ n, q n ∉ T) (n : ℕ) (P : Stage T q n)
    {U : Set X} (hU : IsOpen U) (hUne : U.Nonempty) :
    ∃ Q : Stage T q (n + 1),
      (∀ i, i ≤ n → Q.radius i = P.radius i) ∧ P.pins ⊆ Q.pins ∧
      (∀ i, i ≤ n → dist P.map Q.map ≤ P.radius i / 2 / 2 ^ n) ∧
      ∃ p ∈ Q.pins, p.1 ∈ U := by
  classical
  let δ : Fin (n + 1) → ℝ := fun i ↦ P.radius i / 2 / 2 ^ n
  have hδ (i : Fin (n + 1)) : 0 < δ i := by
    have := P.radius_pos i
    dsimp [δ]
    positivity
  let η : ℝ := Finset.univ.inf' Finset.univ_nonempty δ
  have hη : 0 < η := (Finset.lt_inf'_iff _).mpr fun i _ ↦ hδ i
  obtain ⟨g, p, hpT, hpU, hgp, hgdist, hgq, hgF⟩ := exists_pinned_hit_avoid T hT
    P.map P.pins P.pins_mem P.pins_eq hU hUne (q (n + 1)) (hq (n + 1)) hη
  let r : ℝ := dist (g (q (n + 1)).1) (q (n + 1)).2 / 4
  have hr : 0 < r := div_pos (dist_pos.mpr hgq) (by norm_num)
  let Q : Stage T q (n + 1) :=
    { map := g
      pins := insert p P.pins
      pins_mem := by
        intro z hz
        rcases Finset.mem_insert.mp hz with rfl | hz
        · exact hpT
        · exact P.pins_mem z hz
      pins_eq := by
        intro z hz
        rcases Finset.mem_insert.mp hz with rfl | hz
        · exact hgp
        · exact hgF z hz
      radius := Function.update P.radius (n + 1) r
      radius_pos := by
        intro i
        by_cases hi : i = n + 1
        · simp only [hi, Function.update_self]; exact hr
        · simpa only [Function.update_of_ne hi] using P.radius_pos i
      avoids := by
        simp only [Function.update_self]
        dsimp [r] at hr ⊢
        linarith }
  refine ⟨Q, (fun i hi ↦ Function.update_of_ne (by omega) _ _), ?_, ?_, ?_⟩
  · exact Finset.subset_insert _ _
  · intro i hi
    rw [dist_comm]
    exact hgdist.le.trans (Finset.inf'_le δ (Finset.mem_univ (⟨i, by omega⟩ : Fin (n + 1))))
  · exact ⟨p, Finset.mem_insert_self _ _, hpU⟩

end TopologyByExample.MillerGraphs

end
end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.MillerGraphFusion
section _Consolidated_019

/-!
# Uniform fusion constructs a countably avoiding graph

Finite clopen perturbations are chosen with all earlier radii retained.
Their uniform limit avoids every enumerated forbidden point and contains
an exact prescribed-set point in each enumerated open horizontal region.
The limit can be required to approximate any initial continuous function.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [ZeroDimensionalSpace X] [T1Space X]

/-- An actual uniform limit hits all chosen open regions and avoids all chosen forbidden points. -/
theorem exists_graph_of_sequences (T : Set (X × ℝ)) (hT : Dense T)
    (q : ℕ → X × ℝ) (hq : ∀ n, q n ∉ T) (U : ℕ → Set X)
    (hU : ∀ n, IsOpen (U n)) (hUne : ∀ n, (U n).Nonempty)
    (f : C(X, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ (∀ n, g (q n).1 ≠ (q n).2) ∧
      ∀ n, ∃ x ∈ U n, (x, g x) ∈ T := by
  classical
  obtain ⟨P₀, hP₀⟩ := exists_initial_stage T q f hε
  choose next hradius hpins hstep hhit using fun n (P : Stage T q n) ↦
    exists_next_stage T hT q hq n P (hU n) (hUne n)
  let P : (n : ℕ) → Stage T q n := Nat.rec P₀ next
  let r : ℕ → ℝ := fun i ↦ (P i).radius i
  let u : ℕ → C(X, ℝ) := fun n ↦ (P n).map
  have rpos (i : ℕ) : 0 < r i := (P i).radius_pos i
  have radius_eq (i n : ℕ) (hin : i ≤ n) : (P n).radius i = r i := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      rfl
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rfl
      · have hn : i ≤ n := by omega
        exact (hradius n (P n) i hn).trans (ih hn)
  have hbound (i n : ℕ) (hin : i ≤ n) : dist (u n) (u (n + 1)) ≤ r i / 2 / 2 ^ n := by
    have h := hstep n (P n) i hin
    rw [radius_eq i n hin] at h
    exact h
  have hcauchy : CauchySeq u := cauchySeq_of_le_geometric_two (C := r 0)
    (fun n ↦ hbound 0 n (Nat.zero_le n))
  obtain ⟨g, hg⟩ := cauchySeq_tendsto_of_complete hcauchy
  have herror (i : ℕ) : dist (u i) g ≤ r i := by
    let v : ℕ → C(X, ℝ) := fun n ↦ u (max i n)
    have hvs (n : ℕ) : dist (v n) (v (n + 1)) ≤ r i / 2 / 2 ^ n := by
      have hr := rpos i
      by_cases hin : i ≤ n
      · simpa only [v, max_eq_right hin, max_eq_right (show i ≤ n + 1 by omega)]
          using hbound i n hin
      · simp only [v, max_eq_left (show n ≤ i by omega),
          max_eq_left (show n + 1 ≤ i by omega), dist_self]
        positivity
    have heq : v =ᶠ[atTop] u := by
      filter_upwards [eventually_ge_atTop i] with n hn
      exact congrArg u (max_eq_right hn)
    have hv : Tendsto v atTop (𝓝 g) := hg.congr' heq.symm
    have hb := dist_le_of_le_geometric_two_of_tendsto₀ (C := r i) hvs hv
    simpa only [v, max_eq_left (Nat.zero_le i)] using hb
  have hretained {i j : ℕ} (hij : i ≤ j) : (P i).pins ⊆ (P j).pins := by
    induction j, hij using Nat.le_induction with
    | base => exact Finset.Subset.refl _
    | succ j hij ih => exact ih.trans (hpins j (P j))
  have hpersistent (i : ℕ) (p : X × ℝ) (hp : p ∈ (P i).pins) : g p.1 = p.2 := by
    have heq : (fun n ↦ u n p.1) =ᶠ[atTop] (fun _ ↦ p.2) := by
      filter_upwards [eventually_ge_atTop i] with n hn
      exact (P n).pins_eq p (hretained hn hp)
    have hlim : Tendsto (fun n ↦ u n p.1) atTop (𝓝 (g p.1)) :=
      (continuous_eval_const p.1).continuousAt.tendsto.comp hg
    exact tendsto_nhds_unique hlim (tendsto_const_nhds.congr' heq.symm)
  refine ⟨g, ?_, ?_, ?_⟩
  · have he := herror 0
    have ht := dist_triangle g (u 0) f
    rw [dist_comm g (u 0)] at ht
    change dist P₀.map f + r 0 < ε at hP₀
    change dist (u 0) f + r 0 < ε at hP₀
    linarith
  · intro n he
    have hsep := (P n).avoids
    have herr := (ContinuousMap.dist_apply_le_dist (q n).1).trans (herror n)
    rw [he] at herr
    change 2 * r n < dist (u n (q n).1) (q n).2 at hsep
    have hr := rpos n
    linarith
  · intro n
    obtain ⟨p, hp, hpU⟩ := hhit n (P n)
    refine ⟨p.1, hpU, ?_⟩
    have he : g p.1 = p.2 := hpersistent (n + 1) p hp
    rw [he]
    exact (P (n + 1)).pins_mem p hp

end TopologyByExample.MillerGraphs

end
end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.MillerDenseGraphs
section _Consolidated_020

/-!
# Continuous graphs with a prescribed dense trace and countable avoidance

Enumerating a nonempty countable basis turns the graph-fusion construction
into density of the exact prescribed-set trace. A disjoint countable set
is avoided point by point, and the resulting graph can approximate any
initial continuous function arbitrarily closely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [ZeroDimensionalSpace X] [T1Space X] [SecondCountableTopology X] [Nonempty X]

/-- A graph with dense prescribed trace can avoid a nonempty countable disjoint set. -/
theorem exists_dense_trace_graph_of_nonempty (T H : Set (X × ℝ)) (hT : Dense T)
    (hH : H.Countable) (hHne : H.Nonempty) (hdis : Disjoint H T)
    (f : C(X, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ (∀ p ∈ H, g p.1 ≠ p.2) ∧
      Dense {x | (x, g x) ∈ T} := by
  classical
  obtain ⟨q, hq⟩ := hH.exists_eq_range hHne
  have hqH (n : ℕ) : q n ∈ H := hq ▸ mem_range_self n
  obtain ⟨B, hBc, hBempty, hBbasis⟩ := exists_countable_basis X
  have hBne : B.Nonempty := by
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨V, hVB, _, _⟩ := hBbasis.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    exact ⟨V, hVB⟩
  obtain ⟨U, hU⟩ := hBc.exists_eq_range hBne
  have hUB (n : ℕ) : U n ∈ B := hU ▸ mem_range_self n
  obtain ⟨g, hg, havoid, hhit⟩ := exists_graph_of_sequences T hT q
    (fun n ↦ hdis.notMem_of_mem_left (hqH n)) U
    (fun n ↦ hBbasis.isOpen (hUB n))
    (fun n ↦ Set.ne_empty_iff_nonempty.mp (fun he ↦ hBempty (he ▸ hUB n))) f hε
  refine ⟨g, hg, ?_, hBbasis.dense_iff.mpr ?_⟩
  · intro p hp
    obtain ⟨n, rfl⟩ := hq ▸ hp
    exact havoid n
  · intro V hVB _
    obtain ⟨n, rfl⟩ := hU ▸ hVB
    obtain ⟨x, hxU, hxT⟩ := hhit n
    exact ⟨x, hxU, hxT⟩

omit [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
  [SecondCountableTopology X] in
/-- A countable prescribed set omits some point in a nonempty product with the real line. -/
theorem exists_point_notMem_countable {T : Set (X × ℝ)} (hT : T.Countable) :
    ∃ p : X × ℝ, p ∉ T := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have hcount : (Prod.snd '' T).Countable := hT.image Prod.snd
  have hne : Prod.snd '' T ≠ univ := fun he ↦ Set.not_countable_univ (he ▸ hcount)
  have hyex : ∃ y, y ∉ Prod.snd '' T := by
    by_contra h
    push Not at h
    exact hne (eq_univ_of_forall h)
  obtain ⟨y, hy⟩ := hyex
  exact ⟨(x, y), fun hp ↦ hy ⟨(x, y), hp, rfl⟩⟩

/-- A graph has dense prescribed countable trace while avoiding a disjoint countable set. -/
theorem exists_dense_trace_graph (T H : Set (X × ℝ)) (hT : Dense T) (hTc : T.Countable)
    (hH : H.Countable) (hdis : Disjoint H T) (f : C(X, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ (∀ p ∈ H, g p.1 ≠ p.2) ∧
      Dense {x | (x, g x) ∈ T} := by
  obtain ⟨p, hp⟩ := exists_point_notMem_countable hTc
  have hd : Disjoint (insert p H) T := disjoint_insert_left.mpr ⟨hp, hdis⟩
  obtain ⟨g, hg, havoid, hdense⟩ := exists_dense_trace_graph_of_nonempty T (insert p H) hT
    (hH.insert p) (insert_nonempty p H) hd f hε
  exact ⟨g, hg, fun q hq ↦ havoid q (mem_insert_of_mem _ hq), hdense⟩

end TopologyByExample.MillerGraphs

end
end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.MillerStripGraphs
section _Consolidated_021

/-!
# Avoiding graphs in a prescribed open strip

Density inside an open horizontal strip is enough to construct a graph
contained in that strip. A temporary dense enlargement outside the strip
allows the uniform-fusion theorem to apply; uniform approximation of the
middle height then ensures that every retained graph point belongs to the
original prescribed set. All countably many forbidden points are avoided.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [ZeroDimensionalSpace X] [T1Space X] [SecondCountableTopology X] [Nonempty X]

omit [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
  [SecondCountableTopology X] in
/-- A countable subset cannot fill any open vertical strip. -/
theorem exists_strip_point_notMem {T : Set (X × ℝ)} (hT : T.Countable)
    {a b : ℝ} (hab : a < b) : ∃ p : X × ℝ, p.2 ∈ Ioo a b ∧ p ∉ T := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have hcount := hT.image Prod.snd
  have hex : ∃ y ∈ Ioo a b, y ∉ Prod.snd '' T := by
    by_contra h
    push Not at h
    have hc : (Ioo a b).Countable := hcount.mono h
    exact (not_le_of_gt hab) (Cardinal.Real.Ioo_countable_iff.mp hc)
  obtain ⟨y, hy, hyT⟩ := hex
  exact ⟨(x, y), hy, fun hp ↦ hyT ⟨(x, y), hp, rfl⟩⟩

/-- Construct a continuous graph inside an open strip with dense exact trace and avoidance. -/
theorem exists_graph_in_strip (T H : Set (X × ℝ)) (hTc : T.Countable) (hH : H.Countable)
    (hdis : Disjoint H T) {a b : ℝ} (hab : a < b)
    (hT : {p : X × ℝ | p.2 ∈ Ioo a b} ⊆ closure T) :
    ∃ g : C(X, ℝ), (∀ x, g x ∈ Ioo a b) ∧ (∀ p ∈ H, g p.1 ≠ p.2) ∧
      Dense {x | (x, g x) ∈ T} := by
  classical
  let S : Set (X × ℝ) := {p | p.2 ∈ Ioo a b}
  let D : Set (X × ℝ) := T ∪ Sᶜ
  have hD : Dense D := by
    intro p
    by_cases hp : p ∈ S
    · exact closure_mono subset_union_left (hT hp)
    · exact subset_closure (Or.inr hp)
  obtain ⟨p, hpS, hpT⟩ := exists_strip_point_notMem hTc hab
  let K : Set (X × ℝ) := insert p (H ∩ S)
  have hKc : K.Countable := (hH.mono inter_subset_left).insert p
  have hKne : K.Nonempty := insert_nonempty _ _
  have hKD : Disjoint K D := by
    apply disjoint_left.mpr
    intro z hz hzD
    have hzS : z ∈ S := by
      rcases hz with rfl | hz
      · exact hpS
      · exact hz.2
    have hzT : z ∉ T := by
      rcases hz with rfl | hz
      · exact hpT
      · exact hdis.notMem_of_mem_left hz.1
    exact hzD.elim hzT (fun h ↦ h hzS)
  let f : C(X, ℝ) := ContinuousMap.const X ((a + b) / 2)
  obtain ⟨g, hgf, havoid, hdense⟩ := exists_dense_trace_graph_of_nonempty D K hD
    hKc hKne hKD f (show 0 < (b - a) / 4 by linarith)
  have hgS (x : X) : g x ∈ Ioo a b := by
    have hx := (ContinuousMap.dist_apply_le_dist x).trans_lt hgf
    change dist (g x) ((a + b) / 2) < (b - a) / 4 at hx
    rw [Real.dist_eq, abs_lt] at hx
    constructor <;> linarith [hx.1, hx.2]
  refine ⟨g, hgS, ?_, ?_⟩
  · intro z hz he
    have hzS : z ∈ S := by change z.2 ∈ Ioo a b; rw [← he]; exact hgS z.1
    exact havoid z (mem_insert_of_mem _ ⟨hz, hzS⟩) he
  · apply hdense.mono
    intro x hx
    exact hx.resolve_right (fun h ↦ h (hgS x))

omit [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
  [SecondCountableTopology X] [Nonempty X] in
/-- A continuous graph intersects a closed set in a nowhere-dense horizontal set
if that closed set misses a dense exact trace on the graph. -/
theorem isNowhereDense_graph_preimage (g : C(X, ℝ)) {T R : Set (X × ℝ)}
    (hT : Dense {x | (x, g x) ∈ T}) (hR : IsClosed R) (hdis : Disjoint R T) :
    IsNowhereDense ((fun x ↦ (x, g x)) ⁻¹' R) := by
  have hc : Continuous (fun x ↦ (x, g x)) := continuous_id.prodMk g.continuous
  have hclosed : IsClosed ((fun x ↦ (x, g x)) ⁻¹' R) := hR.preimage hc
  rw [IsNowhereDense, hclosed.closure_eq]
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨y, hy, hyT⟩ := hT.inter_open_nonempty _ isOpen_interior ⟨x, hx⟩
  have hyR := interior_subset (s := (fun x ↦ (x, g x)) ⁻¹' R) hy
  exact hdis.notMem_of_mem_left hyR hyT

end TopologyByExample.MillerGraphs

end
end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.MillerAvoidingExtensions
section _Consolidated_022

/-!
# Extending graphs across gaps while avoiding countably many points

Tietze extension first preserves the height band. A small multiple of the
bounded distance to the closed horizontal set then changes values only in
the gaps. Each forbidden gap point excludes just one scalar parameter, so
an actual choice outside the countable set of bad parameters avoids all
of them while retaining the original graph exactly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerGraphs

/-- A real open interval contains a point outside every countable set. -/
theorem exists_interval_notMem_countable {S : Set ℝ} (hS : S.Countable)
    {a b : ℝ} (hab : a < b) : ∃ x ∈ Ioo a b, x ∉ S := by
  by_contra h
  push Not at h
  exact (not_le_of_gt hab) (Cardinal.Real.Ioo_countable_iff.mp (hS.mono h))

/-- Bounded distance vanishes on the horizontal closed set and is positive in every gap. -/
def gapWeight (C : Set ℝ) (x : ℝ) : ℝ := Metric.infDist x C / (1 + Metric.infDist x C)

/-- Bounded distance depends continuously on the horizontal coordinate. -/
theorem continuous_gapWeight (C : Set ℝ) : Continuous (gapWeight C) := by
  apply (Metric.continuous_infDist_pt C).div (continuous_const.add (Metric.continuous_infDist_pt C))
  intro x
  change 1 + Metric.infDist x C ≠ 0
  exact ne_of_gt (by have := Metric.infDist_nonneg (x := x) (s := C); linarith)

/-- The gap weight is between zero and one. -/
theorem gapWeight_mem_Icc (C : Set ℝ) (x : ℝ) : gapWeight C x ∈ Icc (0 : ℝ) 1 := by
  have hd := Metric.infDist_nonneg (x := x) (s := C)
  have hden : 0 < 1 + Metric.infDist x C := by linarith
  exact ⟨div_nonneg hd hden.le, (div_le_iff₀ hden).mpr (by linarith)⟩

/-- The gap weight is zero at each retained horizontal coordinate. -/
theorem gapWeight_eq_zero {C : Set ℝ} {x : ℝ} (hx : x ∈ C) : gapWeight C x = 0 := by
  simp [gapWeight, Metric.infDist_zero_of_mem hx]

/-- Outside a nonempty closed set the gap weight is strictly positive. -/
theorem gapWeight_pos {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    {x : ℝ} (hx : x ∉ C) : 0 < gapWeight C x := by
  have hd := (hC.notMem_iff_infDist_pos hCne).mp hx
  exact div_pos hd (by linarith)

/-- Extend a graph exactly, with a slightly enlarged height band and countable avoidance. -/
theorem exists_avoiding_extension {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    (f : C(C, ℝ)) {a b : ℝ} (hab : a < b) (hf : ∀ x, f x ∈ Ioo a b)
    (H : Set (ℝ × ℝ)) (hH : H.Countable)
    (havoid : ∀ p ∈ H, ∀ hp : p.1 ∈ C, f ⟨p.1, hp⟩ ≠ p.2)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ g : C(ℝ, ℝ), (∀ x : C, g x = f x) ∧
      (∀ x, g x ∈ Ioo (a - δ) (b + δ)) ∧ ∀ p ∈ H, g p.1 ≠ p.2 := by
  obtain ⟨F, hF, hFf⟩ := f.exists_restrict_eq_forall_mem_of_closed hf (nonempty_Ioo.mpr hab) hC
  let bad : ℝ × ℝ → ℝ := fun p ↦ (p.2 - F p.1) / gapWeight C p.1
  obtain ⟨θ, hθ, hθbad⟩ := exists_interval_notMem_countable (hH.image bad)
    (show -δ < δ by linarith)
  let g : C(ℝ, ℝ) :=
    ⟨fun x ↦ F x + θ * gapWeight C x,
      F.continuous.add (continuous_const.mul (continuous_gapWeight C))⟩
  have hext (x : C) : g x = f x := by
    change F x + θ * gapWeight C x = f x
    rw [gapWeight_eq_zero x.property, mul_zero, add_zero]
    exact congrArg (fun h : C(C, ℝ) ↦ h x) hFf
  refine ⟨g, hext, ?_, ?_⟩
  · intro x
    have hw := gapWeight_mem_Icc C x
    have hθabs : |θ| < δ := abs_lt.mpr hθ
    have hp : |θ * gapWeight C x| < δ := by
      rw [abs_mul, abs_of_nonneg hw.1]
      exact (mul_le_mul_of_nonneg_left hw.2 (abs_nonneg θ)).trans_lt (by simpa using hθabs)
    have hb := abs_lt.mp hp
    have hFx := hF x
    change a - δ < F x + θ * gapWeight C x ∧ F x + θ * gapWeight C x < b + δ
    constructor <;> linarith [hb.1, hb.2, hFx.1, hFx.2]
  · intro p hp he
    by_cases hx : p.1 ∈ C
    · apply havoid p hp hx
      exact (hext ⟨p.1, hx⟩).symm.trans he
    · have hw : gapWeight C p.1 ≠ 0 := ne_of_gt (gapWeight_pos hC hCne hx)
      apply hθbad
      refine ⟨p, hp, ?_⟩
      change (p.2 - F p.1) / gapWeight C p.1 = θ
      apply (div_eq_iff hw).mpr
      change F p.1 + θ * gapWeight C p.1 = p.2 at he
      linarith

end TopologyByExample.MillerGraphs

end
end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.NovakUltrafilterEmbedding
section _Consolidated_023

/-!
# Extending a sequence of ultrafilters

Disjoint supports make the extension injective, a step toward finding a copy
of beta N in each infinite closed subset of beta N.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.NovakUltrafilterEmbedding

universe u
variable {α β : Type u}

/-- Extend a family of ultrafilters by taking ultrafilter limits. -/
def extension (p : α → Ultrafilter β) (u : Ultrafilter α) : Ultrafilter β := u >>= p

/-- Membership in the extension is decided by membership along the family. -/
theorem mem_extension (p : α → Ultrafilter β) (u : Ultrafilter α) (s : Set β) :
    s ∈ extension p u ↔ {a | s ∈ p a} ∈ u := Iff.rfl

/-- The extension is continuous. -/
theorem continuous_extension (p : α → Ultrafilter β) : Continuous (extension p) := by
  apply ultrafilterBasis_is_basis.continuous_iff.mpr
  rintro _ ⟨s, rfl⟩
  exact ultrafilter_isOpen_basic {a | s ∈ p a}

/-- The extension agrees with the original family on principal ultrafilters. -/
theorem extension_pure (p : α → Ultrafilter β) (a : α) : extension p (pure a) = p a :=
  pure_bind a p

/-- Disjoint supports let a union encode an arbitrary set of indices. -/
theorem union_mem_iff (p : α → Ultrafilter β) (A : α → Set β)
    (hA : Pairwise (fun a b ↦ Disjoint (A a) (A b))) (hp : ∀ a, A a ∈ p a) (s : Set α) (a : α) :
    (⋃ b ∈ s, A b) ∈ p a ↔ a ∈ s := by
  classical
  constructor
  · intro hu
    by_contra ha
    have hd : Disjoint (A a) (⋃ b ∈ s, A b) := by
      simp only [disjoint_iUnion_right]
      intro b hb
      exact hA (fun he ↦ ha (he ▸ hb))
    have he := inter_mem (hp a) hu
    rw [hd.eq_bot] at he
    exact (empty_notMem (p a).toFilter) he
  · intro ha
    exact mem_of_superset (hp a) (subset_iUnion₂_of_subset a ha subset_rfl)

/-- A family with pairwise disjoint supports extends injectively. -/
theorem extension_injective (p : α → Ultrafilter β) (A : α → Set β)
    (hA : Pairwise (fun a b ↦ Disjoint (A a) (A b))) (hp : ∀ a, A a ∈ p a) :
    Function.Injective (extension p) := by
  intro u v huv
  ext s
  have hm (w : Ultrafilter α) : (⋃ b ∈ s, A b) ∈ extension p w ↔ s ∈ w := by
    rw [mem_extension]
    have he : {a | (⋃ b ∈ s, A b) ∈ p a} = s := by
      ext a
      exact union_mem_iff p A hA hp s a
    rw [he]
  exact (hm u).symm.trans ((congrArg (fun w ↦ (⋃ b ∈ s, A b) ∈ w) huv).to_iff.trans (hm v))

/-- If the original family lies in a closed set, so does its extension. -/
theorem extension_mem (p : α → Ultrafilter β) {S : Set (Ultrafilter β)}
    (hS : IsClosed S) (hp : ∀ a, p a ∈ S) (u : Ultrafilter α) : extension p u ∈ S := by
  refine denseRange_pure.induction_on (p := fun u ↦ extension p u ∈ S) u
    (hS.preimage (continuous_extension p)) ?_
  intro a
  rw [extension_pure]
  exact hp a

/-- Disjointly supported points in a closed subset of beta N give the full cardinality. -/
theorem cardinal_closed_of_disjoint_supports {S : Set (Ultrafilter ℕ)} (hS : IsClosed S)
    (p : ℕ → Ultrafilter ℕ) (hpS : ∀ n, p n ∈ S) (A : ℕ → Set ℕ)
    (hA : Pairwise (fun a b ↦ Disjoint (A a) (A b))) (hpA : ∀ n, A n ∈ p n) :
    Cardinal.mk S = 2 ^ Cardinal.continuum := by
  have hc : Cardinal.mk (Ultrafilter ℕ) = 2 ^ Cardinal.continuum := by
    rw [Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_nat, Cardinal.two_power_aleph0]
  apply le_antisymm
  · exact hc ▸ Cardinal.mk_subtype_le (fun x ↦ x ∈ S)
  · rw [← hc]
    let f : Ultrafilter ℕ → S := fun u ↦ ⟨extension p u, extension_mem p hS hpS u⟩
    exact Cardinal.mk_le_of_injective (f := f) fun u v he ↦
      extension_injective p A hA hpA (congrArg Subtype.val he)

end TopologyByExample.NovakUltrafilterEmbedding

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.PerfectSecondCountableProduct
section _Consolidated_024

/-!
# Closed G-delta sets in products with a second countable factor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- If closed sets in both factors are G-delta and the second factor is second
countable, every closed set in the product is G-delta. -/
theorem isGδ_closed_prod_of_secondCountable_right
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [SecondCountableTopology Y]
    (hX : ∀ F : Set X, IsClosed F → IsGδ F)
    (hY : ∀ F : Set Y, IsClosed F → IsGδ F)
    {F : Set (X × Y)} (hF : IsClosed F) : IsGδ F := by
  classical
  let U := Fᶜ
  have hU : IsOpen U := hF.isOpen_compl
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis Y
  let : Countable B := hBc.to_subtype
  let V (b : B) : Set X := ⋃₀ {a : Set X | IsOpen a ∧ a ×ˢ b.val ⊆ U}
  have hVo (b : B) : IsOpen (V b) := isOpen_sUnion fun _ ha ↦ ha.1
  have hVU (b : B) : V b ×ˢ b.val ⊆ U := by
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    obtain ⟨a, ha, hxa⟩ := mem_sUnion.mp hx
    exact ha.2 ⟨hxa, hy⟩
  have he : U = ⋃ b : B, V b ×ˢ b.val := by
    apply Subset.antisymm
    · rintro ⟨x, y⟩ hxy
      obtain ⟨a, c, ha, hc, hxa, hyc, hac⟩ := isOpen_prod_iff.mp hU x y hxy
      obtain ⟨b, hb, hyb, hbc⟩ := hB.exists_subset_of_mem_open hyc hc
      refine mem_iUnion.mpr ⟨⟨b, hb⟩, ?_, hyb⟩
      exact mem_sUnion.mpr ⟨a, ⟨ha, (prod_mono subset_rfl hbc).trans hac⟩, hxa⟩
    · exact iUnion_subset hVU
  have hg (b : B) : IsGδ (V b ×ˢ b.val)ᶜ := by
    have he' : (V b ×ˢ b.val)ᶜ =
        Prod.fst ⁻¹' (V b)ᶜ ∪ Prod.snd ⁻¹' b.valᶜ := by ext p; simp; tauto
    rw [he']
    exact ((hX _ (hVo b).isClosed_compl).preimage continuous_fst).union
      ((hY _ (hB.isOpen b.property).isClosed_compl).preimage continuous_snd)
  have he' : F = ⋂ b : B, (V b ×ˢ b.val)ᶜ := by
    rw [← compl_iUnion, ← he]
    exact (compl_compl F).symm
  rw [he']
  exact IsGδ.iInter hg

end TopologyByExample

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.PerfectCountableProducts
section _Consolidated_025

/-!
# Perfectness of countable products from finite initial products

If every finite initial product has G-delta closed sets, then so does the whole
countable product. Each open set is a countable union of inverse images of open
sets in finite initial products. Taking complements reduces the conclusion to
countable intersections of G-delta sets. No normality or separation hypothesis
is used.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- Heath–Michael's finite-initial-product criterion for closed G-delta sets. -/
theorem isGδ_closed_pi_of_finite_initial_products
    (X : ℕ → Type*) [∀ i, TopologicalSpace (X i)]
    (hfin : ∀ n (F : Set (∀ i : Fin n, X i)), IsClosed F → IsGδ F)
    {F : Set (∀ i, X i)} (hF : IsClosed F) : IsGδ F := by
  classical
  let r (n : ℕ) (x : ∀ i, X i) : ∀ i : Fin n, X i := fun i ↦ x i
  have hr (n : ℕ) : Continuous (r n) := continuous_pi fun i ↦ continuous_apply i.val
  let V (n : ℕ) : Set (∀ i : Fin n, X i) :=
    ⋃₀ {W | IsOpen W ∧ r n ⁻¹' W ⊆ Fᶜ}
  have hVo (n : ℕ) : IsOpen (V n) := isOpen_sUnion fun _ hW ↦ hW.1
  have hVU (n : ℕ) : r n ⁻¹' V n ⊆ Fᶜ := by
    intro x hx
    obtain ⟨W, hW, hxW⟩ := mem_sUnion.1 hx
    exact hW.2 hxW
  have hcover : Fᶜ = ⋃ n, r n ⁻¹' V n := by
    apply Subset.antisymm
    · intro x hx
      obtain ⟨J, A, hA, hsub⟩ := isOpen_pi_iff.1 hF.isOpen_compl x hx
      let n := J.sup id + 1
      have hJn (j : ℕ) (hj : j ∈ J) : j < n := by
        have h := Finset.le_sup (f := id) hj
        change j ≤ J.sup id at h
        dsimp [n]
        omega
      let W : Set (∀ i : Fin n, X i) := {y | ∀ i : Fin n, i.val ∈ J → y i ∈ A i.val}
      have hWo : IsOpen W := by
        have he : W = ⋂ i : Fin n, ⋂ (_ : i.val ∈ J),
            (fun y : ∀ i : Fin n, X i ↦ y i) ⁻¹' A i.val := by
          ext y
          simp [W]
        rw [he]
        exact isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun hi ↦
          ((hA i.val hi).1).preimage (continuous_apply i)
      have hWU : r n ⁻¹' W ⊆ Fᶜ := by
        intro y hy
        apply hsub
        intro j hj
        exact hy ⟨j, hJn j hj⟩ hj
      exact mem_iUnion.2 ⟨n, mem_sUnion.2 ⟨W, ⟨hWo, hWU⟩,
        fun i hi ↦ (hA i.val hi).2⟩⟩
    · exact iUnion_subset hVU
  have he : F = ⋂ n, r n ⁻¹' (V n)ᶜ := by
    simpa only [compl_compl, compl_iUnion, ← preimage_compl] using congrArg compl hcover
  rw [he]
  exact IsGδ.iInter fun n ↦ (hfin n (V n)ᶜ (hVo n).isClosed_compl).preimage (hr n)

end TopologyByExample

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.RadialSequentiallyDiscrete
section _Consolidated_026

/-!
# Radial sequentially discrete spaces are countable dense homogeneous

Every radial, sequentially discrete topological space `X` is vacuously countable dense
homogeneous (`CountableDenseHomogeneousSpace X`): any countable dense subset `D ⊆ X` must equal
`Set.univ`.

Indeed, if `x ∉ D`, then `x ∈ closure D`, so radiality yields a nonempty well-ordered subset
`S ⊆ D` converging to `x`. Because `S ⊆ D` is countable, `(S, ≤)` either has a greatest element
`m` (yielding a constant sequence `n ↦ m` converging to `x`) or has no greatest element (allowing
a cofinal sequence `u : ℕ → S` converging to `x`). In either case sequential discreteness forces
`x ∈ S ⊆ D`, a contradiction. Hence every countable dense subset equals `Set.univ`, and the
identity homeomorphism maps any two of them onto each other.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- In a radial, sequentially discrete space, every countable dense subset is the whole space. -/
theorem eq_univ_of_countable_dense_of_radial_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [hRad : RadialSpace X] [hSD : SequentiallyDiscreteSpace X]
    {D : Set X} (hDcnt : D.Countable) (hDdense : Dense D) : D = univ := by
  apply eq_univ_of_forall
  intro x
  by_contra hxD
  have hxcl : x ∈ closure D := hDdense x
  obtain ⟨S, hSne, hLin, hWF, hSD_sub, hTend⟩ := hRad.out D x hxcl
  let _ : Nonempty S := hSne
  let _ : LinearOrder S := hLin
  let _ : WellFoundedLT S := hWF
  have hScnt : Countable S := (hDcnt.mono hSD_sub).to_subtype
  by_cases htop : ∃ m : S, ∀ s : S, s ≤ m
  · obtain ⟨m, hm⟩ := htop
    have hconst : Tendsto (fun _ : ℕ ↦ m.val) atTop (𝓝 x) := by
      refine hTend.comp (tendsto_atTop_atTop.2 fun b ↦ ⟨0, fun _ _ ↦ hm b⟩)
    obtain ⟨n, hn⟩ := (hSD.eventually_eq_of_tendsto _ x hconst).exists
    exact hxD (hSD_sub (hn ▸ m.property))
  · push Not at htop
    obtain ⟨e, he⟩ := exists_surjective_nat S
    have hgt : ∀ s : S, ∃ t : S, s < t := fun s ↦ by
      obtain ⟨t, hts⟩ := htop s
      exact ⟨t, hts⟩
    choose next hnext using hgt
    let u : ℕ → S := Nat.rec (e 0) (fun n prev ↦ next (max prev (e (n + 1))))
    have hu_mono : ∀ n, u n ≤ u (n + 1) := fun n ↦
      (le_max_left (u n) (e (n + 1))).trans (hnext _).le
    have hu_ge_e : ∀ n, e n ≤ u n := fun n ↦ by
      cases n with
      | zero => exact le_rfl
      | succ k => exact (le_max_right (u k) (e (k + 1))).trans (hnext _).le
    have hu_cofinal : Tendsto u atTop atTop := by
      refine tendsto_atTop_atTop.2 fun s ↦ ?_
      obtain ⟨N, rfl⟩ := he s
      refine ⟨N, fun n hn ↦ (hu_ge_e N).trans ?_⟩
      exact (monotone_nat_of_le_succ hu_mono) hn
    have hseq : Tendsto (fun n ↦ (u n).val) atTop (𝓝 x) := hTend.comp hu_cofinal
    obtain ⟨n, hn⟩ := (hSD.eventually_eq_of_tendsto _ x hseq).exists
    exact hxD (hSD_sub (hn ▸ (u n).property))

/-- Every radial, sequentially discrete topological space is countable dense homogeneous. -/
theorem radial_sequentiallyDiscrete_countableDenseHomogeneous {X : Type*} [TopologicalSpace X]
    [RadialSpace X] [SequentiallyDiscreteSpace X] : CountableDenseHomogeneousSpace X :=
  ⟨fun D₁ D₂ h1c h1d h2c h2d ↦ ⟨Homeomorph.refl X, by
    rw [eq_univ_of_countable_dense_of_radial_sequentiallyDiscrete h1c h1d,
      eq_univ_of_countable_dense_of_radial_sequentiallyDiscrete h2c h2d]
    simp⟩⟩

end TopologyByExample

end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.SecondCountable
section _Consolidated_027

/-!
# Second countability of a topology generated by two topologies

## Main statements

* `TopologyByExample.secondCountableTopology_inf`: if two topologies on the same type are second
  countable, then so is the topology generated by the union of their open sets.

## Tags

second countable, infimum of topologies

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample

/-- If two topologies on the same type are second countable, then so is their infimum (the
topology generated by the union of their open sets). -/
theorem secondCountableTopology_inf {α : Type*} {t₁ t₂ : TopologicalSpace α}
    (h₁ : @SecondCountableTopology α t₁) (h₂ : @SecondCountableTopology α t₂) :
    @SecondCountableTopology α (t₁ ⊓ t₂) := by
  rw [inf_eq_iInf]
  exact secondCountableTopology_iInf fun b ↦ by cases b <;> assumption

end TopologyByExample

end

end _Consolidated_027

-- Source: TopologyByExample.Theorems.SecondCountableSubmetrizable
section _Consolidated_028

/-!
# Second countable functionally Hausdorff spaces are submetrizable

Let `X` be functionally Hausdorff and second countable. For each pair of distinct points choose a
continuous real function separating them; the pairs it separates form an open subset of `X × X`.
These open sets cover the complement of the diagonal, which is Lindelöf because `X × X` is second
countable, so countably many of the functions already separate all pairs of distinct points.
Together they give a continuous injection of `X` into a countable power of `ℝ`, which is
metrizable, and the topology induced by this injection is a coarser metrizable topology.

Main result:
`TopologyByExample.submetrizableSpace_of_secondCountableTopology_of_functionallyHausdorffSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A second countable functionally Hausdorff space is submetrizable. -/
theorem submetrizableSpace_of_secondCountableTopology_of_functionallyHausdorffSpace
    [FunctionallyHausdorffSpace X] [SecondCountableTopology X] :
    SubmetrizableSpace X := by
  let P := {p : X × X // p.1 ≠ p.2}
  choose sep hsep using fun p : P ↦
    (functionallyHausdorffSpace_iff_real (X := X)).1 inferInstance p.val.1 p.val.2 p.property
  let U : P → Set (X × X) := fun p ↦ {q | sep p q.1 ≠ sep p q.2}
  have hUo : ∀ p, IsOpen (U p) := fun p ↦
    isOpen_ne_fun ((sep p).continuous.comp continuous_fst) ((sep p).continuous.comp continuous_snd)
  have hcov : {q : X × X | q.1 ≠ q.2} ⊆ ⋃ p, U p := fun q hq ↦
    mem_iUnion.mpr ⟨⟨q, hq⟩, hsep ⟨q, hq⟩⟩
  obtain ⟨r, hr, hrcov⟩ :=
    (HereditarilyLindelofSpace.isLindelof _).elim_countable_subcover U hUo hcov
  have : Countable r := hr.to_subtype
  let e : X → (r → ℝ) := fun x p ↦ sep p x
  have hecont : Continuous e := continuous_pi fun p ↦ (sep p).continuous
  have heinj : Function.Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨p, hp, hpq⟩ := mem_iUnion₂.mp (hrcov (show (x, y) ∈ {q : X × X | q.1 ≠ q.2} from hne))
    exact hpq (congrFun hxy ⟨p, hp⟩)
  refine ⟨⟨induced e inferInstance, hecont.le_induced, ?_⟩⟩
  let _ : TopologicalSpace X := induced e inferInstance
  exact IsEmbedding.metrizableSpace (f := e) ⟨⟨rfl⟩, heinj⟩

end TopologyByExample

end

end _Consolidated_028

-- Source: TopologyByExample.Theorems.SelectiveUltrafilters
section _Consolidated_029

/-!
# Selective ultrafilters and finite partition properties

The function definition of selectivity and the diagonal selection property
are kept explicit. Diagonal selection gives homogeneous members for every
finite colouring of fixed-size finite subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.UltrafilterProperties

/-- An ultrafilter is selective if every natural-valued function is constant or injective
on one of its members. Nonprincipality is a separate hypothesis. -/
def IsSelective (U : Ultrafilter ℕ) : Prop :=
  ∀ f : ℕ → ℕ, ∃ H ∈ U, (∃ k, ∀ n ∈ H, f n = k) ∨ Set.InjOn f H

/-- The diagonal selection property for a sequence of ultrafilter members. -/
def HasDiagonalSelection (U : Ultrafilter ℕ) : Prop :=
  ∀ A : ℕ → Set ℕ, (∀ n, A n ∈ U) → ∃ H ∈ U,
    ∀ n ∈ H, ∀ m ∈ H, n < m → m ∈ A n

/-- Every finite colouring of the n-element subsets has a homogeneous ultrafilter member. -/
def HasFiniteRamseyProperty (U : Ultrafilter ℕ) : Prop :=
  ∀ n r : ℕ, ∀ c : Finset ℕ → Fin r, ∃ H ∈ U, ∃ i : Fin r,
    ∀ s : Finset ℕ, (s : Set ℕ) ⊆ H → s.card = n → c s = i

/-- A finite-valued function is constant on some ultrafilter member. -/
theorem exists_constant_member {U : Ultrafilter ℕ} {Y : Type*} [Finite Y] (f : ℕ → Y) :
    ∃ i : Y, {n | f n = i} ∈ U :=
  Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun n ↦ ⟨f n, rfl⟩)

/-- Diagonal selection yields homogeneous sets for every finite exponent and finite
number of colours. -/
theorem HasDiagonalSelection.finiteRamsey {U : Ultrafilter ℕ} (hU : HasDiagonalSelection U) :
    HasFiniteRamseyProperty U := by
  intro n
  induction n with
  | zero =>
    intro r c
    refine ⟨univ, univ_mem, c ∅, fun s _ hs ↦ ?_⟩
    rw [Finset.card_eq_zero.mp hs]
  | succ n ih =>
    intro r c
    choose A hA i hi using fun a : ℕ ↦ ih r (fun s ↦ c (insert a s))
    obtain ⟨j, hj⟩ := exists_constant_member i
    obtain ⟨H, hH, hHA⟩ := hU A hA
    refine ⟨H ∩ {a | i a = j}, inter_mem hH hj, j, fun s hs hcard ↦ ?_⟩
    have hsne : s.Nonempty := Finset.card_pos.mp (hcard ▸ Nat.succ_pos n)
    let a := s.min' hsne
    have has : a ∈ s := Finset.min'_mem s hsne
    have haH : a ∈ H := (hs has).1
    have hai : i a = j := (hs has).2
    have hsub : (↑(s.erase a) : Set ℕ) ⊆ A a := by
      intro b hb
      have hbs := Finset.mem_erase.mp hb
      exact hHA a haH b (hs hbs.2).1
        (lt_of_le_of_ne (Finset.min'_le s b hbs.2) hbs.1.symm)
    have hc : (s.erase a).card = n := by
      rw [Finset.card_erase_of_mem has, hcard]
      omega
    have hh := hi a (s.erase a) hsub hc
    simpa only [Finset.insert_erase has, hai] using hh

/-- The finite partition property implies the constant-or-injective function
characterization of selectivity. -/
theorem HasFiniteRamseyProperty.isSelective {U : Ultrafilter ℕ}
    (hU : HasFiniteRamseyProperty U) : IsSelective U := by
  classical
  intro f
  let c : Finset ℕ → Fin 2 := fun s ↦
    if ∀ a ∈ s, ∀ b ∈ s, f a = f b then 0 else 1
  obtain ⟨H, hH, i, hi⟩ := hU 2 2 c
  have hpair (a b : ℕ) : (∀ x ∈ ({a, b} : Finset ℕ),
      ∀ y ∈ ({a, b} : Finset ℕ), f x = f y) ↔ f a = f b := by
    simp only [Finset.mem_insert, Finset.mem_singleton]
    aesop
  have hc (a : ℕ) (ha : a ∈ H) (b : ℕ) (hb : b ∈ H) (hab : a ≠ b) :
      (if f a = f b then (0 : Fin 2) else 1) = i := by
    have hh := hi {a, b} (by simpa only [Finset.coe_insert, Finset.coe_singleton,
      insert_subset_iff, singleton_subset_iff] using And.intro ha hb)
      (Finset.card_pair hab)
    simpa only [c, hpair] using hh
  refine ⟨H, hH, ?_⟩
  by_cases hi0 : i = 0
  · left
    obtain ⟨a, ha⟩ := Ultrafilter.nonempty_of_mem hH
    refine ⟨f a, fun b hb ↦ ?_⟩
    by_cases hba : b = a
    · exact congrArg f hba
    · have hh := hc b hb a ha hba
      rw [hi0] at hh
      by_contra hne
      simp only [hne, ite_false] at hh
      exact (by decide : (1 : Fin 2) ≠ 0) hh
  · right
    intro a ha b hb he
    by_contra hab
    have hh := hc a ha b hb hab
    simp only [he, ite_true] at hh
    exact hi0 hh.symm

end TopologyByExample.UltrafilterProperties

end

end _Consolidated_029

-- Source: TopologyByExample.Theorems.SmallCardinalityLargeWeight
section _Consolidated_030

/-!
# Spaces with fewer than continuum many points and weight above the continuum

A space with `κ` points has at most `2 ^ κ` open sets, so its weight is at most `2 ^ κ`. This
file shows that the bound is attained up to the continuum: a space with fewer than `𝔠` points and
weight greater than `𝔠` exists exactly when `𝔠 < 2 ^ κ` for some cardinal `κ < 𝔠`.

The example is built from an independent family. For an infinite set `α`, the points are the
pairs `(F, 𝒢)` of a finite set `F ⊆ α` and a finite family `𝒢` of finite subsets of `α`; there
are `#α` of them. Each `S ⊆ α` gives the set `basicSet S` of pairs for which `S` agrees on `F`
with a member of `𝒢`, and these sets generate the topology. The pair `(∅, {∅})` lies in every
`basicSet S`, while for finitely many sets `S₁, …, Sₙ` and a further set `T` some pair lies in
every `basicSet Sᵢ` and outside `basicSet T`. Hence a member of a base that contains `(∅, {∅})`
is contained in `basicSet T` for only finitely many `T`, and a base has at least `2 ^ #α`
members whenever that cardinal is uncountable.

## Main results

* `IndependentFamilySpace.mk_eq`: the space on an infinite set `α` has `#α` points.
* `IndependentFamilySpace.not_weightAtMostContinuum`: its weight exceeds `𝔠` when `𝔠 < 2 ^ #α`.
* `exists_mk_lt_continuum_not_weightAtMostContinuum_iff`: the cardinal criterion.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

universe u

namespace TopologyByExample

/-- The points of the independent-family space on `α`: a finite subset of `α` together with a
finite family of finite subsets of `α`. -/
structure IndependentFamilySpace (α : Type u) where
  /-- The finite set on which subsets of `α` are compared. -/
  support : Finset α
  /-- The finite family of traces. -/
  traces : Finset (Finset α)

namespace IndependentFamilySpace

variable {α : Type u}

/-- The points of the space correspond to pairs. -/
def equivProd (α : Type u) : IndependentFamilySpace α ≃ Finset α × Finset (Finset α) where
  toFun p := (p.support, p.traces)
  invFun q := ⟨q.1, q.2⟩

/-- The space on an infinite set `α` has `#α` points. -/
theorem mk_eq (α : Type u) [Infinite α] : #(IndependentFamilySpace α) = #α := by
  rw [(equivProd α).cardinal_eq, mk_prod, lift_id, lift_id, mk_finset_of_infinite,
    mk_finset_of_infinite, mk_finset_of_infinite, mul_eq_self (aleph0_le_mk α)]

/-- The points at which `S` agrees, on the support, with a member of the family of traces. -/
def basicSet (S : Set α) : Set (IndependentFamilySpace α) :=
  {p | ∃ G ∈ p.traces, ∀ x ∈ p.support, x ∈ S ↔ x ∈ G}

/-- The point with empty support whose only trace is the empty set. -/
def base : IndependentFamilySpace α := ⟨∅, {∅}⟩

theorem base_mem_basicSet (S : Set α) : base ∈ basicSet S :=
  ⟨∅, Finset.mem_singleton_self _, fun _ hx ↦ absurd hx (Finset.notMem_empty _)⟩

/-- The sets `basicSet S` form an independent family: finitely many of them never have their
intersection contained in a further one. -/
theorem exists_mem_basicSet_notMem (𝒮 : Finset (Set α)) {T : Set α} (hT : T ∉ 𝒮) :
    ∃ p : IndependentFamilySpace α, (∀ S ∈ 𝒮, p ∈ basicSet S) ∧ p ∉ basicSet T := by
  classical
  have h (S : Set α) (hS : S ∈ 𝒮) : ∃ x, ¬(x ∈ T ↔ x ∈ S) := by
    by_contra! hx
    exact hT ((Set.ext hx : T = S) ▸ hS)
  choose x hx using h
  let F : Finset α := 𝒮.attach.image fun S ↦ x S.val S.property
  have hF (S : Set α) (hS : S ∈ 𝒮) : x S hS ∈ F :=
    Finset.mem_image.2 ⟨⟨S, hS⟩, Finset.mem_attach _ _, rfl⟩
  refine ⟨⟨F, 𝒮.image fun S ↦ F.filter (· ∈ S)⟩, fun S hS ↦ ?_, ?_⟩
  · exact ⟨F.filter (· ∈ S), Finset.mem_image_of_mem _ hS, fun y hy ↦ by simp [hy]⟩
  · rintro ⟨G, hG, hTG⟩
    obtain ⟨S, hS, rfl⟩ := Finset.mem_image.1 hG
    refine hx S hS ((hTG _ (hF S hS)).trans ?_)
    simp [hF S hS]

/-- The topology generated by the sets `basicSet S`. -/
instance : TopologicalSpace (IndependentFamilySpace α) := generateFrom (range basicSet)

theorem isOpen_basicSet (S : Set α) : IsOpen (basicSet S) :=
  isOpen_generateFrom_of_mem (mem_range_self S)

/-- An open set containing `base` contains a finite intersection of the sets `basicSet S`. -/
theorem exists_finset_of_isOpen {U : Set (IndependentFamilySpace α)} (hU : IsOpen U)
    (h0 : base ∈ U) :
    ∃ 𝒮 : Finset (Set α), ∀ p, (∀ S ∈ 𝒮, p ∈ basicSet S) → p ∈ U := by
  classical
  change GenerateOpen (range basicSet) U at hU
  induction hU with
  | basic U hU =>
    obtain ⟨S, rfl⟩ := hU
    exact ⟨{S}, fun p hp ↦ hp S (Finset.mem_singleton_self S)⟩
  | univ => exact ⟨∅, fun p _ ↦ mem_univ p⟩
  | inter U V _ _ ihU ihV =>
    obtain ⟨𝒮, h𝒮⟩ := ihU h0.1
    obtain ⟨𝒯, h𝒯⟩ := ihV h0.2
    exact ⟨𝒮 ∪ 𝒯, fun p hp ↦ ⟨h𝒮 p fun S hS ↦ hp S (Finset.mem_union_left _ hS),
      h𝒯 p fun S hS ↦ hp S (Finset.mem_union_right _ hS)⟩⟩
  | sUnion K _ ih =>
    obtain ⟨V, hV, h0V⟩ := h0
    obtain ⟨𝒮, h𝒮⟩ := ih V hV h0V
    exact ⟨𝒮, fun p hp ↦ ⟨V, hV, h𝒮 p hp⟩⟩

/-- The weight of the space on `α` exceeds the continuum when `α` has more than continuum many
subsets. -/
theorem not_weightAtMostContinuum (h : 𝔠 < #(Set α)) :
    ¬WeightAtMostContinuum (IndependentFamilySpace α) := by
  rintro ⟨B, hB, hBc⟩
  have h1 (b : Set (IndependentFamilySpace α)) : ∃ 𝒮 : Finset (Set α),
      b ∈ B → base ∈ b → ∀ p, (∀ S ∈ 𝒮, p ∈ basicSet S) → p ∈ b := by
    by_cases hb : b ∈ B ∧ base ∈ b
    · obtain ⟨𝒮, h𝒮⟩ := exists_finset_of_isOpen (hB.isOpen hb.1) hb.2
      exact ⟨𝒮, fun _ _ ↦ h𝒮⟩
    · exact ⟨∅, fun hbB h0 ↦ (hb ⟨hbB, h0⟩).elim⟩
  choose 𝒮 h𝒮 using h1
  have hcover : (univ : Set (Set α)) ⊆ ⋃ b : B, (𝒮 b : Set (Set α)) := by
    intro T _
    obtain ⟨b, hbB, h0b, hbT⟩ :=
      hB.exists_subset_of_mem_open (base_mem_basicSet T) (isOpen_basicSet T)
    refine mem_iUnion.2 ⟨⟨b, hbB⟩, ?_⟩
    by_contra hT
    obtain ⟨p, hp, hpT⟩ := exists_mem_basicSet_notMem (𝒮 b) (T := T) (by simpa using hT)
    exact hpT (hbT (h𝒮 b hbB h0b p hp))
  have hle : #(Set α) ≤ 𝔠 :=
    calc #(Set α) = #(univ : Set (Set α)) := mk_univ.symm
      _ ≤ #(⋃ b : B, (𝒮 b : Set (Set α))) := mk_le_mk_of_subset hcover
      _ ≤ #B * ⨆ b : B, #(𝒮 b : Set (Set α)) := mk_iUnion_le _
      _ ≤ 𝔠 * ℵ₀ := mul_le_mul' hBc
        (ciSup_le' fun b ↦ (Finset.finite_toSet (𝒮 b)).lt_aleph0.le)
      _ = 𝔠 := continuum_mul_aleph0
  exact h.not_ge hle

end IndependentFamilySpace

/-- A space with fewer than continuum many points whose weight exceeds the continuum exists
exactly when some cardinal below the continuum has more than continuum many subsets. -/
theorem exists_mk_lt_continuum_not_weightAtMostContinuum_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), #X < 𝔠 ∧ ¬WeightAtMostContinuum X) ↔
      ∃ κ : Cardinal.{u}, κ < 𝔠 ∧ 𝔠 < 2 ^ κ := by
  constructor
  · rintro ⟨X, _, hX, hw⟩
    refine ⟨#X, hX, lt_of_not_ge fun h ↦ hw ⟨⟨{U | IsOpen U}, isTopologicalBasis_opens, ?_⟩⟩⟩
    exact (mk_set_le _).trans ((mk_set (α := X)).trans_le h)
  · rintro ⟨κ, hκ, hpow⟩
    induction κ using Cardinal.inductionOn with
    | _ α =>
      have : Infinite α := by
        by_contra hfin
        rw [not_infinite_iff_finite] at hfin
        exact (hpow.trans ((power_lt_aleph0 ofNat_lt_aleph0
          (lt_aleph0_of_finite α)).trans_le aleph0_le_continuum)).false
      exact ⟨IndependentFamilySpace α, inferInstance, by rwa [IndependentFamilySpace.mk_eq],
        IndependentFamilySpace.not_weightAtMostContinuum (by rwa [mk_set])⟩

end TopologyByExample

end

end _Consolidated_030

-- Source: TopologyByExample.Theorems.SuccessorCardinalStages
section _Consolidated_031

/-!
# Small families of stages below a successor cardinal

The initial ordinal of kappa-plus has initial segments of size at most kappa.
The union of kappa many such segments still has size at most kappa, so every
kappa-sized family of stages has a strict upper bound. This is the precise
boundedness fact needed by the closing-off argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal Ordinal Order

namespace TopologyByExample.CardinalFunctions.SuccessorStages

universe u

/-- A small-universe representative of the initial ordinal of kappa-plus. -/
abbrev Stage (κ : Cardinal.{u}) := (succ κ).ord.ToType

/-- The stage type has exactly successor cardinality. -/
theorem cardinal_stage (κ : Cardinal.{u}) : #(Stage κ) = succ κ :=
  mk_ord_toType _

/-- The order on stages has the initial ordinal of its cardinality as order type. -/
theorem initial_order (κ : Cardinal.{u}) : (Cardinal.ord #(Stage κ)) = typeLT (Stage κ) := by
  rw [cardinal_stage, type_toType]

/-- Every proper initial segment has at most kappa elements. -/
theorem cardinal_Iio_le {κ : Cardinal.{u}} (a : Stage κ) : #(Iio a) ≤ κ := by
  have h := mk_Iio_lt a (initial_order κ)
  rw [cardinal_stage] at h
  exact le_of_lt_succ h

/-- For infinite kappa, a closed initial segment also has at most kappa elements. -/
theorem cardinal_Iic_le {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (a : Stage κ) :
    #(Iic a) ≤ κ := by
  have h := mk_Iic_lt a (initial_order κ)
    (by simpa only [cardinal_stage] using hκ.trans (le_succ κ))
  rw [cardinal_stage] at h
  exact le_of_lt_succ h

/-- A family of at most kappa stages has a strict upper bound below kappa-plus. -/
theorem exists_strict_upper_bound {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    {ι : Type u} (hι : #ι ≤ κ) (f : ι → Stage κ) : ∃ a, ∀ i, f i < a := by
  classical
  let S : Set (Stage κ) := ⋃ i, Iic (f i)
  have hS : #S ≤ κ := by
    calc
      #S ≤ #ι * ⨆ i, #(Iic (f i)) := mk_iUnion_le _
      _ ≤ κ * κ := mul_le_mul' hι (ciSup_le' fun i => cardinal_Iic_le hκ (f i))
      _ = κ := mul_eq_self hκ
  have hne : S ≠ Set.univ := by
    intro he
    have hle : succ κ ≤ κ := by simpa only [he, mk_univ, cardinal_stage] using hS
    exact (lt_succ κ).not_ge hle
  obtain ⟨a, ha⟩ := not_forall.mp (fun hh => hne (eq_univ_of_forall hh))
  refine ⟨a, fun i => lt_of_not_ge ?_⟩
  intro hai
  exact ha (mem_iUnion.mpr ⟨i, hai⟩)

/-- There is at least one stage for every infinite cardinal. -/
theorem nonempty_stage {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) : Nonempty (Stage κ) := by
  obtain ⟨a, _⟩ := exists_strict_upper_bound hκ
    (show #(PEmpty.{u + 1}) ≤ κ by simp) PEmpty.elim
  exact ⟨a⟩

/-- Every stage has a strictly later stage. -/
theorem exists_later {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (a : Stage κ) :
    ∃ b, a < b := by
  obtain ⟨b, hb⟩ := exists_strict_upper_bound hκ
    (show #(PUnit.{u + 1}) ≤ κ by simpa using one_le_aleph0.trans hκ) (fun _ => a)
  exact ⟨b, hb PUnit.unit⟩

end TopologyByExample.CardinalFunctions.SuccessorStages

end

end _Consolidated_031

-- Source: TopologyByExample.Theorems.Towers
section _Consolidated_032

/-!
# Almost inclusion and towers

A set `s` is *almost contained* in a set `t`, written `s ⊆* t`, if `s \ t` is finite. A
*pseudo-intersection* of a family of sets is a set almost contained in each member of the family.

A *tower* (on `ℕ`) is a family `T : ι → Set ℕ` of infinite sets, indexed by a preorder, which is
strictly almost decreasing (for `i ≤ j` we have `T j ⊆* T i`, and for `i < j` the difference
`T i \ T j` is infinite) and has no infinite pseudo-intersection. Indexed by a well order, these are
exactly the towers of the set-theoretic literature, which are sets of infinite subsets of `ℕ`
well ordered by reverse almost inclusion with no infinite pseudo-intersection; there, distinct
members are never equal modulo finite sets, which is our strictness condition.

## Main definitions

* `TopologyByExample.AlmostSubset s t`, notation `s ⊆* t` (scoped in `TopologyByExample`):
  `s \ t` is finite.
* `TopologyByExample.IsTower T`: `T` is a tower.

## Main statements

* `TopologyByExample.exists_infinite_forall_almostSubset`: a countable directed almost decreasing
  family of infinite subsets of `ℕ` has an infinite pseudo-intersection (the diagonal lemma).
* `TopologyByExample.IsTower.exists_forall_lt_of_countable`: every countable set of indices of a
  tower indexed by a linear order is bounded above, strictly.
* `TopologyByExample.IsTower.comp`: restricting a tower along a strictly monotone map with cofinal
  range gives a tower.

## References

* E. K. van Douwen, *The integers and topology*, in *Handbook of Set-Theoretic Topology*
  (K. Kunen, J. E. Vaughan, eds.), North-Holland, 1984, sections 3 and 5.

## Tags

almost inclusion, pseudo-intersection, tower, tower number

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Cardinal Ordinal

namespace TopologyByExample

/-! ### Almost inclusion -/

section AlmostSubset

variable {α : Type*} {s t u : Set α}

/-- The set `s` is *almost contained* in `t`, written `s ⊆* t`, if `s \ t` is finite. -/
def AlmostSubset (s t : Set α) : Prop :=
  (s \ t).Finite

@[inherit_doc] scoped infix:50 " ⊆* " => AlmostSubset

/-- Unfolding almost inclusion. -/
theorem almostSubset_iff : s ⊆* t ↔ (s \ t).Finite :=
  Iff.rfl

/-- Almost inclusion is eventual inclusion along the cofinite filter. -/
theorem almostSubset_iff_eventuallyLE : s ⊆* t ↔ s ≤ᶠ[cofinite] t := by
  rw [EventuallySubset, eventually_cofinite, almostSubset_iff]
  exact Iff.of_eq (congrArg _ (ext fun x ↦ by simp [Set.mem_sdiff]))

/-- `s` fails to be almost contained in `t` iff `s \ t` is infinite. -/
theorem not_almostSubset_iff : ¬s ⊆* t ↔ (s \ t).Infinite :=
  Iff.rfl

/-- Inclusion implies almost inclusion. -/
theorem almostSubset_of_subset (h : s ⊆ t) : s ⊆* t := by
  simp [almostSubset_iff, sdiff_eq_empty.2 h]

/-- Almost inclusion is reflexive. -/
@[refl, simp]
theorem AlmostSubset.refl (s : Set α) : s ⊆* s :=
  almostSubset_of_subset subset_rfl

/-- Almost inclusion is reflexive. -/
theorem AlmostSubset.rfl : s ⊆* s :=
  AlmostSubset.refl s

/-- A finite set is almost contained in every set. -/
theorem _root_.Set.Finite.almostSubset (hs : s.Finite) (t : Set α) : s ⊆* t :=
  hs.sdiff

/-- Almost inclusion is transitive. -/
theorem AlmostSubset.trans (hst : s ⊆* t) (htu : t ⊆* u) : s ⊆* u :=
  (hst.union htu).subset fun x hx ↦ by by_cases hxt : x ∈ t <;> simp_all

/-- Almost inclusion followed by inclusion is almost inclusion. -/
theorem AlmostSubset.trans_subset (hst : s ⊆* t) (htu : t ⊆ u) : s ⊆* u :=
  hst.trans (almostSubset_of_subset htu)

/-- Inclusion followed by almost inclusion is almost inclusion. -/
theorem AlmostSubset.subset_trans (hst : s ⊆ t) (htu : t ⊆* u) : s ⊆* u :=
  (almostSubset_of_subset hst).trans htu

/-- If an infinite set is almost contained in `t`, then `t` is infinite. -/
theorem AlmostSubset.infinite (hst : s ⊆* t) (hs : s.Infinite) : t.Infinite := fun ht ↦
  hs <| (hst.union ht).subset fun x hx ↦ by by_cases hxt : x ∈ t <;> simp_all

/-- If `s` is almost contained in `t` and `s \ u` is infinite, then so is `t \ u`. -/
theorem AlmostSubset.infinite_sdiff (hst : s ⊆* t) (hs : (s \ u).Infinite) :
    (t \ u).Infinite :=
  AlmostSubset.infinite (s := s \ u) (hst.subset fun _ hx ↦
    ⟨hx.1.1, fun hxt ↦ hx.2 ⟨hxt, hx.1.2⟩⟩) hs

/-- A set almost contained in each of finitely many sets is almost contained in their
intersection. -/
theorem almostSubset_biInter {ι : Type*} {I : Set ι} (hI : I.Finite) {t : ι → Set α}
    (h : ∀ i ∈ I, s ⊆* t i) : s ⊆* ⋂ i ∈ I, t i := by
  refine (hI.biUnion h).subset fun x hx ↦ ?_
  simp only [Set.mem_sdiff, mem_iInter, not_forall] at hx
  obtain ⟨hxs, i, hi, hxi⟩ := hx
  exact mem_biUnion hi ⟨hxs, hxi⟩

end AlmostSubset

/-! ### The diagonal lemma -/

/-- **Diagonal lemma**, sequential form: if every finite intersection `⋂ k ≤ n, T k` is infinite,
then the sequence `T` has an infinite pseudo-intersection. -/
theorem exists_infinite_forall_almostSubset_of_nat {T : ℕ → Set ℕ}
    (hT : ∀ n, (⋂ k ≤ n, T k).Infinite) : ∃ S : Set ℕ, S.Infinite ∧ ∀ n, S ⊆* T n := by
  choose x hx hxn using fun n ↦ (hT n).exists_gt n
  refine ⟨range x, infinite_of_forall_exists_gt fun b ↦ ⟨x b, mem_range_self b, hxn b⟩,
    fun n ↦ ?_⟩
  refine ((finite_Iio n).image x).subset ?_
  rintro _ ⟨⟨k, rfl⟩, hk⟩
  refine ⟨k, mem_Iio.2 (not_le.1 fun hnk ↦ hk ?_), rfl⟩
  exact mem_iInter₂.1 (hx k) n hnk

/-- **Diagonal lemma**: a countable, directed, almost decreasing family of infinite subsets of
`ℕ` has an infinite pseudo-intersection. -/
theorem exists_infinite_forall_almostSubset {ι : Type*} [Preorder ι] [IsDirectedOrder ι]
    [Countable ι] {T : ι → Set ℕ} (hinf : ∀ i, (T i).Infinite)
    (hT : ∀ ⦃i j⦄, i ≤ j → T j ⊆* T i) : ∃ S : Set ℕ, S.Infinite ∧ ∀ i, S ⊆* T i := by
  classical
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨univ, infinite_univ, isEmptyElim⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  obtain ⟨S, hS, hST⟩ := exists_infinite_forall_almostSubset_of_nat (T := T ∘ e) fun n ↦ by
    obtain ⟨u, hu⟩ := ((Finset.range (n + 1)).image e).exists_le
    refine AlmostSubset.infinite ?_ (hinf u)
    refine almostSubset_biInter (finite_Iic n) fun k hk ↦ hT (hu _ ?_)
    exact Finset.mem_image_of_mem e (Finset.mem_range.2 (Nat.lt_succ_of_le hk))
  refine ⟨S, hS, fun i ↦ ?_⟩
  obtain ⟨n, rfl⟩ := he i
  exact hST n

/-! ### Towers -/

/-- A *tower* on `ℕ` is a family `T : ι → Set ℕ` of infinite sets which is strictly almost
decreasing (`T j ⊆* T i` for `i ≤ j`, and `T i \ T j` is infinite for `i < j`) and has no infinite
pseudo-intersection: no infinite set is almost contained in every `T i`.

The *tower number* `𝔱` is the least length of a tower indexed by an ordinal, see
`TopologyByExample.towerNumber`. -/
structure IsTower {ι : Type*} [Preorder ι] (T : ι → Set ℕ) : Prop where
  /-- Every member of a tower is infinite. -/
  infinite (i : ι) : (T i).Infinite
  /-- A tower is almost decreasing. -/
  almostSubset_of_le ⦃i j : ι⦄ : i ≤ j → T j ⊆* T i
  /-- A tower is strictly almost decreasing: a later member misses infinitely many points of an
  earlier one. -/
  infinite_sdiff_of_lt ⦃i j : ι⦄ : i < j → (T i \ T j).Infinite
  /-- A tower has no infinite pseudo-intersection. -/
  exists_not_almostSubset (S : Set ℕ) : S.Infinite → ∃ i, ¬S ⊆* T i

namespace IsTower

variable {ι κ : Type*} {T : ι → Set ℕ}

section Preorder

variable [Preorder ι]

/-- Every infinite set has infinitely many points outside some member of a tower. -/
theorem exists_infinite_sdiff (hT : IsTower T) {S : Set ℕ} (hS : S.Infinite) :
    ∃ i, (S \ T i).Infinite :=
  hT.exists_not_almostSubset S hS

/-- The complements of the members of a tower are almost increasing. -/
theorem compl_almostSubset_compl (hT : IsTower T) {i j : ι} (hij : i ≤ j) :
    (T i)ᶜ ⊆* (T j)ᶜ := by
  rw [almostSubset_iff, compl_sdiff_compl]
  exact hT.almostSubset_of_le hij

/-- The complements of the members of a tower are strictly almost increasing. -/
theorem infinite_compl_sdiff_compl (hT : IsTower T) {i j : ι} (hij : i < j) :
    ((T j)ᶜ \ (T i)ᶜ).Infinite := by
  rw [compl_sdiff_compl]
  exact hT.infinite_sdiff_of_lt hij

/-- Every infinite set meets the complement of some member of a tower in an infinite set. -/
theorem exists_infinite_inter_compl (hT : IsTower T) {S : Set ℕ} (hS : S.Infinite) :
    ∃ i, (S ∩ (T i)ᶜ).Infinite := by
  simpa only [sdiff_eq] using hT.exists_infinite_sdiff hS

/-- Restricting a tower along a strictly monotone map with cofinal range gives a tower. -/
theorem comp [PartialOrder κ] (hT : IsTower T) {f : κ → ι} (hf : StrictMono f)
    (hcof : IsCofinal (range f)) : IsTower (T ∘ f) where
  infinite k := hT.infinite (f k)
  almostSubset_of_le _ _ h := hT.almostSubset_of_le (hf.monotone h)
  infinite_sdiff_of_lt _ _ h := hT.infinite_sdiff_of_lt (hf h)
  exists_not_almostSubset S hS := by
    obtain ⟨i, hi⟩ := hT.exists_not_almostSubset S hS
    obtain ⟨_, ⟨k, rfl⟩, hik⟩ := hcof i
    exact ⟨k, fun hk ↦ hi (hk.trans (hT.almostSubset_of_le hik))⟩

/-- Reindexing a tower along an order isomorphism gives a tower. -/
theorem comp_orderIso [PartialOrder κ] (hT : IsTower T) (e : κ ≃o ι) : IsTower (T ∘ e) :=
  hT.comp e.strictMono (by rw [e.surjective.range_eq]; exact .univ)

/-- Restricting a tower to a cofinal set of indices gives a tower. -/
theorem comp_subtype {ι : Type*} [PartialOrder ι] {T : ι → Set ℕ} (hT : IsTower T) {s : Set ι}
    (hs : IsCofinal s) : IsTower fun i : s ↦ T i :=
  hT.comp (Subtype.strictMono_coe _) (by simpa using hs)

end Preorder

section LinearOrder

variable [LinearOrder ι]

/-- No countable set of indices of a tower is cofinal. -/
theorem not_isCofinal_of_countable (hT : IsTower T) {s : Set ι} (hs : s.Countable) :
    ¬IsCofinal s := by
  intro hcof
  have : Countable s := hs.to_subtype
  obtain ⟨S, hS, hST⟩ := exists_infinite_forall_almostSubset (T := fun j : s ↦ T j)
    (fun j ↦ hT.infinite j) (fun _ _ hjk ↦ hT.almostSubset_of_le hjk)
  obtain ⟨i, hi⟩ := hT.exists_not_almostSubset S hS
  obtain ⟨j, hjs, hij⟩ := hcof i
  exact hi ((hST ⟨j, hjs⟩).trans (hT.almostSubset_of_le hij))

/-- Every countable set of indices of a tower is strictly bounded above. -/
theorem exists_forall_lt_of_countable (hT : IsTower T) {s : Set ι} (hs : s.Countable) :
    ∃ i, ∀ j ∈ s, j < i :=
  not_isCofinal_iff.1 (hT.not_isCofinal_of_countable hs)

/-- Every countable set of indices of a tower is bounded above. -/
theorem bddAbove_of_countable (hT : IsTower T) {s : Set ι} (hs : s.Countable) : BddAbove s :=
  BddAbove.of_not_isCofinal (hT.not_isCofinal_of_countable hs)

/-- A tower has uncountably many members. -/
theorem uncountable (hT : IsTower T) : Uncountable ι := by
  rw [← not_countable_iff]
  intro h
  obtain ⟨i, hi⟩ := hT.exists_forall_lt_of_countable (countable_univ (α := ι))
  exact lt_irrefl i (hi i trivial)

/-- A tower has no last member. -/
theorem noMaxOrder (hT : IsTower T) : NoMaxOrder ι where
  exists_gt i := by
    by_contra! h
    obtain ⟨j, hj⟩ := hT.exists_not_almostSubset (T i) (hT.infinite i)
    exact hj (hT.almostSubset_of_le (h j))

/-- The complement of a member of a tower other than the first is infinite. -/
theorem infinite_compl_of_lt (hT : IsTower T) {i j : ι} (hij : i < j) : (T j)ᶜ.Infinite := by
  refine (hT.infinite_sdiff_of_lt hij).mono fun x hx ↦ ?_
  rw [Set.mem_sdiff] at hx
  exact hx.2

/-- The members of a tower are pairwise distinct. -/
theorem injective (hT : IsTower T) : Injective T := by
  intro i j hij
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · exact hT.infinite_sdiff_of_lt h (by simp [hij])
  · exact hT.infinite_sdiff_of_lt h (by simp [hij])

/-- A tower has at most continuum many members. -/
theorem mk_le_continuum {ι : Type*} [LinearOrder ι] {T : ι → Set ℕ} (hT : IsTower T) :
    #ι ≤ 𝔠 := by
  have := lift_mk_le_lift_mk_of_injective hT.injective
  simpa [mk_set, two_power_aleph0] using this

end LinearOrder

end IsTower

/-! ### Existence of towers -/

/-- Every infinite set `s` has an infinite subset `t` with `s \ t` infinite. -/
theorem exists_infinite_subset_infinite_sdiff {α : Type*} {s : Set α} (hs : s.Infinite) :
    ∃ t ⊆ s, t.Infinite ∧ (s \ t).Infinite := by
  set e := hs.natEmbedding s
  refine ⟨range fun n ↦ (e (2 * n) : α), ?_, infinite_range_of_injective ?_,
    (infinite_range_of_injective (f := fun n ↦ (e (2 * n + 1) : α)) ?_).mono ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (e _).property
  · intro m n h
    have := e.injective (Subtype.ext h)
    omega
  · intro m n h
    have := e.injective (Subtype.ext h)
    omega
  · rintro _ ⟨n, rfl⟩
    refine ⟨(e _).property, ?_⟩
    rintro ⟨m, hm⟩
    have := e.injective (Subtype.ext hm)
    omega

namespace TowerExistence

/-- A family of sets has an infinite pseudo-intersection. -/
def HasPseudoIntersection (F : Set (Set ℕ)) : Prop :=
  ∃ S : Set ℕ, S.Infinite ∧ ∀ A ∈ F, S ⊆* A

open scoped Classical in
/-- An infinite set almost contained in every member of `F`, and missing infinitely many points
of each, if `F` has an infinite pseudo-intersection (and `∅` otherwise). -/
noncomputable def step (F : Set (Set ℕ)) : Set ℕ :=
  if h : HasPseudoIntersection F then
    (exists_infinite_subset_infinite_sdiff h.choose_spec.1).choose
  else ∅

/-- If `F` has an infinite pseudo-intersection, `step F` is infinite, almost contained in each
member of `F`, and misses infinitely many points of each. -/
theorem step_spec {F : Set (Set ℕ)} (h : HasPseudoIntersection F) :
    (step F).Infinite ∧ ∀ A ∈ F, step F ⊆* A ∧ (A \ step F).Infinite := by
  obtain ⟨hsub, hinf, hdiff⟩ := (exists_infinite_subset_infinite_sdiff h.choose_spec.1).choose_spec
  simp only [step, h, ↓reduceDIte]
  exact ⟨hinf, fun A hA ↦ ⟨(almostSubset_of_subset hsub).trans (h.choose_spec.2 A hA),
    (h.choose_spec.2 A hA).infinite_sdiff hdiff⟩⟩

/-- The transfinite sequence `seq o = step {seq p | p < o}`. -/
noncomputable def seq : Ordinal.{0} → Set ℕ :=
  wellFounded_lt.fix fun o IH ↦ step {A | ∃ p, ∃ h : p < o, IH p h = A}

/-- The defining equation of `seq`. -/
theorem seq_eq (o : Ordinal.{0}) : seq o = step (seq '' Iio o) := by
  unfold seq
  rw [WellFounded.fix_eq]
  congr 1
  ext A
  simp only [mem_ofPred_eq, mem_image, mem_Iio]
  constructor <;> rintro ⟨p, hp, rfl⟩ <;> exact ⟨p, hp, rfl⟩

/-- If the sets `seq p` for `p < o` have an infinite pseudo-intersection, then `seq o` is infinite
and strictly almost below each of them. -/
theorem seq_spec {o : Ordinal.{0}} (h : HasPseudoIntersection (seq '' Iio o)) :
    (seq o).Infinite ∧ ∀ p < o, seq o ⊆* seq p ∧ (seq p \ seq o).Infinite := by
  rw [seq_eq o]
  obtain ⟨h1, h2⟩ := step_spec h
  exact ⟨h1, fun p hp ↦ h2 _ (mem_image_of_mem _ hp)⟩

end TowerExistence

open TowerExistence in
/-- **Towers exist**: some ordinal indexes a tower. The tower is built by transfinite recursion,
choosing at each stage an infinite set strictly almost below all earlier ones, as long as they
have an infinite pseudo-intersection; the recursion must stop, since it would otherwise give an
injection of the ordinals into `Set ℕ`. -/
theorem exists_isTower_toType : ∃ o : Ordinal.{0}, ∃ T : o.ToType → Set ℕ, IsTower T := by
  have hex' : ∃ o, ¬HasPseudoIntersection (seq '' Iio o) := by
    by_contra! h
    refine not_injective_of_ordinal seq fun p q hpq ↦ ?_
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact ((seq_spec (h q)).2 p hlt).2 (by simp [hpq])
    · exact ((seq_spec (h p)).2 q hlt).2 (by simp [hpq])
  have hex : {o | ¬HasPseudoIntersection (seq '' Iio o)}.Nonempty :=
    ⟨hex'.choose, by simpa using hex'.choose_spec⟩
  set o := wellFounded_lt.min _ hex
  have ho : ¬HasPseudoIntersection (seq '' Iio o) := by simpa using wellFounded_lt.min_mem _ hex
  have hlt (p) (hp : p < o) : HasPseudoIntersection (seq '' Iio p) := by
    by_contra h
    exact wellFounded_lt.not_lt_min _ (x := p) (by simpa using h) hp
  have key {i j : o.ToType} (hij : i < j) :
      seq (ToType.mk.symm j) ⊆* seq (ToType.mk.symm i) ∧
        (seq (ToType.mk.symm i) \ seq (ToType.mk.symm j)).Infinite :=
    (seq_spec (hlt _ (ToType.mk.symm j).property)).2 _ (ToType.mk.symm.strictMono hij)
  refine ⟨o, fun i ↦ seq (ToType.mk.symm i),
    ⟨fun i ↦ (seq_spec (hlt _ (ToType.mk.symm i).property)).1, fun i j hij ↦ ?_,
      fun i j hij ↦ (key hij).2, fun S hS ↦ ?_⟩⟩
  · rcases hij.eq_or_lt with rfl | hij
    · exact .rfl
    · exact (key hij).1
  · by_contra! H
    refine ho ⟨S, hS, ?_⟩
    rintro _ ⟨p, hp, rfl⟩
    simpa using H (ToType.mk ⟨p, hp⟩)

end TopologyByExample

end

end _Consolidated_032

-- Source: TopologyByExample.Theorems.MADDiagonal
section _Consolidated_033

/-!
# A countable diagonal meeting prescribed sets infinitely

This is the sequential form of the diagonal selection in van Douwen,
*An anti-Hausdorff Fréchet space in which convergent sequences have unique
limits*, Lemma 7.2. Unlike an ordinary pseudointersection, the selected set
must still meet every one of countably many compatible test sets infinitely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- A decreasing sequence admits a pseudointersection meeting every compatible test set. -/
theorem exists_almostSubset_meeting_infinite {Q K : ℕ → Set ℕ}
    (hQ : Antitone Q) (hK : ∀ k n, (K k ∩ Q n).Infinite) :
    ∃ E : Set ℕ, (∀ n, E ⊆* Q n) ∧ ∀ k, (K k ∩ E).Infinite := by
  classical
  choose a ha hlarge using fun (n : ℕ) (k : Fin (n + 1)) ↦ (hK k.val n).exists_gt n
  let E : Set ℕ := ⋃ n, range (a n)
  refine ⟨E, ?_, ?_⟩
  · intro m
    apply ((finite_Iio m).biUnion fun n _ ↦ finite_range (a n)).subset
    rintro x ⟨hx, hnot⟩
    obtain ⟨n, k, rfl⟩ := mem_iUnion.mp hx
    have hnm : n < m := lt_of_not_ge fun hmn ↦ hnot (hQ hmn (ha n k).2)
    exact mem_iUnion₂.mpr ⟨n, hnm, mem_range_self k⟩
  · intro k
    apply infinite_of_forall_exists_gt
    intro b
    let n := max b k
    let i : Fin (n + 1) := ⟨k, Nat.lt_succ_of_le (le_max_right b k)⟩
    exact ⟨a n i, ⟨(ha n i).1, mem_iUnion.mpr ⟨n, mem_range_self i⟩⟩,
      (le_max_left b k).trans_lt (hlarge n i)⟩

end TopologyByExample.MADSlicing

end
end

end _Consolidated_033

-- Source: TopologyByExample.Theorems.WeightCardinality
section _Consolidated_034

/-!
# Weight at most the continuum bounds the cardinality of a `T₀` space

A point of a `T₀` space is determined by the members of a basis that contain it. Hence a `T₀`
space with a basis of cardinality at most `𝔠` has at most `2 ^ 𝔠` points
(`WeightAtMostContinuum.mk_le_two_power`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A `T₀` space of weight at most the continuum has at most `2 ^ 𝔠` points. -/
theorem WeightAtMostContinuum.mk_le_two_power [T0Space X] (hw : WeightAtMostContinuum X) :
    #X ≤ 2 ^ 𝔠 := by
  obtain ⟨B, hB, hBcard⟩ := hw.out
  let φ : X → Set B := fun x => {U : B | x ∈ U.val}
  have hφ : Injective φ := fun x y hxy => by
    have key : ∀ W (hW : W ∈ B), x ∈ W ↔ y ∈ W := fun W hW => by
      have h : (⟨W, hW⟩ : B) ∈ φ x ↔ (⟨W, hW⟩ : B) ∈ φ y := by rw [hxy]
      exact h
    refine (inseparable_iff_forall_isOpen.2 fun s hs => ⟨fun hx => ?_, fun hy => ?_⟩).eq
    · obtain ⟨W, hWB, hxW, hWs⟩ := hB.exists_subset_of_mem_open hx hs
      exact hWs ((key W hWB).1 hxW)
    · obtain ⟨W, hWB, hyW, hWs⟩ := hB.exists_subset_of_mem_open hy hs
      exact hWs ((key W hWB).2 hyW)
  calc #X ≤ #(Set B) := Cardinal.mk_le_of_injective hφ
    _ = 2 ^ #B := Cardinal.mk_set
    _ ≤ 2 ^ 𝔠 := Cardinal.power_le_power_left two_ne_zero hBcard

end TopologyByExample

end

end _Consolidated_034
