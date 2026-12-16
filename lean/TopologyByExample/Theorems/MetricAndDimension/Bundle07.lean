/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Operators.ConsolidatedPart04
public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.General.Bundle17
public import TopologyByExample.Spaces.RealAndMetric.Bundle01
public import TopologyByExample.Spaces.General.Bundle28
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.Polish.Bundle06
public import TopologyByExample.Spaces.Polish.Bundle14
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle06
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle01
public import TopologyByExample.Theorems.CWComplexes.Bundle02
public import TopologyByExample.Theorems.CompactHausdorff.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle03
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle07
public import TopologyByExample.Theorems.Polish.Bundle05
public import TopologyByExample.Theorems.Polish.Bundle06
public import TopologyByExample.Theorems.Polish.Bundle08
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.MetricAndDimension.Bundle07`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CountableDimensionExtensions
section _Consolidated_001

/-!
# Adjoining a discrete subspace and countable dimension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable dimension survives adjoining a discrete subspace. -/
theorem countableDimensional_iff_of_discrete_remainder {f : X → Y} (hf : IsEmbedding f)
    {S : Set Y} (hd : IsDiscrete S) (h : ∀ y, y ∈ S ∨ y ∈ range f) :
    CountableDimensionalSpace Y ↔ CountableDimensionalSpace X := by
  refine ⟨fun _ ↦ PolishSpaces.countableDimensionalSpace_of_isEmbedding hf, fun hc ↦ ?_⟩
  obtain ⟨Z, hz, ho⟩ := hc.out
  let A : ℕ → Set Y
    | 0 => S
    | i + 1 => f '' Z i
  refine ⟨A, eq_univ_of_forall fun y ↦ mem_iUnion.mpr ?_, fun i ↦ ?_⟩
  · rcases h y with hy | ⟨x, rfl⟩
    · exact ⟨0, hy⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hz.symm ▸ mem_univ x : x ∈ ⋃ i, Z i)
    exact ⟨i + 1, x, hi, rfl⟩
  · cases i with
    | zero =>
      have : DiscreteTopology S := isDiscrete_iff_discreteTopology.mp hd
      exact inferInstanceAs (ZeroDimensionalSpace S)
    | succ i => exact (Homeomorph.zeroDimensionalSpace_iff (hf.homeomorphImage (Z i))).mp (ho i)

/-- Countable dimension survives adjoining any one point. -/
theorem countableDimensional_iff_of_extra_point {f : X → Y} (hf : IsEmbedding f)
    (p : Y) (h : ∀ y, y = p ∨ y ∈ range f) :
    CountableDimensionalSpace Y ↔ CountableDimensionalSpace X :=
  countableDimensional_iff_of_discrete_remainder hf (S := {p})
    (isDiscrete_iff_discreteTopology.mpr inferInstance) h

/-- Countable dimension passes both ways for the open extension. -/
theorem OpenExtension.countableDimensional_iff :
    CountableDimensionalSpace (OpenExtension X) ↔ CountableDimensionalSpace X := by
  apply countableDimensional_iff_of_extra_point isEmbedding_some point
  intro y
  rw [range_some]
  exact em _

/-- Countable dimension passes both ways for the closed extension. -/
theorem ClosedExtension.countableDimensional_iff :
    CountableDimensionalSpace (ClosedExtension X) ↔ CountableDimensionalSpace X := by
  apply countableDimensional_iff_of_extra_point isEmbedding_some point
  intro y
  rw [range_some]
  exact em _

namespace AlexandroffDuplicate

/-- The discrete outer layer does not affect countable dimension. -/
theorem countableDimensional_iff :
    CountableDimensionalSpace (AlexandroffDuplicate X) ↔ CountableDimensionalSpace X := by
  refine countableDimensional_iff_of_discrete_remainder innerEmbedding
    (S := range outer) (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_) ?_
  · rintro _ ⟨x, rfl⟩
    exact ⟨_, isOpen_singleton_outer x,
      inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self x))⟩
  · exact induction (fun _ ↦ Or.inr (mem_range_self _)) (fun _ ↦ Or.inl (mem_range_self _))

end AlexandroffDuplicate

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DimensionOrigins
section _Consolidated_002

/-!
# Dimension of spaces with multiple origins

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample

variable {X Y I : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Adding a finite set to an open subspace raises covering dimension by at most
the size of that set. -/
theorem CoveringDimLe.of_openEmbedding_finite_remainder {f : X → Y} (hf : IsOpenEmbedding f)
    {S : Set Y} (hs : S.Finite) (h : ∀ y, y ∈ S ∨ y ∈ range f) {n : ℕ}
    (hd : CoveringDimLe X n) : CoveringDimLe Y (n + S.ncard) := by
  classical
  intro m U hu hc
  have hu' (y : Y) : ∃ i, y ∈ U i := mem_iUnion.mp (hc.symm ▸ mem_univ y : y ∈ ⋃ i, U i)
  choose j hj using hu'
  obtain ⟨V, ho, hv, he, hn⟩ := hd m (fun i ↦ f ⁻¹' U i)
    (fun i ↦ (hu i).preimage hf.continuous)
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, hj (f x)⟩)
  let W i := if i ∈ j '' S then U i else f '' V i
  refine ⟨W, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun y ↦ ?_, fun y ↦ ?_⟩
  · unfold W
    split
    · exact hu i
    · exact hf.isOpenMap _ (ho i)
  · unfold W
    split
    · exact Subset.rfl
    · exact image_subset_iff.mpr (hv i)
  · rcases h y with hy | ⟨x, rfl⟩
    · refine mem_iUnion.mpr ⟨j y, ?_⟩
      rw [show W (j y) = U (j y) from ite_eq_left ⟨y, hy, rfl⟩]
      exact hj y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ i, V i)
    refine mem_iUnion.mpr ⟨i, ?_⟩
    unfold W
    split
    · exact hv i hi
    · exact ⟨x, hi, rfl⟩
  · have ha : {i | y ∈ W i} ⊆ j '' S ∪ {i | y ∈ f '' V i} := by
      intro i hi
      by_cases hi' : i ∈ j '' S
      · exact Or.inl hi'
      · change y ∈ W i at hi
        unfold W at hi
        rw [ite_eq_right hi'] at hi
        exact Or.inr hi
    have hb : {i | y ∈ f '' V i}.ncard ≤ n + 1 := by
      by_cases hy : y ∈ range f
      · obtain ⟨x, rfl⟩ := hy
        simpa only [hf.injective.mem_set_image] using hn x
      · have : {i | y ∈ f '' V i} = ∅ :=
          eq_empty_of_forall_notMem fun _ ⟨x, _, hx⟩ ↦ hy ⟨x, hx⟩
        rw [this, ncard_empty]
        exact Nat.zero_le _
    have ha' := (ncard_le_ncard ha).trans (ncard_union_le _ _)
    have hc' : (j '' S).ncard ≤ S.ncard := ncard_image_le hs
    omega

/-- A one-point compactification preserves finite dimensionality. -/
theorem onePoint_finiteDimensional_of_finiteDimensional [FiniteDimensionalSpace X] :
    FiniteDimensionalSpace (OnePoint X) := by
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  refine ⟨_, hn.of_openEmbedding_finite_remainder OnePoint.isOpenEmbedding_coe
    (finite_singleton OnePoint.infty) ?_⟩
  intro y
  induction y using OnePoint.rec with
  | infty => exact Or.inl rfl
  | coe x => exact Or.inr ⟨x, rfl⟩

namespace CofinitePoint

omit [TopologicalSpace X] in
private theorem cover (y : CofinitePoint X) : y = point ∨ y ∈ range base := by
  cases y with
  | point => exact Or.inl rfl
  | base x => exact Or.inr ⟨x, rfl⟩

/-- Countable dimension passes both ways for cofinite-point extensions. -/
theorem countableDimensional_iff :
    CountableDimensionalSpace (CofinitePoint X) ↔ CountableDimensionalSpace X :=
  countableDimensional_iff_of_extra_point openEmbedding.isEmbedding point cover

/-- A cofinite-point extension preserves finite dimensionality. -/
theorem finiteDimensional [FiniteDimensionalSpace X] :
    FiniteDimensionalSpace (CofinitePoint X) := by
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  exact ⟨_, hn.of_openEmbedding_finite_remainder openEmbedding (finite_singleton point) cover⟩

end CofinitePoint

namespace WithOrigins

variable [T1Space X] {p : X}

omit [TopologicalSpace X] [T1Space X] in
private theorem cover (i : I) (y : WithOrigins X p I) :
    y ∈ range origin ∨ y ∈ range (chart i) := by
  obtain ⟨x, j, rfl⟩ := exists_mk y
  by_cases hx : x = p
  · subst x
    exact Or.inl ⟨j, rfl⟩
  · exact Or.inr ⟨x, mk_eq_mk_of_ne hx i j⟩

/-- Arbitrarily many origins preserve countable dimension. -/
theorem countableDimensional [CountableDimensionalSpace X] :
    CountableDimensionalSpace (WithOrigins X p I) := by
  rcases isEmpty_or_nonempty I with h | hi
  · exact PolishSpaces.countableDimensional_of_isEmpty
  obtain ⟨i⟩ := hi
  have hd : IsDiscrete (range (origin : I → WithOrigins X p I)) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨j, rfl⟩
    refine ⟨_, isOpen_range_chart j, Subset.antisymm ?_ (singleton_subset_iff.mpr
      ⟨origin_mem_range_chart_iff.mpr rfl, mem_range_self _⟩)⟩
    rintro _ ⟨hk, k, rfl⟩
    exact congrArg origin (origin_mem_range_chart_iff.mp hk)
  exact (countableDimensional_iff_of_discrete_remainder (isOpenEmbedding_chart i).isEmbedding
    hd (cover i)).mpr inferInstance

/-- Finitely many origins preserve finite covering dimension. -/
theorem finiteDimensional [Finite I] [Nonempty I] [FiniteDimensionalSpace X] :
    FiniteDimensionalSpace (WithOrigins X p I) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  exact ⟨_, hn.of_openEmbedding_finite_remainder (isOpenEmbedding_chart i)
    (finite_range _) (cover i)⟩

/-- Infinitely many copies of a nonisolated point force unbounded covering dimension. -/
theorem not_finiteDimensional [Infinite I] [(𝓝[≠] p).NeBot] :
    ¬FiniteDimensionalSpace (WithOrigins X p I) := by
  classical
  intro h
  obtain ⟨n, hd⟩ := h.out
  let a : Fin (n + 2) ↪ I := Fin.valEmbedding.trans (Infinite.natEmbedding I)
  let e : Fin (n + 2) ↪ WithOrigins X p I := a.trans ⟨origin, origin_injective⟩
  let U := fun i ↦ (e '' ({i}ᶜ : Set (Fin (n + 2))))ᶜ
  have hU (i) : IsOpen (U i) := ((toFinite _).image e).isClosed.isOpen_compl
  have hm (i) : e i ∈ U i := by simp [U]
  have hc : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range e
    · obtain ⟨i, rfl⟩ := hx
      exact mem_iUnion.mpr ⟨i, hm i⟩
    · exact mem_iUnion.mpr ⟨0, fun ⟨i, _, hi⟩ ↦ hx ⟨i, hi⟩⟩
  obtain ⟨V, ho, hs, hv, hord⟩ := hd _ U hU hc
  have hn (i) : e i ∈ V i := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ (e i) : e i ∈ ⋃ j, V j)
    have : i = j := by
      by_contra hne
      exact hs j hj ⟨i, hne, rfl⟩
    exact this.symm ▸ hj
  have hi : ∀ᶠ x in 𝓝[≠] p, ∀ j, chart (a j) x ∈ V j :=
    eventually_all.mpr fun j ↦ nhdsWithin_le_nhds ((isOpen_iff.mp (ho j) (a j)).mem_nhds (hn j))
  obtain ⟨x, hx, hne⟩ := (hi.and (show ∀ᶠ x in 𝓝[≠] p, x ≠ p from self_mem_nhdsWithin)).exists
  have hall : {i | mk x (a 0) ∈ V i} = univ := by
    refine eq_univ_of_forall fun i ↦ ?_
    change mk x (a 0) ∈ V i
    rw [mk_eq_mk_of_ne hne (a 0) (a i)]
    exact hx i
  have hbound := hord (mk x (a 0))
  rw [hall, ncard_univ, Nat.card_fin] at hbound
  omega

end WithOrigins

open PolishSpaces

private theorem real_embeds : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩

/-- Lines with any number of origins are countable-dimensional. -/
theorem LineWithOrigins.countableDimensional : CountableDimensionalSpace (LineWithOrigins I) := by
  have := real_embeds
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  exact WithOrigins.countableDimensional

/-- A line with a positive finite number of origins has finite covering dimension. -/
theorem LineWithOrigins.finiteDimensional [Finite I] [Nonempty I] :
    FiniteDimensionalSpace (LineWithOrigins I) := by
  have := real_embeds
  have : DimAtMostOneSpace ℝ := embeddableInRealLine_dimAtMostOne
  have : FiniteDimensionalSpace ℝ := dimAtMostOne_finiteDimensional
  exact WithOrigins.finiteDimensional

/-- A line with infinitely many origins has infinite covering dimension. -/
theorem LineWithOrigins.not_finiteDimensional [Infinite I] :
    ¬FiniteDimensionalSpace (LineWithOrigins I) :=
  WithOrigins.not_finiteDimensional

/-- The circle with two origins is countable-dimensional. -/
theorem CircleTwoOrigins.countableDimensional : CountableDimensionalSpace CircleTwoOrigins := by
  have := circle_dimAtMostOne
  have : CountableDimensionalSpace Circle :=
    dimAtMostOne_secondCountable_regular_countableDimensional
  exact WithOrigins.countableDimensional

/-- The circle with two origins has finite covering dimension. -/
theorem CircleTwoOrigins.finiteDimensional : FiniteDimensionalSpace CircleTwoOrigins := by
  have := circle_dimAtMostOne
  have : FiniteDimensionalSpace Circle := dimAtMostOne_finiteDimensional
  exact WithOrigins.finiteDimensional

namespace CantorTwoOriginsSpace

private theorem cover (y : CantorTwoOriginsSpace) : y = ⟨none⟩ ∨ y ∈ range ι₁ := by
  rcases y with ⟨_|x⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨x, rfl⟩

/-- Cantor space with two origins is countable-dimensional. -/
theorem countableDimensional : CountableDimensionalSpace CantorTwoOriginsSpace :=
  (countableDimensional_iff_of_extra_point isOpenEmbedding_ι₁.isEmbedding _ cover).mpr
    zeroDimensional_countableDimensional

/-- Cantor space with two origins has covering dimension at most one. -/
theorem dimAtMostOne : DimAtMostOneSpace CantorTwoOriginsSpace := by
  have h := CoveringDimLe.of_openEmbedding_finite_remainder isOpenEmbedding_ι₁
    (finite_singleton ⟨none⟩) cover zeroDimensional_lindelof_coveringDimLe_zero
  exact ⟨by simpa using h⟩

end CantorTwoOriginsSpace

/-- The double origin plane is countable-dimensional. -/
theorem DoubleOriginPlane.countableDimensional : CountableDimensionalSpace DoubleOriginPlane := by
  have := real_embeds
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
  have : CountableDimensionalSpace punctured :=
    countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal
  have := t2Space
  refine (countableDimensional_iff_of_discrete_remainder isOpenEmbedding_away.isEmbedding
    (S := {origin', pt 0}) (toFinite _).isDiscrete ?_).mpr inferInstance
  intro y
  rcases eq_origin'_or_eq_pt y with rfl | ⟨z, rfl⟩
  · exact Or.inl (mem_insert _ _)
  by_cases hz : z = 0
  · subst z
    exact Or.inl (mem_insert_of_mem _ rfl)
  · exact Or.inr ⟨⟨z, hz⟩, rfl⟩

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.DimensionPairs
section _Consolidated_003

/-!
# Dimension, selection and local coordinates

Small real images permit separation of zero sets by clopen cuts.
Half-space charts give local compactness, and where countably many
suffice they also give countable dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CoverGames

private theorem choose_blocks (h : Wins .omega .one .sequence X) [Nonempty X]
    (V : ℕ → X → Set X) (ho : ∀ n x, IsOpen (V n x)) (hv : ∀ n x, x ∈ V n x) :
    ∃ f : ℕ → X, ∀ x, ∃ n, x ∈ V n (f n) := by
  let W (i : ℕ) (u : ℕ → X) := ⋃ j, V (Nat.pair i j) (u j)
  suffices ∃ p : ℕ → ℕ → X, ∀ x, ∃ i, x ∈ W i (p i) by
    obtain ⟨p, hp⟩ := this
    refine ⟨fun n ↦ p (Nat.unpair n).1 (Nat.unpair n).2, fun x ↦ ?_⟩
    obtain ⟨i, hi⟩ := hp x
    obtain ⟨j, hj⟩ := mem_iUnion.mp hi
    exact ⟨Nat.pair i j, by simpa using hj⟩
  by_cases hm : ∃ i u, W i u = univ
  · obtain ⟨i, u, hu⟩ := hm
    exact ⟨fun _ ↦ u, fun x ↦ ⟨i, hu.symm ▸ mem_univ _⟩⟩
  have hl (i : ℕ) : Legal .omega (range (W i)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr (fun u ↦ isOpen_iUnion fun j ↦ ho _ _),
      fun _ ⟨u, hu⟩ ↦ hm ⟨i, u, hu⟩, ?_⟩
    intro s hs
    rcases s.eq_empty_or_nonempty with rfl | hne
    · exact ⟨_, mem_range_self (fun _ ↦ Classical.arbitrary X), empty_subset _⟩
    obtain ⟨u, rfl⟩ := (show s.Finite from hs).countable.exists_eq_range hne
    refine ⟨W i u, mem_range_self u, range_subset_iff.mpr fun j ↦ ?_⟩
    exact mem_iUnion.mpr ⟨j, hv _ _⟩
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hr, hc⟩ := hw _ hl
  have he (i) : ∃ u, F (fun j ↦ range (W j)) i = {W i u} := by
    obtain ⟨s, hs⟩ := (hr i).2
    obtain ⟨u, rfl⟩ := (hr i).1 (hs.symm ▸ mem_singleton s)
    exact ⟨u, hs⟩
  choose p hp using he
  refine ⟨p, fun x ↦ ?_⟩
  obtain ⟨s, hs, hx⟩ := hc {x} (finite_singleton _)
  obtain ⟨i, hi⟩ := mem_iUnion.mp hs
  rw [hp, mem_singleton_iff] at hi
  exact ⟨i, hi ▸ hx rfl⟩

/-- Grouping the covers into infinite blocks reduces ordinary one-point selection
to one-point selection from omega-covers. -/
theorem rothberger_of_omega (h : Wins .omega .one .sequence X) : Wins .point .one .sequence X := by
  classical
  have aux (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .point (U n)) :
      ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ ∀ x, ∃ n, x ∈ f n := by
    cases isEmpty_or_nonempty X with
    | inl he =>
      choose f hf using fun n ↦ (hu n).1
      exact ⟨f, hf, isEmptyElim⟩
    | inr he =>
      choose V hm hv using fun n x ↦ (hu n).2.2.2 {x} ⟨x, rfl⟩
      obtain ⟨p, hp⟩ := choose_blocks h V (fun n x ↦ (hu n).2.1 _ (hm n x))
        (fun n x ↦ hv n x rfl)
      exact ⟨fun n ↦ V n (p n), fun n ↦ hm n _, hp⟩
  let G (U : ℕ → Set (Set X)) := if hu : ∀ n, Legal .point (U n) then
    (aux U hu).choose else fun _ ↦ ∅
  refine ⟨fun U n ↦ {G U n}, fun U V n he ↦ ?_, fun U hu ↦ ?_⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  have hg : (∀ n, G U n ∈ U n) ∧ ∀ x, ∃ n, x ∈ G U n := by
    simpa [G, hu] using (aux U hu).choose_spec
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hg.1 n), _, rfl⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := hg.2 x
  exact ⟨G U n, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩

end CoverGames

/-- An omitted intermediate value of a quotient of absolute values gives
a clopen separator. -/
theorem StronglyZeroDimensionalSpace.of_interval_omission
    (h : ∀ f : X → ℝ, Continuous f → ¬Icc 0 5 ⊆ range f) : StronglyZeroDimensionalSpace X := by
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  obtain ⟨f, hf, rfl⟩ := ha
  obtain ⟨g, hg, rfl⟩ := hb
  have hpos (x : X) : 0 < |f x| + |g x| := by
    by_cases he : f x = 0
    · exact add_pos_of_nonneg_of_pos (abs_nonneg _) (abs_pos.mpr (disjoint_left.mp hd he))
    exact add_pos_of_pos_of_nonneg (abs_pos.mpr he) (abs_nonneg _)
  let k := fun x ↦ |f x| / (|f x| + |g x|) * 7 - 1
  have hk : Continuous k :=
    ((hf.abs.div (hf.abs.add hg.abs) fun x ↦ (hpos x).ne').mul continuous_const).sub
      continuous_const
  obtain ⟨r, ⟨hr, hr'⟩, hn⟩ := not_subset.mp (h k hk)
  refine ⟨{x | k x < r}, ⟨isOpen_compl_iff.mp ?_, isOpen_lt hk continuous_const⟩, ?_, ?_⟩
  · have he : {x | k x < r}ᶜ = {x | r < k x} := by
      ext x
      exact ⟨fun hx ↦ (le_of_not_gt hx).lt_of_ne (fun he ↦ hn ⟨x, he.symm⟩),
        fun hx ↦ not_lt_of_ge (le_of_lt (show r < k x from hx))⟩
    rw [he]
    exact isOpen_lt continuous_const hk
  · intro x hx
    change f x = 0 at hx
    change k x < r
    simp only [k, hx, abs_zero, zero_div, zero_mul]
    linarith
  intro x hx
  change g x = 0 at hx
  have he : f x ≠ 0 := disjoint_left.mp hd.symm hx
  change ¬k x < r
  simp only [k, hx, abs_zero, add_zero, div_self (abs_ne_zero.mpr he)]
  linarith

/-- Continuous images of smaller spaces cannot fill an interval. -/
theorem StronglyZeroDimensionalSpace.of_small (h : #X < 𝔠) :
    StronglyZeroDimensionalSpace X := by
  apply of_interval_omission
  intro f _ hs
  have hl := Cardinal.mk_le_mk_of_subset hs
  rw [Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 5)] at hl
  have hk := (Cardinal.lift_le.mpr hl).trans (Cardinal.mk_range_le_lift (f := f))
  exact h.not_ge (by simpa using hk)

/-- The real interval obstruction for Rothberger spaces gives clopen cuts. -/
theorem StronglyZeroDimensionalSpace.of_rothberger (h : CoverGames.Wins .point .one .sequence X) :
    StronglyZeroDimensionalSpace X :=
  of_interval_omission fun _ hf hr ↦ CoverGames.not_rothberger_of_interval hf hr h

/-- Choose compact replies, all nested in a common Hausdorff subspace. -/
theorem StronglyChoquetSpace.of_locallyHausdorff [LocallyCompactSpace X]
    [h : LocallyHausdorffSpace X] : StronglyChoquetSpace X := by
  refine tactic (fun _ _ _ V ↦ IsCompact V ∧ ∃ H : Set X, V ⊆ H ∧ T2Space H)
    (fun _ x U hu ↦ ?_) fun x U hu _ hr ↦ ?_
  · obtain ⟨H, hh, ht⟩ := h.out x
    obtain ⟨K, hk, hs, hc⟩ := LocallyCompactSpace.local_compact_nhds x _ (inter_mem hu hh)
    exact ⟨K, hk, hs.trans inter_subset_left, hc, H, hs.trans inter_subset_right, ht⟩
  choose V hv hs hc hr using hr
  obtain ⟨H, hh, ht⟩ := (hc 0).2
  have hm : Antitone V := antitone_nat_of_succ_le fun n ↦ (hs _).trans (hr n)
  have hk (n) : IsCompact ((Subtype.val : H → X) ⁻¹' V n) := by
    apply IsInducing.subtypeVal.isCompact_preimage' (hc n).1
    rw [Subtype.range_coe]
    exact (hm (Nat.zero_le n)).trans hh
  have hn (n) : ((Subtype.val : H → X) ⁻¹' V n).Nonempty := by
    have hx := mem_of_mem_nhds (hv n)
    exact ⟨⟨_, hh (hm (Nat.zero_le n) hx)⟩, hx⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (Subtype.val : H → X) ⁻¹' V n) (fun n ↦ preimage_mono ((hs _).trans (hr n)))
    hn (hk 0) (fun n ↦ (hk n).isClosed)
  exact ⟨y.val, fun n ↦ hs n (mem_iInter.mp hy n)⟩

/-- Countably many countable decompositions form one countable decomposition. -/
theorem CountableDimensionalSpace.of_cover (U : ℕ → Set X) (hu : univ ⊆ ⋃ n, U n)
    (hd : ∀ n, CountableDimensionalSpace (U n)) : CountableDimensionalSpace X := by
  choose Z hz hc using fun n ↦ (hd n).out
  let A (p : ℕ × ℕ) := Subtype.val '' Z p.1 p.2
  refine ⟨fun k ↦ A (Nat.unpair k), eq_univ_of_forall fun x ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (hu (mem_univ x))
    have hm : (⟨x, hn⟩ : U n) ∈ ⋃ m, Z n m := by rw [hz]; trivial
    obtain ⟨m, hm⟩ := mem_iUnion.mp hm
    refine mem_iUnion.mpr ⟨Nat.pair n m, ?_⟩
    rw [Nat.unpair_pair]
    exact mem_image_of_mem Subtype.val hm
  exact (Homeomorph.zeroDimensionalSpace_iff
    (IsEmbedding.subtypeVal.homeomorphImage (Z _ _))).mp (hc _ _)

namespace EuclideanEmbeddable

open PolishSpaces

private theorem fin_dim (n : ℕ) : CountableDimensionalSpace (Fin n → ℝ) := by
  induction n with
  | zero => exact countableDimensional_of_subsingleton
  | succ n ih =>
    let e : (Fin (n + 1) → ℝ) ≃L[ℝ] ((Fin n → ℝ) × ℝ) :=
      ContinuousLinearEquiv.ofFinrankEq (by simp [Module.finrank_prod])
    have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
    have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
    exact (Homeomorph.countableDimensionalSpace_iff e.toHomeomorph).mpr prod_countableDimensional

/-- Subspaces of finite powers of the line are countable-dimensional. -/
theorem countableDimensional [h : EuclideanEmbeddable X] : CountableDimensionalSpace X := by
  obtain ⟨ι, hi, f, hf⟩ := h.out
  let := Fintype.ofFinite ι
  let e : (ι → ℝ) ≃L[ℝ] (Fin (Fintype.card ι) → ℝ) :=
    ContinuousLinearEquiv.ofFinrankEq (by simp)
  have := fin_dim (Fintype.card ι)
  exact countableDimensionalSpace_of_isEmbedding (e.toHomeomorph.isEmbedding.comp hf)

end EuclideanEmbeddable

namespace LocalModels

private theorem neighbourhood {x : X} {M : Type*} [TopologicalSpace M]
    [LocallyCompactSpace M] (h : At x M) (he : EuclideanEmbeddable M) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ LocallyCompactSpace U ∧ EuclideanEmbeddable U := by
  obtain ⟨e, hx⟩ := h
  have ho := e.open_target.isOpenEmbedding_subtypeVal.comp
    e.toHomeomorphSourceTarget.isOpenEmbedding
  exact ⟨_, e.open_source, hx, ho.locallyCompactSpace, .of_embedding ho.isEmbedding he⟩

private theorem model_cover (h : Variable true X) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ LocallyCompactSpace U ∧ EuclideanEmbeddable U := by
  obtain ⟨n, hn⟩ := h.out x
  have hp (k) : EuclideanEmbeddable (Fin k → ℝ) := ⟨Fin k, inferInstance, id, IsEmbedding.id⟩
  cases n with
  | zero => exact neighbourhood hn (hp 0)
  | succ n =>
    have : LocallyCompactSpace (Ici (0 : ℝ)) := isClosed_Ici.locallyCompactSpace
    exact neighbourhood (show At x ((Fin n → ℝ) × Ici (0 : ℝ)) from hn)
      (.prod (hp n) (.of_embedding IsEmbedding.subtypeVal .real))

/-- Local compactness follows from the open half-space charts. -/
theorem compact_of_half (h : Variable true X) : LocallyCompactSpace X := by
  constructor
  intro x U hu
  obtain ⟨V, ho, hx, hc, -⟩ := model_cover h x
  let y : V := ⟨x, hx⟩
  obtain ⟨K, hk, hs, hkc⟩ := LocallyCompactSpace.local_compact_nhds y _
    (continuous_subtypeVal.continuousAt.preimage_mem_nhds hu)
  exact ⟨_, ho.isOpenEmbedding_subtypeVal.isOpenMap.image_mem_nhds hk,
    image_subset_iff.mpr hs, hkc.image continuous_subtypeVal⟩

/-- Countably many charts suffice in a Lindelöf space. -/
theorem countableDimensional_of_half (h : Variable true X) [LindelofSpace X] :
    CountableDimensionalSpace X := by
  cases isEmpty_or_nonempty X with
  | inl _ => exact PolishSpaces.countableDimensional_of_isEmpty
  | inr _ =>
    choose U ho hx hc he using model_cover h
    obtain ⟨f, hf⟩ := isLindelof_univ.indexed_countable_subcover U ho
      (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
    exact CountableDimensionalSpace.of_cover _ hf (fun i ↦ by
      have := he (f i)
      exact EuclideanEmbeddable.countableDimensional)

end LocalModels

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.LiphamZfcHarvest
section _Consolidated_004

/-!
# Lipham-space profile harvest: four additional ZFC families

Completes the remaining 19-property Lipham coordinates in ZFC for four distinct ZFC families:

1. `DoubledBridgePoint` (`paracompact ∧ ¬t2 ∧ ¬lindelof ∧ ¬separable`):
   not first-countable, not separable, not Lindelöf, not Baire, has a countable dispersion set,
   and not homogeneous.
2. `UltrafilterCantorChain` (`paracompact ∧ ¬t2 ∧ ¬compact ∧ sigma-compact ∧ separable`):
   σ-compact (hence Lindelöf), separable, not first-countable, not Baire, has a countable
   dispersion set, not homogeneous, and not countable dense homogeneous.
3. `UltrafilterRudinDowker` (`locally-connected ∧ ¬t2 ∧ separable ∧ ¬lindelof ∧ ¬homogeneous`):
   separable, not first-countable, not Lindelöf, not Baire, has a countable dispersion set,
   not homogeneous, and not countable dense homogeneous.
4. `UltrafilterDoubledRudinRationals` (`¬t2 ∧ ¬paracompact ∧ ¬locally-connected ∧ ¬separable`):
   not first-countable, not separable, not Lindelöf, not Baire, has a countable dispersion set,
   and not homogeneous.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ### Helper: `hyperfilter ℕ` is not countably generated -/

private theorem exists_hyperfilter_avoiding_seq {α : Type*} (U : ℕ → Set α) (hUanti : Antitone U)
    (nat : ℕ → α)
    (hmem : ∀ k, {n : ℕ | nat n ∈ U k} ∈ (hyperfilter ℕ : Filter ℕ)) :
    ∃ T : Set ℕ, T ∈ (hyperfilter ℕ : Filter ℕ) ∧
      ∀ k, ∃ n, n ≠ 0 ∧ n ∉ T ∧ nat n ∈ U k := by
  have hinf (k : ℕ) : {n : ℕ | nat n ∈ U k}.Infinite := by
    intro hfin
    have hcompl : ({n : ℕ | nat n ∈ U k}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
      hyperfilter_le_cofinite (mem_cofinite.mpr (by simpa using hfin))
    obtain ⟨n, hn1, hn2⟩ := Filter.nonempty_of_mem (Filter.inter_mem (hmem k) hcompl)
    exact hn2 hn1
  have h0 : ({n : ℕ | nat n ∈ U 0} \ {0}).Nonempty :=
    ((hinf 0).sdiff (finite_singleton 0)).nonempty
  let seq : (k : ℕ) → {n : ℕ // nat n ∈ U k ∧ n ≠ 0} := fun k ↦
    Nat.recOn (motive := fun m ↦ {n : ℕ // nat n ∈ U m ∧ n ≠ 0}) k
      ⟨h0.choose, h0.choose_spec.1, h0.choose_spec.2⟩
      (fun m prev ↦
        let h := ((hinf (m + 1)).sdiff (finite_Iic prev.val)).nonempty
        ⟨h.choose, h.choose_spec.1, by
          have : ¬ h.choose ≤ prev.val := h.choose_spec.2
          omega⟩)
  have hgt : ∀ k, (seq k).val < (seq (k + 1)).val := fun k ↦ by
    have hnot := (((hinf (k + 1)).sdiff (finite_Iic (seq k).val)).nonempty).choose_spec.2
    simp only [mem_Iic, not_le] at hnot
    exact hnot
  let a : ℕ → ℕ := fun k ↦ (seq k).val
  have haMono : StrictMono a := strictMono_nat_of_lt_succ hgt
  let A₀ : Set ℕ := range (fun k ↦ a (2 * k))
  let A₁ : Set ℕ := range (fun k ↦ a (2 * k + 1))
  have hdisj : Disjoint A₀ A₁ := by
    rw [disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    have := haMono.injective hj
    omega
  rcases Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) A₀ with hA₀ | hA₀c
  · refine ⟨A₁ᶜ, Filter.mem_of_superset hA₀ (disjoint_left.mp hdisj), fun k ↦
      ⟨a (2 * k + 1), (seq (2 * k + 1)).property.2, fun h ↦ h ⟨k, rfl⟩,
        hUanti (by omega : k ≤ 2 * k + 1) (seq (2 * k + 1)).property.1⟩⟩
  · refine ⟨A₀ᶜ, hA₀c, fun k ↦
      ⟨a (2 * k), (seq (2 * k)).property.2, fun h ↦ h ⟨k, rfl⟩,
        hUanti (by omega : k ≤ 2 * k) (seq (2 * k)).property.1⟩⟩

/-! ### Part 1: `DoubledBridgePoint` -/

namespace DoubledBridgePoint

private theorem isOpen_range_original : IsOpen (range original) := by
  have h1 : original ⁻¹' range original = univ := by ext x; simp
  have h2 : other ⁻¹' range original = ({.base ()}ᶜ : Set BridgeProfiles.Point) := by
    ext x
    by_cases hx : x = .base ()
    · subst hx
      simp only [mem_preimage, other, ↓reduceIte, mem_range, mem_compl_iff, mem_singleton_iff,
        not_true_eq_false, iff_false]
      rintro ⟨_, h⟩; cases h
    · simp [other, hx]
  let : T1Space BridgeProfiles.Point := BridgeProfiles.Point.t2Space.t1Space
  exact ⟨h1 ▸ isOpen_univ, h2 ▸ isClosed_singleton.isOpen_compl⟩

private theorem isOpenEmbedding_original : IsOpenEmbedding original := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ⟨fun _ h ↦ h.1⟩
    (fun _ _ h ↦ original.inj h) ?_
  intro U hUo
  have h1 : original ⁻¹' (original '' U) = U := preimage_image_eq U (fun _ _ h ↦ original.inj h)
  have h2 : other ⁻¹' (original '' U) = U \ {.base ()} := by
    ext x
    by_cases hx : x = .base ()
    · subst hx
      simp only [mem_preimage, other, ↓reduceIte, mem_image, Set.mem_sdiff, mem_singleton_iff,
        not_true_eq_false, and_false, iff_false]
      rintro ⟨_, _, h⟩; cases h
    · simp only [mem_preimage, other, hx, ↓reduceIte, mem_image, original.injEq, exists_eq_right,
        Set.mem_sdiff, mem_singleton_iff, not_false_eq_true, and_true]
  let : T1Space BridgeProfiles.Point := BridgeProfiles.Point.t2Space.t1Space
  exact ⟨by rwa [h1], by rw [h2]; exact hUo.sdiff isClosed_singleton⟩

/-- `DoubledBridgePoint` is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology DoubledBridgePoint := fun _ ↦
  BridgeProfiles.Point.not_firstCountableTopology
    (isOpenEmbedding_original.isEmbedding.firstCountableTopology)

/-- `DoubledBridgePoint` is not separable. -/
theorem not_separableSpace : ¬SeparableSpace DoubledBridgePoint := by
  rintro ⟨⟨D, hDcnt, hDdense⟩⟩
  apply BridgeProfiles.Point.not_separableSpace
  refine ⟨⟨fold '' D, hDcnt.image fold, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨y, hyD, hyU⟩ := hDdense.exists_mem_open (hUo.preimage continuous_fold) ⟨original x, hxU⟩
  exact ⟨fold y, hyU, y, hyD, rfl⟩

/-- `DoubledBridgePoint` is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace DoubledBridgePoint := fun _ ↦ by
  have hsurj : Function.Surjective fold := fun x ↦ ⟨original x, rfl⟩
  have h : IsLindelof (univ : Set BridgeProfiles.Point) := by
    rw [← hsurj.range_eq, ← image_univ]
    exact isLindelof_univ.image continuous_fold
  exact BridgeProfiles.Point.not_lindelofSpace ⟨h⟩

/-- `DoubledBridgePoint` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace DoubledBridgePoint := fun _ ↦
  BridgeProfiles.Point.not_baireSpace isOpenEmbedding_original.baireSpace

/-- `DoubledBridgePoint` has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet DoubledBridgePoint := by
  obtain ⟨D, hDcnt, hDtd⟩ := BridgeProfiles.Point.hasCountableDispersionSet
  let D' : Set DoubledBridgePoint := insert extra (original '' D)
  refine ⟨D', (hDcnt.image original).insert extra, ?_⟩
  intro S hSD hSconn
  have hfold_sub : fold '' S ⊆ Dᶜ := by
    rintro _ ⟨x, hxS, rfl⟩ hxD
    cases x with
    | extra => exact hSD hxS (Or.inl rfl)
    | original y => exact hSD hxS (Or.inr ⟨y, hxD, rfl⟩)
  have hss : (fold '' S).Subsingleton :=
    hDtd _ hfold_sub (hSconn.image fold continuous_fold.continuousOn)
  intro x hx y hy
  have hfeq : fold x = fold y := hss ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
  cases x with
  | extra => exact (hSD hx (Or.inl rfl)).elim
  | original a =>
    cases y with
    | extra => exact (hSD hy (Or.inl rfl)).elim
    | original b => exact congrArg original hfeq

/-- `DoubledBridgePoint` is not homogeneous (the two base points cannot be separated by disjoint
open sets, whereas `original (.apex 0)` is separated from every other point). -/
theorem not_homogeneousSpace : ¬HomogeneousSpace DoubledBridgePoint := by
  intro hhom
  let : T2Space BridgeProfiles.Point := BridgeProfiles.Point.t2Space
  obtain ⟨e, he⟩ := hhom.out extra (original (.apex 0))
  have hne : e (original (.base ())) ≠ original (.apex 0) := by
    rw [← he]; exact e.injective.ne (by intro h; cases h)
  have hfold_ne : fold (e (original (.base ()))) ≠ .apex 0 := by
    cases h : e (original (.base ())) with
    | extra => intro hf; cases hf
    | original y =>
      intro hf
      change y = .apex 0 at hf
      exact hne (by rw [h, hf])
  obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ := t2_separation hfold_ne
  let f := fold ∘ e
  have hf : Continuous f := continuous_fold.comp e.continuous
  have hU' : IsOpen (f ⁻¹' U) := hUo.preimage hf
  have hV' : IsOpen (f ⁻¹' V) := hVo.preimage hf
  have hxV : extra ∈ f ⁻¹' V := by simpa [f, he, fold] using h2
  have hyU : original (.base ()) ∈ f ⁻¹' U := h1
  -- Pull back to `BridgeProfiles.Point` via `other` and `original`: both contain `.base ()`!
  have hbase_in : (.base () : BridgeProfiles.Point) ∈
      (other ⁻¹' (f ⁻¹' V)) ∩ (original ⁻¹' (f ⁻¹' U)) := ⟨by simpa [other] using hxV, hyU⟩
  have hopen_inter : IsOpen ((other ⁻¹' (f ⁻¹' V)) ∩ (original ⁻¹' (f ⁻¹' U))) :=
    hV'.2.inter hU'.1
  -- `.base ()` is not isolated in `BridgeProfiles.Point` (since `BridgeProfiles.Point` is connected
  -- and nontrivial), so there exists `z ≠ .base ()` in the intersection!
  have hnot_iso : ¬IsOpen ({.base ()} : Set BridgeProfiles.Point) := by
    intro hiso
    let : PreconnectedSpace BridgeProfiles.Point :=
      BridgeProfiles.Point.biconnectedSpace.toPreconnectedSpace
    let : T1Space BridgeProfiles.Point := BridgeProfiles.Point.t2Space.t1Space
    have hcl : IsClopen ({.base ()} : Set BridgeProfiles.Point) := ⟨isClosed_singleton, hiso⟩
    have huniv := hcl.eq_univ (singleton_nonempty _)
    have hmem : (.apex 0 : BridgeProfiles.Point) ∈ ({.base ()} : Set BridgeProfiles.Point) :=
      huniv ▸ mem_univ _
    cases hmem
  have hex : ∃ z ∈ (other ⁻¹' (f ⁻¹' V)) ∩ (original ⁻¹' (f ⁻¹' U)), z ≠ .base () := by
    by_contra hall
    push Not at hall
    apply hnot_iso
    have heq : (other ⁻¹' (f ⁻¹' V)) ∩ (original ⁻¹' (f ⁻¹' U)) = {.base ()} := by
      ext z; exact ⟨fun hz ↦ hall z hz, fun hz ↦ hz ▸ hbase_in⟩
    exact heq ▸ hopen_inter
  obtain ⟨z, ⟨hzV, hzU⟩, hzne⟩ := hex
  have hoth : other z = original z := by simp [other, hzne]
  exact disjoint_left.mp hdisj hzU (hoth ▸ hzV)

end DoubledBridgePoint

/-! ### Part 2: `UltrafilterCantorChain` -/

namespace UltrafilterCantorChain

/-- `UltrafilterCantorChain` is σ-compact (covered by `{infty} ∪ range nat` and the layers). -/
theorem sigmaCompactSpace : SigmaCompactSpace UltrafilterCantorChain := by
  let K : ℕ → Set UltrafilterCantorChain
    | 0 => insert infty (range nat)
    | m + 1 => range (layer m)
  refine ⟨⟨K, fun n ↦ ?_, ?_⟩⟩
  · cases n with
    | zero =>
      rw [isCompact_iff_finite_subcover]
      intro ι U hUo hcov
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert infty _))
      have hcof : ({k : ℕ | nat k ∉ U i₀}).Finite := (hUo i₀).2.1 hi₀
      have hfin : (nat '' {k : ℕ | nat k ∉ U i₀}).Finite := hcof.image nat
      have hsub : nat '' {k : ℕ | nat k ∉ U i₀} ⊆ ⋃ i, U i := by
        rintro _ ⟨k, _, rfl⟩; exact hcov (Or.inr ⟨k, rfl⟩)
      obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hUo hsub
      classical
      refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
      rcases hx with rfl | ⟨k, rfl⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
      · by_cases hk : nat k ∈ U i₀
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hk⟩
        · obtain ⟨i, hi, hmem⟩ := mem_iUnion₂.mp (ht ⟨k, hk, rfl⟩)
          exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hmem⟩
    | succ m =>
      exact isCompact_range (continuous_layer m)
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    cases x with
    | infty => exact ⟨0, Or.inl rfl⟩
    | nat k => exact ⟨0, Or.inr ⟨k, rfl⟩⟩
    | layer m c => exact ⟨m + 1, c, rfl⟩

/-- `UltrafilterCantorChain` is separable. -/
theorem separableSpace : SeparableSpace UltrafilterCantorChain := by
  obtain ⟨Q, hQcnt, hQdense⟩ := TopologicalSpace.exists_countable_dense (ℕ → Bool)
  let D : Set UltrafilterCantorChain := range nat ∪ ⋃ m : ℕ, layer m '' Q
  refine ⟨⟨D, (countable_range nat).union (countable_iUnion fun m ↦ hQcnt.image (layer m)), ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  cases x with
  | nat k => exact ⟨nat k, hxU, Or.inl ⟨k, rfl⟩⟩
  | infty =>
    have hcof : ({k : ℕ | nat k ∉ U}).Finite := hUo.2.1 hxU
    obtain ⟨k, hk⟩ := hcof.infinite_compl.nonempty
    exact ⟨nat k, by simpa using hk, Or.inl ⟨k, rfl⟩⟩
  | layer m c =>
    obtain ⟨q, hqQ, hqU⟩ := hQdense.exists_mem_open (hUo.2.2.1 m) ⟨c, hxU⟩
    exact ⟨layer m q, hqU, Or.inr (mem_iUnion.mpr ⟨m, q, hqQ, rfl⟩)⟩

/-- `UltrafilterCantorChain` is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology UltrafilterCantorChain := by
  intro hfc
  obtain ⟨U, hUbasis⟩ := exists_antitone_basis (𝓝 (nat 0))
  have hmem (k : ℕ) : {n : ℕ | nat n ∈ U k} ∈ (hyperfilter ℕ : Filter ℕ) := by
    obtain ⟨V, hVU, hVo, h0V⟩ := mem_nhds_iff.mp (hUbasis.mem k)
    exact Filter.mem_of_superset (hVo.1 ⟨0, h0V⟩) fun n hn ↦ hVU hn
  obtain ⟨T, hTmem, hTmiss⟩ :=
    exists_hyperfilter_avoiding_seq U hUbasis.antitone nat hmem
  let W : Set UltrafilterCantorChain := nat '' (T ∪ {0})
  have hWo : IsOpen W := by
    rw [isOpen_iff]
    refine ⟨fun _ ↦ ?_, (fun ⟨_, _, h⟩ ↦ by cases h), fun m ↦ ?_,
      (fun _ ⟨_, _, h⟩ ↦ by cases h), (fun _ _ ⟨_, _, h⟩ ↦ by cases h)⟩
    · have : {k : ℕ | nat k ∈ W} = T ∪ {0} := by ext k; simp [W]
      rw [this]; exact Filter.mem_of_superset hTmem subset_union_left
    · have : {c : ℕ → Bool | layer m c ∈ W} = ∅ := by ext c; simp [W]
      rw [this]; exact isOpen_empty
  obtain ⟨k, hksub⟩ := hUbasis.mem_iff.mp (hWo.mem_nhds ⟨0, Or.inr rfl, rfl⟩)
  obtain ⟨n, hn0, hnT, hnU⟩ := hTmiss k
  rcases hksub hnU with ⟨m, hmT | hm0, hmeq⟩
  · exact hnT (nat.inj hmeq ▸ hmT)
  · exact hn0 (nat.inj hmeq ▸ hm0)

/-- `UltrafilterCantorChain` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace UltrafilterCantorChain := by
  intro hb
  have hopen (m : ℕ) : IsOpen ({nat m}ᶜ : Set UltrafilterCantorChain) :=
    isClosed_singleton.isOpen_compl
  have hdense (m : ℕ) : Dense ({nat m}ᶜ : Set UltrafilterCantorChain) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    by_cases hx : x = nat m
    · subst hx
      have hUmem := hUo.1 ⟨m, hxU⟩
      have hne : ({m}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
      obtain ⟨k, hkU, hkm⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUmem hne)
      exact ⟨nat k, hkU, fun h ↦ hkm (nat.inj h)⟩
    · exact ⟨x, hxU, hx⟩
  have hbd := hb.baire_property (fun m : ℕ ↦ ({nat m}ᶜ : Set UltrafilterCantorChain)) hopen hdense
  obtain ⟨x, hxinter, hxnat⟩ := hbd.exists_mem_open isOpen_natRange ⟨nat 0, 0, rfl⟩
  obtain ⟨m, rfl⟩ := hxnat
  exact (mem_iInter.mp hxinter m) rfl

private theorem isOpen_layer0_punctured (c₀ : ℕ → Bool) :
    IsOpen (range (layer 0) ∪ range nat ∪ layer 1 '' ({c₀}ᶜ : Set (ℕ → Bool))) := by
  let U' : Set UltrafilterCantorChain :=
    range (layer 0) ∪ range nat ∪ layer 1 '' ({c₀}ᶜ : Set (ℕ → Bool))
  rw [isOpen_iff]
  refine ⟨fun _ ↦ ?_, fun hinf ↦ ?_, fun m' ↦ ?_, fun c' _ ↦ ?_, fun _ _ hc' ↦ ?_⟩
  · have : {j : ℕ | nat j ∈ U'} = univ := by ext j; simp [U']
    rw [this]; exact Filter.univ_mem
  · rcases hinf with (⟨_, h⟩ | ⟨_, h⟩) | ⟨_, _, h⟩ <;> cases h
  · cases m' with
    | zero =>
      have : {c' : ℕ → Bool | layer 0 c' ∈ U'} = univ := by ext c'; simp [U']
      rw [this]; exact isOpen_univ
    | succ m'' =>
      cases m'' with
      | zero =>
        have : {c' : ℕ → Bool | layer 1 c' ∈ U'} = {c₀}ᶜ := by
          ext c'
          simp only [mem_ofPred_eq, U', mem_union, mem_range, mem_image, mem_compl_iff,
            mem_singleton_iff]
          constructor
          · rintro ((⟨_, h⟩ | ⟨_, h⟩) | ⟨c'', hc'', h⟩)
            · cases h
            · cases h
            · exact (layer.inj h).2 ▸ hc''
          · intro hne; exact Or.inr ⟨c', hne, rfl⟩
        rw [this]; exact isClosed_singleton.isOpen_compl
      | succ m''' =>
        have : {c' : ℕ → Bool | layer (m''' + 2) c' ∈ U'} = ∅ := by
          ext c'; simp only [mem_ofPred_eq, U', mem_union, mem_range, mem_image,
            mem_empty_iff_false, iff_false]
          rintro ((⟨_, h⟩ | ⟨_, h⟩) | ⟨_, _, h⟩) <;> cases h
        rw [this]; exact isOpen_empty
  · refine ⟨?_, ?_⟩
    · have : {j : ℕ | nat j ∈ U'} = univ := by ext j; simp [U']
      rw [this]; exact Filter.univ_mem
    · rcases eq_or_ne c' c₀ with rfl | hcc
      · exact ⟨univ, isOpen_univ, trivial, fun c'' _ hne ↦ Or.inr ⟨c'', hne, rfl⟩⟩
      · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc,
          fun c'' hc'' _ ↦ Or.inr ⟨c'', hc'', rfl⟩⟩
  · rcases hc' with (⟨_, h⟩ | ⟨_, h⟩) | ⟨_, _, h⟩ <;> cases h

private theorem isOpen_evenLayer_punctured (k' : ℕ) (c₀ : ℕ → Bool) :
    IsOpen (range (layer (2 * k' + 2)) ∪
      layer (2 * k' + 1) '' ({c₀}ᶜ : Set (ℕ → Bool)) ∪
      layer (2 * k' + 3) '' ({c₀}ᶜ : Set (ℕ → Bool))) := by
  let U' : Set UltrafilterCantorChain :=
    range (layer (2 * k' + 2)) ∪
    layer (2 * k' + 1) '' ({c₀}ᶜ : Set (ℕ → Bool)) ∪
    layer (2 * k' + 3) '' ({c₀}ᶜ : Set (ℕ → Bool))
  rw [isOpen_iff]
  refine ⟨(fun ⟨_, h⟩ ↦ by rcases h with (⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩ <;> cases h),
    (fun h ↦ by rcases h with (⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩ <;> cases h),
    fun m' ↦ ?_,
    (fun _ h ↦ by
      rcases h with (⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩
      · cases h
      · cases h
      · cases h),
    fun n' c' hc' ↦ ?_⟩
  · by_cases hm2 : m' = 2 * k' + 2
    · subst hm2
      have : {c' : ℕ → Bool | layer (2 * k' + 2) c' ∈ U'} = univ := by ext c'; simp [U']
      rw [this]; exact isOpen_univ
    · by_cases hm1 : m' = 2 * k' + 1
      · subst hm1
        have : {c' : ℕ → Bool | layer (2 * k' + 1) c' ∈ U'} = {c₀}ᶜ := by
          ext c'
          simp only [mem_ofPred_eq, U', mem_union, mem_range, mem_image, mem_compl_iff,
            mem_singleton_iff]
          constructor
          · rintro ((⟨_, h⟩ | ⟨c'', hc'', h⟩) | ⟨_, _, h⟩)
            · have := (layer.inj h).1; omega
            · exact (layer.inj h).2 ▸ hc''
            · have := (layer.inj h).1; omega
          · intro hne; exact Or.inl (Or.inr ⟨c', hne, rfl⟩)
        rw [this]; exact isClosed_singleton.isOpen_compl
      · by_cases hm3 : m' = 2 * k' + 3
        · subst hm3
          have : {c' : ℕ → Bool | layer (2 * k' + 3) c' ∈ U'} = {c₀}ᶜ := by
            ext c'
            simp only [mem_ofPred_eq, U', mem_union, mem_range, mem_image, mem_compl_iff,
              mem_singleton_iff]
            constructor
            · rintro ((⟨_, h⟩ | ⟨_, _, h⟩) | ⟨c'', hc'', h⟩)
              · have := (layer.inj h).1; omega
              · have := (layer.inj h).1; omega
              · exact (layer.inj h).2 ▸ hc''
            · intro hne; exact Or.inr ⟨c', hne, rfl⟩
          rw [this]; exact isClosed_singleton.isOpen_compl
        · have : {c' : ℕ → Bool | layer m' c' ∈ U'} = ∅ := by
            ext c'; simp only [mem_ofPred_eq, U', mem_union, mem_range, mem_image,
              mem_empty_iff_false, iff_false]
            rintro ((⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩)
            · exact hm2 (layer.inj h).1.symm
            · exact hm1 (layer.inj h).1.symm
            · exact hm3 (layer.inj h).1.symm
          rw [this]; exact isOpen_empty
  · have hn' : n' = k' := by
      rcases hc' with (⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩
      · have := (layer.inj h).1; omega
      · have := (layer.inj h).1; omega
      · have := (layer.inj h).1; omega
    subst hn'
    rcases eq_or_ne c' c₀ with rfl | hcc
    · exact ⟨univ, isOpen_univ, trivial, fun c'' _ hne ↦
        ⟨Or.inl (Or.inr ⟨c'', hne, rfl⟩), Or.inr ⟨c'', hne, rfl⟩⟩⟩
    · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc, fun c'' hc'' _ ↦
        ⟨Or.inl (Or.inr ⟨c'', hc'', rfl⟩), Or.inr ⟨c'', hc'', rfl⟩⟩⟩

/-- `UltrafilterCantorChain` has a countable dispersion set (`insert infty (range nat)`). -/
theorem hasCountableDispersionSet : HasCountableDispersionSet UltrafilterCantorChain := by
  classical
  let D : Set UltrafilterCantorChain := insert infty (range nat)
  refine ⟨D, (countable_range nat).insert infty, ?_⟩
  intro S hSD hSconn
  let proj : (Dᶜ : Set UltrafilterCantorChain) → (ℕ → Bool) := fun x ↦
    match hx : x.val with
    | .layer _ c => c
    | .infty => absurd (Or.inl hx) x.property
    | .nat n => absurd (Or.inr ⟨n, hx.symm⟩) x.property
  have hproj : Continuous proj := by
    rw [continuous_def]
    intro W hWo
    let U : Set UltrafilterCantorChain := range nat ∪ ⋃ m : ℕ, layer m '' W
    have hUo : IsOpen U := by
      rw [isOpen_iff]
      refine ⟨fun _ ↦ ?_, fun hinf ↦ ?_, fun m ↦ ?_, fun c hc ↦ ?_, fun n c hc ↦ ?_⟩
      · have : {k : ℕ | nat k ∈ U} = univ := by ext k; simp [U]
        rw [this]; exact Filter.univ_mem
      · rcases hinf with ⟨_, h⟩ | h
        · cases h
        · obtain ⟨_, ⟨m, rfl⟩, _, _, h⟩ := h; cases h
      · have : {c : ℕ → Bool | layer m c ∈ U} = W := by
          ext c
          simp only [mem_ofPred_eq, U, mem_union, mem_range, mem_iUnion, mem_image]
          constructor
          · rintro (⟨_, h⟩ | ⟨m', c', hc', h⟩)
            · cases h
            · exact (layer.inj h).2 ▸ hc'
          · intro hc; exact Or.inr ⟨m, c, hc, rfl⟩
        rwa [this]
      · have hcW : c ∈ W := by
          rcases hc with ⟨_, h⟩ | h
          · cases h
          · obtain ⟨_, ⟨_, rfl⟩, c', hc', h⟩ := h; exact (layer.inj h).2 ▸ hc'
        refine ⟨?_, W, hWo, hcW, fun c' hc' _ ↦ Or.inr (mem_iUnion.mpr ⟨1, c', hc', rfl⟩)⟩
        have : {k : ℕ | nat k ∈ U} = univ := by ext k; simp [U]
        rw [this]; exact Filter.univ_mem
      · have hcW : c ∈ W := by
          rcases hc with ⟨_, h⟩ | h
          · cases h
          · obtain ⟨_, ⟨_, rfl⟩, c', hc', h⟩ := h; exact (layer.inj h).2 ▸ hc'
        exact ⟨W, hWo, hcW, fun c' hc' _ ↦
          ⟨Or.inr (mem_iUnion.mpr ⟨2 * n + 1, c', hc', rfl⟩),
           Or.inr (mem_iUnion.mpr ⟨2 * n + 3, c', hc', rfl⟩)⟩⟩
    have hpre : proj ⁻¹' W = Subtype.val ⁻¹' U := by
      ext ⟨x, hx⟩
      cases x with
      | infty => exact (hx (Or.inl rfl)).elim
      | nat n => exact (hx (Or.inr ⟨n, rfl⟩)).elim
      | layer m c =>
        simp only [mem_preimage, proj, U, mem_union, mem_range, mem_iUnion, mem_image]
        constructor
        · intro hc; exact Or.inr ⟨m, c, hc, rfl⟩
        · rintro (⟨_, h⟩ | ⟨_, c', hc', h⟩)
          · cases h
          · exact (layer.inj h).2 ▸ hc'
    rw [hpre]; exact hUo.preimage continuous_subtypeVal
  have hSsub : IsPreconnected (Subtype.val ⁻¹' S : Set (Dᶜ : Set UltrafilterCantorChain)) := by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image,
      Subtype.image_preimage_coe, inter_eq_right.mpr hSD]
    exact hSconn
  intro x hx y hy
  have hpeq : ∀ z (hz : z ∈ S), proj ⟨z, hSD hz⟩ = proj ⟨x, hSD hx⟩ := fun z hz ↦
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hSsub.image proj hproj.continuousOn) ⟨⟨z, hSD hz⟩, hz, rfl⟩ ⟨⟨x, hSD hx⟩, hx, rfl⟩
  let c₀ : ℕ → Bool := proj ⟨x, hSD hx⟩
  -- Every point of `S` has the form `layer m c₀`; moreover each `layer m c₀` is isolated in `S`!
  have hiso (z : UltrafilterCantorChain) (hz : z ∈ S) :
      ∃ U : Set UltrafilterCantorChain, IsOpen U ∧ U ∩ S = {z} := by
    cases hzv : z with
    | infty => exact (hSD hz (Or.inl hzv)).elim
    | nat n => exact (hSD hz (Or.inr ⟨n, hzv.symm⟩)).elim
    | layer m c =>
      subst hzv
      have hceq : c = c₀ := by
        have hp := hpeq (layer m c) hz
        have h1 : proj ⟨layer m c, hSD hz⟩ = c := rfl
        exact h1.symm.trans hp
      subst hceq
      rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · cases k with
        | zero =>
          refine ⟨range (layer 0) ∪ range nat ∪ layer 1 '' ({c₀}ᶜ : Set (ℕ → Bool)),
            isOpen_layer0_punctured c₀, ?_⟩
          ext w
          simp only [mem_inter_iff, mem_singleton_iff]
          constructor
          · rintro ⟨hwU', hwS⟩
            have hpw := hpeq w hwS
            rcases hwU' with (⟨c', rfl⟩ | ⟨_, rfl⟩) | ⟨c', hc', rfl⟩
            · have hc'0 : c' = c₀ := by
                have h1 : proj ⟨layer 0 c', hSD hwS⟩ = c' := rfl
                exact h1.symm.trans hpw
              exact congrArg (layer 0) hc'0
            · exact (hSD hwS (Or.inr ⟨_, rfl⟩)).elim
            · have hc'0 : c' = c₀ := by
                have h1 : proj ⟨layer 1 c', hSD hwS⟩ = c' := rfl
                exact h1.symm.trans hpw
              exact (hc' hc'0).elim
          · rintro rfl; exact ⟨Or.inl (Or.inl ⟨c₀, rfl⟩), hz⟩
        | succ k' =>
          have h2k : k' + 1 + (k' + 1) = 2 * k' + 2 := by omega
          have hz' : layer (2 * k' + 2) c₀ ∈ S := h2k ▸ hz
          refine ⟨range (layer (2 * k' + 2)) ∪
              layer (2 * k' + 1) '' ({c₀}ᶜ : Set (ℕ → Bool)) ∪
              layer (2 * k' + 3) '' ({c₀}ᶜ : Set (ℕ → Bool)),
            isOpen_evenLayer_punctured k' c₀, ?_⟩
          ext w
          simp only [mem_inter_iff, mem_singleton_iff]
          constructor
          · rintro ⟨hwU', hwS⟩
            have hpw := hpeq w hwS
            rcases hwU' with (⟨c', rfl⟩ | ⟨c', hc', rfl⟩) | ⟨c', hc', rfl⟩
            · have hc'0 : c' = c₀ := by
                have h1 : proj ⟨layer (2 * k' + 2) c', hSD hwS⟩ = c' := rfl
                exact h1.symm.trans hpw
              rw [h2k]; exact congrArg (layer (2 * k' + 2)) hc'0
            · have hc'0 : c' = c₀ := by
                have h1 : proj ⟨layer (2 * k' + 1) c', hSD hwS⟩ = c' := rfl
                exact h1.symm.trans hpw
              exact (hc' hc'0).elim
            · have hc'0 : c' = c₀ := by
                have h1 : proj ⟨layer (2 * k' + 3) c', hSD hwS⟩ = c' := rfl
                exact h1.symm.trans hpw
              exact (hc' hc'0).elim
          · rintro rfl; rw [h2k]; exact ⟨Or.inl (Or.inl ⟨c₀, rfl⟩), hz'⟩
      · refine ⟨oddLayer k, isOpen_oddLayer k, ?_⟩
        ext w
        simp only [oddLayer, mem_inter_iff, mem_range, mem_singleton_iff]
        constructor
        · rintro ⟨⟨c', rfl⟩, hwS⟩
          have hpw := hpeq (layer (2 * k + 1) c') hwS
          have hc'0 : c' = c₀ := by
            have h1 : proj ⟨layer (2 * k + 1) c', hSD hwS⟩ = c' := rfl
            exact h1.symm.trans hpw
          exact congrArg (layer (2 * k + 1)) hc'0
        · rintro rfl; exact ⟨⟨c₀, rfl⟩, hz⟩
  obtain ⟨U, hUo, hUS⟩ := hiso x hx
  have hxU : x ∈ U := (hUS.symm ▸ mem_singleton x).1
  have hcov : S ⊆ U ∪ {x}ᶜ := fun z _ ↦ by
    by_cases hzx : z = x
    · exact Or.inl (hzx ▸ hxU)
    · exact Or.inr hzx
  by_contra hxy
  obtain ⟨z, hzS, hzU, hzx⟩ :=
    hSconn U ({x}ᶜ) hUo isClosed_singleton.isOpen_compl hcov
      ⟨x, hx, hxU⟩ ⟨y, hy, Ne.symm hxy⟩
  have hzmem : z ∈ ({x} : Set UltrafilterCantorChain) := hUS ▸ ⟨hzU, hzS⟩
  exact hzx hzmem

private theorem isOpenEmbedding_layer_one : IsOpenEmbedding (layer 1) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_layer 1)
    (fun _ _ h ↦ (layer.inj h).2) ?_
  intro W hWo
  rw [isOpen_iff]
  refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h), (fun ⟨_, _, h⟩ ↦ by cases h), fun m ↦ ?_,
    (fun _ ⟨_, _, h⟩ ↦ by have := (layer.inj h).1; omega),
    (fun _ _ ⟨_, _, h⟩ ↦ by have := (layer.inj h).1; omega)⟩
  by_cases hm : m = 1
  · subst hm
    have : {c : ℕ → Bool | layer 1 c ∈ layer 1 '' W} = W := by
      ext c; simp
    rwa [this]
  · have : {c : ℕ → Bool | layer m c ∈ layer 1 '' W} = ∅ := by
      ext c; simp only [mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false]
      rintro ⟨_, _, h⟩; exact hm (layer.inj h).1.symm
    rw [this]; exact isOpen_empty

private theorem not_t2_of_nat_pair {U : Set UltrafilterCantorChain} (hUo : IsOpen U)
    {n m : ℕ} (hnU : nat n ∈ U) (hmU : nat m ∈ U) (hnm : n ≠ m) : ¬T2Space U := by
  intro hT2
  obtain ⟨V₁, V₂, hV₁o, hV₂o, hnV₁, hmV₂, hdisj⟩ :=
    @t2_separation _ _ hT2 ⟨nat n, hnU⟩ ⟨nat m, hmU⟩
      (fun h ↦ hnm (nat.inj (congrArg Subtype.val h)))
  obtain ⟨W₁, hW₁o, rfl⟩ := isOpen_induced_iff.mp hV₁o
  obtain ⟨W₂, hW₂o, rfl⟩ := isOpen_induced_iff.mp hV₂o
  have h1 := (hUo.inter hW₁o).1 ⟨n, hnU, hnV₁⟩
  have h2 := (hUo.inter hW₂o).1 ⟨m, hmU, hmV₂⟩
  obtain ⟨k, ⟨hkU, hkW₁⟩, ⟨_, hkW₂⟩⟩ := Filter.nonempty_of_mem (Filter.inter_mem h1 h2)
  exact disjoint_left.mp hdisj (show (⟨nat k, hkU⟩ : U) ∈ Subtype.val ⁻¹' W₁ from hkW₁) hkW₂

private theorem hasT2Nbhd_nat_false (n : ℕ) :
    ¬∃ U : Set UltrafilterCantorChain, IsOpen U ∧ nat n ∈ U ∧ T2Space U := by
  rintro ⟨U, hUo, hnU, hT2⟩
  have hUmem := hUo.1 ⟨n, hnU⟩
  have hne : ({n}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
    hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
  obtain ⟨m, hmU, hmn⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUmem hne)
  exact not_t2_of_nat_pair hUo hnU hmU (Ne.symm hmn) hT2

private theorem hasT2Nbhd_layer0_false (c : ℕ → Bool) :
    ¬∃ U : Set UltrafilterCantorChain, IsOpen U ∧ layer 0 c ∈ U ∧ T2Space U := by
  rintro ⟨U, hUo, hcU, hT2⟩
  have hu := (hUo.2.2.2.1 c hcU).1
  obtain ⟨n, hnU⟩ := Filter.nonempty_of_mem hu
  have hne : ({n}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
    hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
  obtain ⟨m, hmU, hmn⟩ := Filter.nonempty_of_mem (Filter.inter_mem hu hne)
  exact not_t2_of_nat_pair hUo hnU hmU (Ne.symm hmn) hT2

private theorem hasT2Nbhd_layer1 (c : ℕ → Bool) :
    ∃ U : Set UltrafilterCantorChain, IsOpen U ∧ layer 1 c ∈ U ∧ T2Space U := by
  refine ⟨range (layer 1), isOpenEmbedding_layer_one.isOpen_range, ⟨c, rfl⟩, ?_⟩
  exact T2Space.of_injective_continuous
    isOpenEmbedding_layer_one.isEmbedding.toHomeomorph.symm.injective
    isOpenEmbedding_layer_one.isEmbedding.toHomeomorph.symm.continuous

/-- `UltrafilterCantorChain` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace UltrafilterCantorChain := by
  intro hhom
  obtain ⟨e, he⟩ := hhom.out (layer 1 (fun _ ↦ false)) (nat 0)
  obtain ⟨U, hUo, hmem, hT2⟩ := hasT2Nbhd_layer1 (fun _ ↦ false)
  apply hasT2Nbhd_nat_false 0
  refine ⟨e '' U, e.isOpenMap U hUo, he ▸ ⟨_, hmem, rfl⟩, ?_⟩
  let : T2Space U := hT2
  let f : (e '' U : Set _) → U := fun y ↦ ⟨e.symm y.val, by
    obtain ⟨x, hxU, hxe⟩ := y.property; simpa [← hxe] using hxU⟩
  exact T2Space.of_injective_continuous (f := f)
    (fun a b hab ↦ Subtype.ext (e.symm.injective (congrArg Subtype.val hab)))
    ((e.symm.continuous.comp continuous_subtypeVal).subtype_mk _)

private theorem isOpenEmbedding_oddLayer (k : ℕ) : IsOpenEmbedding (layer (2 * k + 1)) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_layer (2 * k + 1))
    (fun _ _ h ↦ (layer.inj h).2) ?_
  intro W hWo
  rw [isOpen_iff]
  refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h), (fun ⟨_, _, h⟩ ↦ by cases h), fun m ↦ ?_,
    (fun _ ⟨_, _, h⟩ ↦ by have := (layer.inj h).1; omega),
    (fun _ _ ⟨_, _, h⟩ ↦ by have := (layer.inj h).1; omega)⟩
  by_cases hm : m = 2 * k + 1
  · subst hm
    have : {c : ℕ → Bool | layer (2 * k + 1) c ∈ layer (2 * k + 1) '' W} = W := by
      ext c; simp
    rwa [this]
  · have : {c : ℕ → Bool | layer m c ∈ layer (2 * k + 1) '' W} = ∅ := by
      ext c; simp only [mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false]
      rintro ⟨_, _, h⟩; exact hm (layer.inj h).1.symm
    rw [this]; exact isOpen_empty

private theorem hasT2Nbhd_oddLayer (k : ℕ) (c : ℕ → Bool) :
    ∃ U : Set UltrafilterCantorChain, IsOpen U ∧ layer (2 * k + 1) c ∈ U ∧ T2Space U := by
  refine ⟨range (layer (2 * k + 1)), (isOpenEmbedding_oddLayer k).isOpen_range, ⟨c, rfl⟩, ?_⟩
  exact T2Space.of_injective_continuous
    (isOpenEmbedding_oddLayer k).isEmbedding.toHomeomorph.symm.injective
    (isOpenEmbedding_oddLayer k).isEmbedding.toHomeomorph.symm.continuous

/-- `UltrafilterCantorChain` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace UltrafilterCantorChain := by
  intro hcdh
  obtain ⟨Q, hQcnt, hQdense⟩ := TopologicalSpace.exists_countable_dense (ℕ → Bool)
  let D₁ : Set UltrafilterCantorChain := range nat ∪ ⋃ k : ℕ, layer (2 * k + 1) '' Q
  let D₂ : Set UltrafilterCantorChain := insert (layer 0 (fun _ ↦ false)) D₁
  have hD₁cnt : D₁.Countable :=
    (countable_range nat).union (countable_iUnion fun k ↦ hQcnt.image (layer (2 * k + 1)))
  have hD₂cnt : D₂.Countable := hD₁cnt.insert _
  have hD₁dense : Dense D₁ := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    cases x with
    | nat k => exact ⟨nat k, hxU, Or.inl ⟨k, rfl⟩⟩
    | infty =>
      have hcof : ({k : ℕ | nat k ∉ U}).Finite := hUo.2.1 hxU
      obtain ⟨k, hk⟩ := hcof.infinite_compl.nonempty
      exact ⟨nat k, by simpa using hk, Or.inl ⟨k, rfl⟩⟩
    | layer m c =>
      rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · cases k with
        | zero =>
          obtain ⟨j, hj⟩ := Filter.nonempty_of_mem (hUo.2.2.2.1 c hxU).1
          exact ⟨nat j, hj, Or.inl ⟨j, rfl⟩⟩
        | succ k' =>
          have h2k : k' + 1 + (k' + 1) = 2 * k' + 2 := by omega
          have hxU' : layer (2 * k' + 2) c ∈ U := by simpa [h2k] using hxU
          obtain ⟨W, hWo, hcW, hW⟩ := hUo.2.2.2.2 k' c hxU'
          obtain ⟨I, V, hVo, hsub⟩ := isOpen_pi_iff.mp hWo c hcW
          let N : ℕ := I.sup id + 1
          have hN : N ∉ I := fun h ↦ by
            have hle : N ≤ I.sup id := Finset.le_sup (f := id) h
            simp only [N] at hle; omega
          let c' : ℕ → Bool := Function.update c N (!c N)
          have hc'W : c' ∈ W := hsub fun i hi ↦ by
            have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
            simpa [c', hiN] using (hVo i hi).2
          have hne : c' ≠ c := fun h ↦ by have := congrFun h N; simp [c'] at this
          obtain ⟨q, hqQ, hqW, hqne⟩ :=
            hQdense.exists_mem_open (hWo.sdiff isClosed_singleton) ⟨c', hc'W, hne⟩
          exact ⟨layer (2 * k' + 1) q, (hW q hqW hqne).1,
            Or.inr (mem_iUnion.mpr ⟨k', q, hqQ, rfl⟩)⟩
      · obtain ⟨q, hqQ, hqU⟩ := hQdense.exists_mem_open (hUo.2.2.1 (2 * k + 1)) ⟨c, hxU⟩
        exact ⟨layer (2 * k + 1) q, hqU, Or.inr (mem_iUnion.mpr ⟨k, q, hqQ, rfl⟩)⟩
  have hD₂dense : Dense D₂ := hD₁dense.mono (subset_insert _ _)
  obtain ⟨e, he⟩ := hcdh.out D₁ D₂ hD₁cnt hD₁dense hD₂cnt hD₂dense
  let O : Set UltrafilterCantorChain := {x | ∃ U, IsOpen U ∧ x ∈ U ∧ T2Space U}
  have heO : e '' O = O := by
    ext y
    constructor
    · rintro ⟨x, ⟨U, hUo, hxU, hT2⟩, rfl⟩
      refine ⟨e '' U, e.isOpenMap U hUo, ⟨x, hxU, rfl⟩, ?_⟩
      let : T2Space U := hT2
      let f : (e '' U : Set _) → U := fun z ↦ ⟨e.symm z.val, by
        obtain ⟨a, haU, hae⟩ := z.property; simpa [← hae] using haU⟩
      exact T2Space.of_injective_continuous (f := f)
        (fun a b hab ↦ Subtype.ext (e.symm.injective (congrArg Subtype.val hab)))
        ((e.symm.continuous.comp continuous_subtypeVal).subtype_mk _)
    · intro ⟨U, hUo, hyU, hT2⟩
      refine ⟨e.symm y, ⟨e.symm '' U, e.symm.isOpenMap U hUo, ⟨y, hyU, rfl⟩, ?_⟩,
        e.apply_symm_apply y⟩
      let : T2Space U := hT2
      let f : (e.symm '' U : Set _) → U := fun z ↦ ⟨e z.val, by
        obtain ⟨a, haU, hae⟩ := z.property; simpa [← hae] using haU⟩
      exact T2Space.of_injective_continuous (f := f)
        (fun a b hab ↦ Subtype.ext (e.injective (congrArg Subtype.val hab)))
        ((e.continuous.comp continuous_subtypeVal).subtype_mk _)
  -- Every point of `D₁` lies in `O ∪ interior Oᶜ`.
  have hD₁sub : D₁ ⊆ O ∪ interior Oᶜ := by
    rintro x (⟨k, rfl⟩ | hodd)
    · right
      refine mem_interior.mpr ⟨range nat, ?_, isOpen_natRange, ⟨k, rfl⟩⟩
      rintro _ ⟨j, rfl⟩ hO
      exact hasT2Nbhd_nat_false j hO
    · left
      obtain ⟨_, ⟨k, rfl⟩, q, _, rfl⟩ := hodd
      exact hasT2Nbhd_oddLayer k q
  -- Yet `layer 0 (fun _ ↦ false) ∈ D₂ = e '' D₁` lies in neither `O` nor `interior Oᶜ`.
  have he_int : e '' interior Oᶜ = interior Oᶜ := by
    rw [Homeomorph.image_interior, image_compl_eq e.bijective, heO]
  have hmem : layer 0 (fun _ ↦ false) ∈ O ∪ interior Oᶜ := by
    have h1 : layer 0 (fun _ ↦ false) ∈ e '' D₁ := he.symm ▸ mem_insert _ _
    obtain ⟨x, hxD₁, hxe⟩ := h1
    rcases hD₁sub hxD₁ with hxO | hxInt
    · left; rw [← hxe, ← heO]; exact ⟨x, hxO, rfl⟩
    · right; rw [← hxe, ← he_int]; exact ⟨x, hxInt, rfl⟩
  rcases hmem with hO | hInt
  · exact hasT2Nbhd_layer0_false (fun _ ↦ false) hO
  · obtain ⟨U, hUO, hUo, h0U⟩ := mem_interior.mp hInt
    obtain ⟨_, W, hWo, hcW, hW⟩ := hUo.2.2.2.1 (fun _ ↦ false) h0U
    obtain ⟨I, V, hVo, hsub⟩ := isOpen_pi_iff.mp hWo (fun _ ↦ false) hcW
    let N : ℕ := I.sup id + 1
    have hN : N ∉ I := fun h ↦ by
      have hle : N ≤ I.sup id := Finset.le_sup (f := id) h
      simp only [N] at hle; omega
    let c' : ℕ → Bool := Function.update (fun _ ↦ false) N true
    have hc'W : c' ∈ W := hsub fun i hi ↦ by
      have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
      simpa [c', hiN] using (hVo i hi).2
    have hne : c' ≠ (fun _ ↦ false) := fun h ↦ by have := congrFun h N; simp [c'] at this
    exact hUO (hW c' hc'W hne) (hasT2Nbhd_oddLayer 0 c')

end UltrafilterCantorChain

/-! ### Part 3: `UltrafilterRudinDowker` -/

namespace UltrafilterRudinDowker

/-- `UltrafilterRudinDowker` is separable (`range inr` is countable and dense). -/
theorem separableSpace : SeparableSpace UltrafilterRudinDowker := by
  refine ⟨⟨range UltrafilterClosedExtension.inr, countable_range _, ?_⟩⟩
  rw [dense_iff_inter_open]
  rintro U (rfl | ⟨_, hUF⟩) hUne
  · exact (not_nonempty_empty hUne).elim
  · obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hUF
    exact ⟨.inr n, hn, n, rfl⟩

/-- `UltrafilterRudinDowker` is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology UltrafilterRudinDowker := by
  intro hfc
  obtain ⟨U, hUbasis⟩ :=
    exists_antitone_basis (𝓝 (UltrafilterClosedExtension.inr 0 : UltrafilterRudinDowker))
  have hmem (k : ℕ) :
      {n : ℕ | UltrafilterClosedExtension.inr n ∈ U k} ∈ (hyperfilter ℕ : Filter ℕ) := by
    obtain ⟨V, hVU, hVo, h0V⟩ := mem_nhds_iff.mp (hUbasis.mem k)
    rcases hVo with rfl | ⟨_, hVF⟩
    · exact h0V.elim
    · exact Filter.mem_of_superset hVF fun n hn ↦ hVU hn
  obtain ⟨T, hTmem, hTmiss⟩ :=
    exists_hyperfilter_avoiding_seq U hUbasis.antitone UltrafilterClosedExtension.inr hmem
  let W : Set UltrafilterRudinDowker := UltrafilterClosedExtension.inr '' (T ∪ {0})
  have hWo : IsOpen W := by
    right
    refine ⟨?_, ?_⟩
    · have : UltrafilterClosedExtension.inl ⁻¹' W = ∅ := by
        ext r; simp only [mem_preimage, W, mem_image, mem_empty_iff_false, iff_false]
        rintro ⟨_, _, h⟩; cases h
      rw [this]; exact isOpen_empty
    · have : UltrafilterClosedExtension.inr ⁻¹' W = T ∪ {0} :=
        preimage_image_eq _ UltrafilterClosedExtension.inr_injective
      rw [this]; exact Filter.mem_of_superset hTmem subset_union_left
  obtain ⟨k, hksub⟩ := hUbasis.mem_iff.mp (hWo.mem_nhds ⟨0, Or.inr rfl, rfl⟩)
  obtain ⟨n, hn0, hnT, hnU⟩ := hTmiss k
  rcases hksub hnU with ⟨m, hmT | hm0, hmeq⟩
  · exact hnT (UltrafilterClosedExtension.inr_injective hmeq ▸ hmT)
  · exact hn0 (UltrafilterClosedExtension.inr_injective hmeq ▸ hm0)

private theorem rudin_not_lindelofSpace : ¬LindelofSpace RudinDowker.Space := by
  intro _
  let : ParacompactSpace RudinDowker.Space := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact RudinDowker.not_countablyParacompactSpace inferInstance

private theorem rudin_not_countable : ¬Countable RudinDowker.Space := fun _ ↦
  rudin_not_lindelofSpace inferInstance

/-- `UltrafilterRudinDowker` is not Lindelöf (`RudinDowker.Space` embeds as a closed subspace). -/
theorem not_lindelofSpace : ¬LindelofSpace UltrafilterRudinDowker := by
  intro hlind
  have hcl : IsClosedEmbedding (UltrafilterClosedExtension.inl :
      RudinDowker.Space → UltrafilterRudinDowker) :=
    UltrafilterClosedExtension.isClosedEmbedding_inl
  have hL : IsLindelof (range (UltrafilterClosedExtension.inl :
      RudinDowker.Space → UltrafilterRudinDowker)) :=
    hcl.isClosed_range.isLindelof
  have hU : IsLindelof (univ : Set RudinDowker.Space) :=
    hcl.isInducing.isLindelof_iff.mpr (image_univ.symm ▸ hL)
  exact rudin_not_lindelofSpace ⟨hU⟩

/-- `UltrafilterRudinDowker` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace UltrafilterRudinDowker := by
  intro hb
  let : T1Space UltrafilterRudinDowker := t1Space
  have hopen_inr :
      IsOpen (range (UltrafilterClosedExtension.inr : ℕ → UltrafilterRudinDowker)) := by
    right
    refine ⟨?_, ?_⟩
    · have : UltrafilterClosedExtension.inl ⁻¹'
          range (UltrafilterClosedExtension.inr : ℕ → UltrafilterRudinDowker) = ∅ := by
        ext r; simp
      rw [this]; exact isOpen_empty
    · have : UltrafilterClosedExtension.inr ⁻¹'
          range (UltrafilterClosedExtension.inr : ℕ → UltrafilterRudinDowker) = univ := by
        ext n; simp
      rw [this]; exact Filter.univ_mem
  have hopen (m : ℕ) :
      IsOpen ({UltrafilterClosedExtension.inr m}ᶜ : Set UltrafilterRudinDowker) :=
    isClosed_singleton.isOpen_compl
  have hdense (m : ℕ) :
      Dense ({UltrafilterClosedExtension.inr m}ᶜ : Set UltrafilterRudinDowker) := by
    rw [dense_iff_inter_open]
    rintro U (rfl | ⟨_, hUF⟩) hUne
    · exact (not_nonempty_empty hUne).elim
    · have hne : ({m}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
      obtain ⟨k, hkU, hkm⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUF hne)
      exact ⟨.inr k, hkU, fun h ↦ hkm (UltrafilterClosedExtension.inr_injective h)⟩
  have hbd := hb.baire_property
    (fun m : ℕ ↦ ({UltrafilterClosedExtension.inr m}ᶜ : Set UltrafilterRudinDowker)) hopen hdense
  obtain ⟨x, hxinter, hxnat⟩ := hbd.exists_mem_open hopen_inr ⟨.inr 0, 0, rfl⟩
  obtain ⟨m, rfl⟩ := hxnat
  exact (mem_iInter.mp hxinter m) rfl

/-- `UltrafilterRudinDowker` has a countable dispersion set (`range inr`). -/
theorem hasCountableDispersionSet : HasCountableDispersionSet UltrafilterRudinDowker := by
  refine ⟨range UltrafilterClosedExtension.inr, countable_range _, ?_⟩
  intro S hSD hSconn
  have hSsub : S ⊆ range UltrafilterClosedExtension.inl := fun x hxS ↦ by
    cases x with
    | inl r => exact ⟨r, rfl⟩
    | inr n => exact (hSD hxS ⟨n, rfl⟩).elim
  have hpre : IsPreconnected (UltrafilterClosedExtension.inl ⁻¹' S) := by
    rw [← (UltrafilterClosedExtension.isClosedEmbedding_inl
        (R := RudinDowker.Space) (F := hyperfilter ℕ)).isInducing.isPreconnected_image,
      image_preimage_eq_of_subset hSsub]
    exact hSconn
  intro x hx y hy
  obtain ⟨rx, rfl⟩ := hSsub hx
  obtain ⟨ry, rfl⟩ := hSsub hy
  exact congrArg UltrafilterClosedExtension.inl
    (TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre hx hy)

private theorem exists_nonisolated_rudin :
    ∃ r : RudinDowker.Space, ¬IsOpen ({r} : Set RudinDowker.Space) := by
  by_contra hall
  push Not at hall
  have hdisc : DiscreteTopology RudinDowker.Space :=
    discreteTopology_iff_isOpen_singleton.mpr hall
  let : ParacompactSpace RudinDowker.Space := paracompactSpace_of_pseudoMetrizableSpace
  exact RudinDowker.not_countablyParacompactSpace inferInstance

private theorem isClosed_of_countable_rudin {C : Set RudinDowker.Space} (hC : C.Countable) :
    IsClosed C := by
  rw [← isOpen_compl_iff]
  have : Countable C := hC.to_subtype
  have heq : Cᶜ = ⋂ x : C, ({x.val}ᶜ : Set RudinDowker.Space) := by
    ext y
    simp only [mem_compl_iff, mem_iInter, mem_singleton_iff, Subtype.forall]
    exact ⟨fun hy i hi h ↦ hy (h ▸ hi), fun h hy ↦ h y hy rfl⟩
  rw [heq]
  exact PSpace.isOpen_iInter _ fun _ ↦ isClosed_singleton.isOpen_compl

private theorem not_countable_open_nbhd_of_nonisolated {r : RudinDowker.Space}
    (hr : ¬IsOpen ({r} : Set RudinDowker.Space)) :
    ¬∃ U : Set UltrafilterRudinDowker, IsOpen U ∧
      UltrafilterClosedExtension.inl r ∈ U ∧ U.Countable := by
  rintro ⟨U, hUo, hrU, hUcnt⟩
  rcases hUo with rfl | ⟨hVR, _⟩
  · exact hrU.elim
  · have hVcnt : (UltrafilterClosedExtension.inl ⁻¹' U : Set RudinDowker.Space).Countable :=
      hUcnt.preimage UltrafilterClosedExtension.inl_injective
    have hdiff_closed : IsClosed ((UltrafilterClosedExtension.inl ⁻¹' U) \ {r}) :=
      isClosed_of_countable_rudin (hVcnt.mono sdiff_subset)
    have hsing : ({r} : Set RudinDowker.Space) =
        (UltrafilterClosedExtension.inl ⁻¹' U) \
          ((UltrafilterClosedExtension.inl ⁻¹' U) \ {r}) := by
      ext x; simp only [Set.mem_sdiff, mem_singleton_iff]
      constructor
      · rintro rfl; exact ⟨hrU, fun h ↦ h.2 rfl⟩
      · rintro ⟨hx, h⟩; by_contra hne; exact h ⟨hx, hne⟩
    exact hr (hsing ▸ hVR.sdiff hdiff_closed)

private theorem isOpen_range_inr :
    IsOpen (range (UltrafilterClosedExtension.inr : ℕ → UltrafilterRudinDowker)) := by
  right
  refine ⟨?_, ?_⟩
  · have : UltrafilterClosedExtension.inl ⁻¹'
        range (UltrafilterClosedExtension.inr : ℕ → UltrafilterRudinDowker) = ∅ := by
      ext r; simp
    rw [this]; exact isOpen_empty
  · have : UltrafilterClosedExtension.inr ⁻¹'
        range (UltrafilterClosedExtension.inr : ℕ → UltrafilterRudinDowker) = univ := by
      ext n; simp
    rw [this]; exact Filter.univ_mem

/-- `UltrafilterRudinDowker` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace UltrafilterRudinDowker := by
  intro hhom
  obtain ⟨r₀, hr₀⟩ := exists_nonisolated_rudin
  obtain ⟨e, he⟩ := hhom.out (.inr 0) (.inl r₀)
  apply not_countable_open_nbhd_of_nonisolated hr₀
  exact ⟨e '' range UltrafilterClosedExtension.inr,
    e.isOpenMap _ isOpen_range_inr, he ▸ ⟨.inr 0, ⟨0, rfl⟩, rfl⟩,
    (countable_range _).image e⟩

/-- `UltrafilterRudinDowker` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace UltrafilterRudinDowker := by
  intro hcdh
  obtain ⟨r₀, hr₀⟩ := exists_nonisolated_rudin
  let D₁ : Set UltrafilterRudinDowker := range UltrafilterClosedExtension.inr
  let D₂ : Set UltrafilterRudinDowker := insert (.inl r₀) D₁
  have hD₁cnt : D₁.Countable := countable_range _
  have hD₂cnt : D₂.Countable := hD₁cnt.insert _
  have hD₁dense : Dense D₁ := by
    rw [dense_iff_inter_open]
    rintro U (rfl | ⟨_, hUF⟩) hUne
    · exact (not_nonempty_empty hUne).elim
    · obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hUF
      exact ⟨.inr n, hn, n, rfl⟩
  have hD₂dense : Dense D₂ := hD₁dense.mono (subset_insert _ _)
  obtain ⟨e, he⟩ := hcdh.out D₁ D₂ hD₁cnt hD₁dense hD₂cnt hD₂dense
  have hmem : UltrafilterClosedExtension.inl r₀ ∈ e '' D₁ := he.symm ▸ mem_insert _ _
  obtain ⟨x, hxD₁, hxe⟩ := hmem
  apply not_countable_open_nbhd_of_nonisolated hr₀
  exact ⟨e '' D₁, e.isOpenMap _ isOpen_range_inr, hxe ▸ ⟨x, hxD₁, rfl⟩, hD₁cnt.image e⟩

end UltrafilterRudinDowker

/-! ### Part 4: `UltrafilterDoubledRudinRationals` -/

namespace T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals

open UltrafilterDoubleSpace

/-- `UltrafilterDoubledRudinRationals` is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology UltrafilterDoubledRudinRationals := by
  intro hfc
  obtain ⟨U, hUbasis⟩ :=
    exists_antitone_basis (𝓝 (UltrafilterDoubleSpace.nat 0 : UltrafilterDoubledRudinRationals))
  have hmem (k : ℕ) :
      {n : ℕ | UltrafilterDoubleSpace.nat n ∈ U k} ∈ (hyperfilter ℕ : Filter ℕ) := by
    obtain ⟨V, hVU, hVo, h0V⟩ := mem_nhds_iff.mp (hUbasis.mem k)
    exact Filter.mem_of_superset (nat_preimage_mem_of_isOpen hVo h0V) fun n hn ↦ hVU hn
  obtain ⟨T, hTmem, hTmiss⟩ :=
    exists_hyperfilter_avoiding_seq U hUbasis.antitone UltrafilterDoubleSpace.nat hmem
  let W : Set UltrafilterDoubledRudinRationals := UltrafilterDoubleSpace.nat '' (T ∪ {0})
  have hWo : IsOpen W := by
    rw [UltrafilterDoubleSpace.isOpen_iff]
    refine ⟨Or.inl ?_, ?_, fun _ ⟨_, _, h⟩ ↦ by cases h⟩
    · have : UltrafilterDoubleSpace.nat ⁻¹' W = T ∪ {0} :=
        preimage_image_eq _ (fun _ _ h ↦ by cases h; rfl)
      rw [this]; exact Filter.mem_of_superset hTmem subset_union_left
    · have : UltrafilterDoubleSpace.base ⁻¹' W = ∅ := by
        ext p; simp only [mem_preimage, W, mem_image, mem_empty_iff_false, iff_false]
        rintro ⟨_, _, h⟩; cases h
      rw [this]; exact isOpen_empty
  obtain ⟨k, hksub⟩ := hUbasis.mem_iff.mp (hWo.mem_nhds ⟨0, Or.inr rfl, rfl⟩)
  obtain ⟨n, hn0, hnT, hnU⟩ := hTmiss k
  rcases hksub hnU with ⟨m, hmT | hm0, hmeq⟩
  · have hnm : m = n := by cases hmeq; rfl
    exact hnT (hnm ▸ hmT)
  · have hnm : m = n := by cases hmeq; rfl
    exact hn0 (hnm ▸ hm0)

/-- `UltrafilterDoubledRudinRationals` is not separable (`RudinDowker.Space × ℚ` embeds as an
open subspace, and every countable subset of the `T₁` P-space `RudinDowker.Space` is closed). -/
theorem not_separableSpace : ¬SeparableSpace UltrafilterDoubledRudinRationals := by
  intro ⟨⟨D, hDcnt, hDdense⟩⟩
  let C : Set RudinDowker.Space :=
    Prod.fst '' (UltrafilterDoubleSpace.base ⁻¹' D)
  have hCcnt : C.Countable :=
    (hDcnt.preimage (fun _ _ h ↦ by cases h; rfl)).image Prod.fst
  have hCclosed : IsClosed C := UltrafilterRudinDowker.isClosed_of_countable_rudin hCcnt
  have hCdense : Dense C := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨r, hrU⟩
    have hV : IsOpen (UltrafilterDoubleSpace.base '' (U ×ˢ (univ : Set ℚ))) :=
      UltrafilterDoubleSpace.isOpenEmbedding_base.isOpenMap _ (hUo.prod isOpen_univ)
    obtain ⟨d, hdD, ⟨⟨r', q'⟩, ⟨hr'U, _⟩, rfl⟩⟩ :=
      hDdense.exists_mem_open hV ⟨.base (r, 0), ⟨(r, 0), ⟨hrU, trivial⟩, rfl⟩⟩
    exact ⟨r', hr'U, (r', q'), hdD, rfl⟩
  have hCuniv : C = univ := by
    rw [← hCclosed.closure_eq, hCdense.closure_eq]
  have : Countable RudinDowker.Space := countable_univ_iff.mp (hCuniv ▸ hCcnt)
  exact UltrafilterRudinDowker.rudin_not_countable this

/-- `UltrafilterDoubledRudinRationals` is not Lindelöf (`range (dup (·, 0))` is an uncountable
closed discrete subset). -/
theorem not_lindelofSpace : ¬LindelofSpace UltrafilterDoubledRudinRationals := by
  intro hlind
  let c (r : RudinDowker.Space) : UltrafilterDoubledRudinRationals :=
    UltrafilterDoubleSpace.dup (r, 0)
  let A : Set UltrafilterDoubledRudinRationals := range c
  have hAclosed : IsClosed A := by
    rw [← isOpen_compl_iff, UltrafilterDoubleSpace.isOpen_iff]
    refine ⟨Or.inl ?_, ?_, fun u _ ↦ ?_⟩
    · have : UltrafilterDoubleSpace.nat ⁻¹' Aᶜ = univ := by
        ext n; simp only [mem_preimage, mem_compl_iff, A, mem_range, mem_univ, iff_true]
        rintro ⟨r, hr⟩; cases hr
      rw [this]; exact Filter.univ_mem
    · have : UltrafilterDoubleSpace.base ⁻¹' Aᶜ = univ := by
        ext p; simp only [mem_preimage, mem_compl_iff, A, mem_range, mem_univ, iff_true]
        rintro ⟨r, hr⟩; cases hr
      rw [this]; exact isOpen_univ
    · refine ⟨?_, univ, isOpen_univ, trivial, fun v _ ↦ by
        rintro ⟨r, hr⟩; cases hr⟩
      have : UltrafilterDoubleSpace.nat ⁻¹' Aᶜ = univ := by
        ext n; simp only [mem_preimage, mem_compl_iff, A, mem_range, mem_univ, iff_true]
        rintro ⟨r, hr⟩; cases hr
      rw [this]; exact Filter.univ_mem
  let U (r : RudinDowker.Space) : Set UltrafilterDoubledRudinRationals :=
    {c r} ∪ range UltrafilterDoubleSpace.nat ∪ range UltrafilterDoubleSpace.base
  have hUo (r : RudinDowker.Space) : IsOpen (U r) := by
    rw [UltrafilterDoubleSpace.isOpen_iff]
    refine ⟨Or.inl ?_, ?_, fun u _ ↦ ?_⟩
    · have : UltrafilterDoubleSpace.nat ⁻¹' U r = univ := by ext n; simp [U]
      rw [this]; exact Filter.univ_mem
    · have : UltrafilterDoubleSpace.base ⁻¹' U r = univ := by ext p; simp [U]
      rw [this]; exact isOpen_univ
    · refine ⟨?_, univ, isOpen_univ, trivial, fun v _ ↦ Or.inr ⟨v, rfl⟩⟩
      have : UltrafilterDoubleSpace.nat ⁻¹' U r = univ := by ext n; simp [U]
      rw [this]; exact Filter.univ_mem
  have hcov : A ⊆ ⋃ r, U r := by
    rintro _ ⟨r, rfl⟩; exact mem_iUnion.mpr ⟨r, Or.inl (Or.inl rfl)⟩
  obtain ⟨t, htcnt, htcov⟩ := hAclosed.isLindelof.elim_countable_subcover U hUo hcov
  have hsurj : ∀ r : RudinDowker.Space, r ∈ t := by
    intro r
    obtain ⟨r', hr't, hmem⟩ := mem_iUnion₂.mp (htcov ⟨r, rfl⟩)
    rcases hmem with (heq | ⟨_, h⟩) | ⟨_, h⟩
    · have hrr' : r = r' := by
        have hpair : (r, (0 : ℚ)) = (r', (0 : ℚ)) := by cases heq; rfl
        exact congrArg Prod.fst hpair
      exact hrr' ▸ hr't
    · cases h
    · cases h
  have : Countable t := htcnt.to_subtype
  have hcnt : Countable RudinDowker.Space :=
    Function.Injective.countable (f := fun r ↦ (⟨r, hsurj r⟩ : t))
      fun _ _ h ↦ congrArg Subtype.val h
  exact UltrafilterRudinDowker.rudin_not_countable hcnt

/-- `UltrafilterDoubledRudinRationals` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace UltrafilterDoubledRudinRationals := by
  intro hb
  let : T1Space UltrafilterDoubledRudinRationals := t1Space
  have hopen_nat : IsOpen (range (UltrafilterDoubleSpace.nat :
      ℕ → UltrafilterDoubledRudinRationals)) := by
    rw [UltrafilterDoubleSpace.isOpen_iff]
    refine ⟨Or.inl ?_, ?_, fun _ ⟨_, h⟩ ↦ by cases h⟩
    · have : UltrafilterDoubleSpace.nat ⁻¹'
          range (UltrafilterDoubleSpace.nat : ℕ → UltrafilterDoubledRudinRationals) = univ := by
        ext n; simp
      rw [this]; exact Filter.univ_mem
    · have : UltrafilterDoubleSpace.base ⁻¹'
          range (UltrafilterDoubleSpace.nat : ℕ → UltrafilterDoubledRudinRationals) = ∅ := by
        ext p; simp
      rw [this]; exact isOpen_empty
  have hopen (m : ℕ) : IsOpen ({UltrafilterDoubleSpace.nat m}ᶜ :
      Set UltrafilterDoubledRudinRationals) := isClosed_singleton.isOpen_compl
  have hdense (m : ℕ) : Dense ({UltrafilterDoubleSpace.nat m}ᶜ :
      Set UltrafilterDoubledRudinRationals) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    by_cases hx : x = UltrafilterDoubleSpace.nat m
    · subst hx
      have hUmem := nat_preimage_mem_of_isOpen hUo hxU
      have hne : ({m}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
      obtain ⟨k, hkU, hkm⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUmem hne)
      exact ⟨.nat k, hkU, fun h ↦ hkm (by cases h; rfl)⟩
    · exact ⟨x, hxU, hx⟩
  have hbd := hb.baire_property
    (fun m : ℕ ↦ ({UltrafilterDoubleSpace.nat m}ᶜ : Set UltrafilterDoubledRudinRationals))
    hopen hdense
  obtain ⟨x, hxinter, hxnat⟩ := hbd.exists_mem_open hopen_nat ⟨.nat 0, 0, rfl⟩
  obtain ⟨m, rfl⟩ := hxnat
  exact (mem_iInter.mp hxinter m) rfl

/-- `UltrafilterDoubledRudinRationals` has a countable dispersion set (`range nat`). -/
theorem hasCountableDispersionSet : HasCountableDispersionSet UltrafilterDoubledRudinRationals :=
  ⟨range UltrafilterDoubleSpace.nat, countable_range _,
    UltrafilterDoubleSpace.isTotallyDisconnected_compl_range_nat⟩

/-- `UltrafilterDoubledRudinRationals` is not homogeneous (`base` points have Hausdorff open
neighbourhoods, whereas `nat 0` does not). -/
theorem not_homogeneousSpace : ¬HomogeneousSpace UltrafilterDoubledRudinRationals := by
  intro hhom
  obtain ⟨e, he⟩ := hhom.out (.base (RudinDowker.constantOmegaOne, 0)) (.nat 0)
  let U : Set UltrafilterDoubledRudinRationals := range UltrafilterDoubleSpace.base
  have hUo : IsOpen U := UltrafilterDoubleSpace.isOpenEmbedding_base.isOpen_range
  have hT2U : T2Space U :=
    T2Space.of_injective_continuous
      UltrafilterDoubleSpace.isOpenEmbedding_base.isEmbedding.toHomeomorph.symm.injective
      UltrafilterDoubleSpace.isOpenEmbedding_base.isEmbedding.toHomeomorph.symm.continuous
  have hV : IsOpen (e '' U) := e.isOpenMap U hUo
  have h0V : UltrafilterDoubleSpace.nat 0 ∈ e '' U :=
    he ▸ ⟨_, ⟨(RudinDowker.constantOmegaOne, 0), rfl⟩, rfl⟩
  have hT2V : T2Space (e '' U : Set UltrafilterDoubledRudinRationals) := by
    let : T2Space U := hT2U
    let f : (e '' U : Set _) → U := fun y ↦ ⟨e.symm y.val, by
      obtain ⟨x, hxU, hxe⟩ := y.property; simpa [← hxe] using hxU⟩
    exact T2Space.of_injective_continuous (f := f)
      (fun a b hab ↦ Subtype.ext (e.symm.injective (congrArg Subtype.val hab)))
      ((e.symm.continuous.comp continuous_subtypeVal).subtype_mk _)
  have hUmem := nat_preimage_mem_of_isOpen hV h0V
  have hne : ({0}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
    hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
  obtain ⟨m, hmV, hm0⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUmem hne)
  obtain ⟨V₁, V₂, hV₁o, hV₂o, h0V₁, hmV₂, hdisj⟩ :=
    @t2_separation _ _ hT2V ⟨.nat 0, h0V⟩ ⟨.nat m, hmV⟩
      (fun h ↦ hm0 (by
        have h' : (0 : ℕ) = m := by have := congrArg Subtype.val h; cases this; rfl
        exact h'.symm))
  obtain ⟨W₁, hW₁o, rfl⟩ := isOpen_induced_iff.mp hV₁o
  obtain ⟨W₂, hW₂o, rfl⟩ := isOpen_induced_iff.mp hV₂o
  have h1 := nat_preimage_mem_of_isOpen (hV.inter hW₁o) ⟨h0V, h0V₁⟩
  have h2 := nat_preimage_mem_of_isOpen (hV.inter hW₂o) ⟨hmV, hmV₂⟩
  obtain ⟨k, ⟨hkV, hkW₁⟩, ⟨_, hkW₂⟩⟩ := Filter.nonempty_of_mem (Filter.inter_mem h1 h2)
  exact disjoint_left.mp hdisj
    (show (⟨.nat k, hkV⟩ : (e '' U : Set _)) ∈ Subtype.val ⁻¹' W₁ from hkW₁) hkW₂

end T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.NonRealcompactMeasurable
section _Consolidated_005

/-!
# Non-realcompact paracompact spaces and measurable cardinals

A paracompact Hausdorff space whose cardinality lies below every measurable cardinal is
realcompact, and a discrete space is realcompact only if its cardinality lies below every
measurable cardinal. So a class of paracompact Hausdorff spaces that contains every discrete
space has a member that is not realcompact exactly when some set carries a countably complete
ultrafilter that is not principal, that is, exactly when a measurable cardinal exists.

This applies to the metrizable spaces, the completely metrizable spaces, the fully normal `T₁`
spaces and the CW-complexes.

## Main results

* `exists_not_realcompactSpace_iff_exists_not_belowMeasurable`: the general criterion.
* `exists_metrizableSpace_not_realcompactSpace_iff`,
  `exists_isCompletelyMetrizableSpace_not_realcompactSpace_iff`,
  `exists_fullyNormalSpace_not_realcompactSpace_iff`,
  `exists_cwComplexSpace_not_realcompactSpace_iff`: the four classes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

universe u

namespace TopologyByExample

/-- A class of paracompact Hausdorff spaces containing every discrete space has a member that is
not realcompact exactly when some set carries a countably complete ultrafilter that is not
principal. -/
theorem exists_not_realcompactSpace_iff_exists_not_belowMeasurable
    (P : ∀ (X : Type u) [TopologicalSpace X], Prop)
    (hdisc : ∀ (X : Type u) [TopologicalSpace X] [DiscreteTopology X], P X)
    (hpara : ∀ (X : Type u) [TopologicalSpace X], P X → T2Space X ∧ ParacompactSpace X) :
    (∃ (X : Type u) (_ : TopologicalSpace X), P X ∧ ¬RealcompactSpace X) ↔
      ∃ A : Type u, ¬BelowMeasurable A := by
  constructor
  · rintro ⟨X, _, hP, hX⟩
    obtain ⟨_, _⟩ := hpara X hP
    exact ⟨X, fun hB ↦ hX (realcompactSpace_of_paracompact_of_belowMeasurable hB)⟩
  · rintro ⟨A, hA⟩
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact ⟨A, ⊥, hdisc A, fun h ↦ hA (realcompactSpace_iff_belowMeasurable_of_discrete.1 h)⟩

/-- A metrizable space that is not realcompact exists exactly when a measurable cardinal does. -/
theorem exists_metrizableSpace_not_realcompactSpace_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), MetrizableSpace X ∧ ¬RealcompactSpace X) ↔
      ∃ A : Type u, ¬BelowMeasurable A :=
  exists_not_realcompactSpace_iff_exists_not_belowMeasurable (fun X _ ↦ MetrizableSpace X)
    (fun _ _ _ ↦ inferInstance) fun X _ _ ↦ by
      let := metrizableSpaceMetric X
      exact ⟨inferInstance, inferInstance⟩

/-- A completely metrizable space that is not realcompact exists exactly when a measurable
cardinal does. -/
theorem exists_isCompletelyMetrizableSpace_not_realcompactSpace_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X),
      IsCompletelyMetrizableSpace X ∧ ¬RealcompactSpace X) ↔ ∃ A : Type u, ¬BelowMeasurable A :=
  exists_not_realcompactSpace_iff_exists_not_belowMeasurable
    (fun X _ ↦ IsCompletelyMetrizableSpace X)
    (fun _ _ _ ↦ inferInstance) fun X _ _ ↦ by
      let := upgradeIsCompletelyMetrizable X
      exact ⟨inferInstance, inferInstance⟩

/-- A fully normal `T₁` space that is not realcompact exists exactly when a measurable cardinal
does. -/
theorem exists_fullyNormalSpace_not_realcompactSpace_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X),
      (FullyT4Space X ∧ T1Space X) ∧ ¬RealcompactSpace X) ↔ ∃ A : Type u, ¬BelowMeasurable A :=
  exists_not_realcompactSpace_iff_exists_not_belowMeasurable
    (fun X _ ↦ FullyT4Space X ∧ T1Space X)
    (fun _ _ _ ↦ ⟨inferInstance, inferInstance⟩) fun _ _ ⟨_, _⟩ ↦
      ⟨inferInstance, FullyT4Space.paracompactSpace⟩

/-- A CW-complex that is not realcompact exists exactly when a measurable cardinal does. -/
theorem exists_cwComplexSpace_not_realcompactSpace_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), CWComplexSpace X ∧ ¬RealcompactSpace X) ↔
      ∃ A : Type u, ¬BelowMeasurable A :=
  exists_not_realcompactSpace_iff_exists_not_belowMeasurable (fun X _ ↦ CWComplexSpace X)
    (fun _ _ _ ↦ CWComplexes.discrete_cwComplexSpace) fun _ _ _ ↦
      ⟨CWComplexes.cw_t2, CWComplexes.cw_paracompact⟩

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.RealcompactFibres
section _Consolidated_006

/-!
# Hereditary realcompactness and countable fibres

A continuous countable-to-one map into a realcompact metrizable space gives a
point over the image limit of each real-convergent ultrafilter. Separating
each candidate point from the ultrafilter at once in a countable product
forces one of them to be a limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

universe u

variable {X : Type*} [TopologicalSpace X]

/-- The cardinal bound passes to all subspaces, so the paracompactness criterion
can be applied separately on each of them. -/
theorem hereditaryRealcompact_of_paracompact_below [h : HereditarilyParacompactSpace X]
    [T2Space X] [hs : BelowMeasurable X] : HereditarilyRealcompactSpace X := by
  constructor
  intro A
  have := h.out A
  exact realcompactSpace_of_paracompact_of_belowMeasurable
    (BelowMeasurable.of_injective Subtype.val_injective hs)

/-- The discrete double power set of the reals is smaller than any measurable cardinal. -/
theorem SizeTwoGapResolutions.discrete_below :
    BelowMeasurable SizeTwoGapResolutions.DiscreteSuperContinuum := by
  apply BelowMeasurable.double_power
  rw [Cardinal.mk_congr (WithTopology.equiv SizeTwoGapResolutions.SuperContinuum ⊥)]
  change Cardinal.mk (Set (Set ℝ)) = _
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]

/-- A discrete set of measurable size embeds in an Eberlein compact space. -/
theorem BelowMeasurable.exists_eberlein_not_hereditary
    (h : ∃ A : Type u, MeasurableSize A) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), EberleinCompactSpace Y ∧
      ¬HereditarilyRealcompactSpace Y := by
  obtain ⟨A, t, hd, hn⟩ := exists_discrete_iff.mpr h
  refine ⟨OnePoint A, inferInstance, CompactHausdorff.fort_eberleinCompact, fun hY ↦ ?_⟩
  have : RealcompactSpace A := realcompact_of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding
  exact hn belowMeasurable_of_discrete_of_realcompact

variable {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y] [RealcompactSpace Y]
  [CompletelyRegularSpace X] [T0Space X]

private theorem realcompact_of_countable_fibres {f : X → Y} (hc : Continuous f)
    (hf : ∀ y, (f ⁻¹' {y}).Countable) : RealcompactSpace X := by
  classical
  have : T35Space X := ⟨⟩
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  obtain ⟨y, hy⟩ := hF.exists_tendsto_of_realcompactSpace hc
  let D := f ⁻¹' {y}
  have : Countable D := (hf y).to_subtype
  by_contra! hn
  have sep (x : D) : ∃ g : C(X, ℝ), g x.val = 0 ∧ Tendsto g (F : Filter X) (𝓝 1) := by
    have h := hn x.val
    rw [le_nhds_iff] at h
    push Not at h
    obtain ⟨U, hx, ho, hu⟩ := h
    obtain ⟨g, hg, hz, hone⟩ := CompletelyRegularSpace.completely_regular_isOpen x.val U ho hx
    refine ⟨⟨fun z ↦ (g z : ℝ), continuous_subtypeVal.comp hg⟩,
      congrArg Subtype.val hz, tendsto_const_nhds.congr' ?_⟩
    filter_upwards [Ultrafilter.compl_mem_iff_notMem.mpr hu] with z h
    exact (congrArg Subtype.val (hone h)).symm
  choose g hg ht using sep
  let G : X → Y × (D → ℝ) := fun x ↦ (f x, fun d ↦ g d x)
  have cg : Continuous G := hc.prodMk (continuous_pi fun d ↦ (g d).continuous)
  have tg : Tendsto G (F : Filter X) (𝓝 (y, fun _ ↦ 1)) :=
    hy.prodMk_nhds (tendsto_pi_nhds.mpr ht)
  obtain ⟨z, he⟩ := hF.mem_range_of_tendsto cg tg
  let d : D := ⟨z, congrArg Prod.fst he⟩
  exact zero_ne_one ((hg d).symm.trans (congrFun (congrArg Prod.snd he) d))

/-- Every subspace has the same countable-fibre property. -/
theorem hereditaryRealcompact_of_countable_fibres {f : X → Y} (hc : Continuous f)
    (hf : ∀ y, (f ⁻¹' {y}).Countable) : HereditarilyRealcompactSpace X := by
  constructor
  intro S
  exact realcompact_of_countable_fibres (hc.comp continuous_subtypeVal)
    fun y ↦ (hf y).preimage Subtype.val_injective

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.ScaleRealExamples
section _Consolidated_007

/-!
# An actual real Hurewicz example in every finite power

The canonical real Cantor embedding transfers the bounding-scale construction
to a set of reals of exact cardinality b. Every finite power is Hurewicz, but
the space is not sigma compact and contains no nonempty perfect real subset.
All statements follow from the actual ZFC scale construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- The standard embedding of binary sequences into the real Cantor set. -/
def cantorReal (x : ℕ → Bool) : ℝ := (cantorSetHomeomorphNatToBool.symm x).val

/-- The standard real Cantor code is a topological embedding. -/
theorem isEmbedding_cantorReal : IsEmbedding cantorReal :=
  IsEmbedding.subtypeVal.comp cantorSetHomeomorphNatToBool.symm.isEmbedding

/-- The real copy of the scale with finite supports. -/
def realScaleSet (f : BoundingIndex → ℕ → ℕ) : Set ℝ := cantorReal '' withFiniteSupport f

/-- The real scale set has exactly b points. -/
theorem cardinal_realScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) :
    #(realScaleSet f) = boundingNumber :=
  (Cardinal.mk_image_eq isEmbedding_cantorReal.injective).trans
    (cardinal_withFiniteSupport f hf hi)

/-- Every finite power of the real scale set has the Hurewicz covering property. -/
theorem hurewicz_realScaleSet_finite_power (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) (n : ℕ) : Hurewicz (Fin n → realScaleSet f) := by
  let E : withFiniteSupport f ≃ₜ realScaleSet f :=
    isEmbedding_cantorReal.homeomorphImage _
  let : ZeroDimensionalSpace (withFiniteSupport f) :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  let : ZeroDimensionalSpace (realScaleSet f) :=
    zeroDimensionalSpace_of_isInducing E.symm.isInducing
  let EP := Homeomorph.piCongrRight (fun _ : Fin n ↦ E)
  apply hurewicz_of_continuous_images_bounded
  intro Ψ hΨ
  have h := finite_power_images_bounded f hf hi hu (Ψ ∘ EP) (hΨ.comp EP.continuous)
  rwa [EP.surjective.range_comp] at h

/-- The real scale set is not sigma compact. -/
theorem not_sigmaCompactSpace_realScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) : ¬SigmaCompactSpace (realScaleSet f) := by
  intro h
  let E : withFiniteSupport f ≃ₜ realScaleSet f :=
    isEmbedding_cantorReal.homeomorphImage _
  exact not_sigmaCompactSpace_scale f hf hi hu E.isClosedEmbedding.sigmaCompactSpace

/-- Compact real subsets of the scale set are countable. -/
theorem countable_compact_realScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) {K : Set ℝ} (hK : IsCompact K)
    (hKA : K ⊆ realScaleSet f) : K.Countable := by
  have hKr : K ⊆ range cantorReal := hKA.trans (image_subset_range _ _)
  have hp := isEmbedding_cantorReal.isInducing.isCompact_preimage' hK hKr
  have hsub : cantorReal ⁻¹' K ⊆ withFiniteSupport f := by
    intro x hx
    obtain ⟨y, hy, he⟩ := hKA hx
    exact isEmbedding_cantorReal.injective he ▸ hy
  have hc := (countable_compact_scale f hf hi hu hp hsub).image cantorReal
  rwa [image_preimage_eq_of_subset hKr] at hc

/-- The real scale set contains no nonempty perfect real subset. -/
theorem no_perfect_subset_realScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) {P : Set ℝ} (hP : Perfect P)
    (hPA : P ⊆ realScaleSet f) : P = ∅ := by
  by_contra hp
  have hPr : P ⊆ range cantorReal := hPA.trans (image_subset_range _ _)
  have hPc : IsCompact P := IsCompact.of_isClosed_subset
    (isCompact_range isEmbedding_cantorReal.continuous) hP.isClosed hPr
  have hc := countable_compact_realScaleSet f hf hi hu hPc hPA
  obtain ⟨e, heP, _, hei⟩ := hP.exists_nat_bool_injection (Set.ne_empty_iff_nonempty.mp hp)
  have hpre : e ⁻¹' P = Set.univ := Set.eq_univ_of_forall fun x ↦ heP (mem_range_self x)
  have hcount := hc.preimage hei
  rw [hpre, countable_univ_iff] at hcount
  exact not_countable_cantor hcount

/-- A ZFC real set of cardinality b is Hurewicz in every finite power but not sigma compact. -/
theorem exists_real_hurewicz_finite_powers_not_sigmaCompact :
    ∃ A : Set ℝ, #A = boundingNumber ∧ (∀ n : ℕ, Hurewicz (Fin n → A)) ∧
      ¬SigmaCompactSpace A ∧ ∀ P : Set ℝ, Perfect P → P ⊆ A → P = ∅ := by
  obtain ⟨f, hf, hi, hu⟩ := exists_bounding_scale
  exact ⟨realScaleSet f, cardinal_realScaleSet f hf hi,
    hurewicz_realScaleSet_finite_power f hf hi hu,
    not_sigmaCompactSpace_realScaleSet f hf hi hu,
    fun _ hP hPA ↦ no_perfect_subset_realScaleSet f hf hi hu hP hPA⟩

end TopologyByExample.ScaleSets

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.UltranormalAndRealcompact
section _Consolidated_008

/-!
# Values on recorded spaces, parcel V3: closed extensions

* A closed extension is submetacompact if and only if the base space is compact.
* A locally 1-Euclidean space has no isolated point.
* An ultranormal space is weakly infinite-dimensional.
* `ω₁` is ultranormal.
* An ultraconnected space is strongly collectionwise normal; a hereditarily connected space is
  hereditarily collectionwise normal.
* A `k_{ω,1}`-space is σ-compact.
* A completely regular submetrizable space of cardinality at most `2 ^ 𝔠` is hereditarily
  realcompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SatV3

variable {X : Type*} [TopologicalSpace X]

/-- A submetacompact closed extension is compact: each nonempty member of a refinement contains
the new point, so point-finiteness at the new point makes the refinement finite. -/
theorem compactSpace_of_submetacompact_closedExtension
    [h : SubmetacompactSpace (ClosedExtension X)] : CompactSpace (ClosedExtension X) := by
  refine ⟨isCompact_of_finite_subcover fun {ι} u hu hcov ↦ ?_⟩
  let U : Set (Set (ClosedExtension X)) := range u
  obtain ⟨V, hV, hVo⟩ := h.refineCover U (by rintro _ ⟨i, rfl⟩; exact hu i) (by
    rw [sUnion_range]; exact eq_univ_of_univ_subset hcov)
  obtain ⟨n, hn⟩ := hVo ClosedExtension.point
  have hfin : {v ∈ V n | v.Nonempty}.Finite := by
    refine hn.subset fun v ⟨hv, hne⟩ ↦ ⟨hv, ?_⟩
    exact ClosedExtension.point_mem_of_isOpen ((hV n).isOpen v hv) hne
  have hg : ∀ v ∈ V n, ∃ i, v ⊆ u i := fun v hv ↦ by
    obtain ⟨_, ⟨i, rfl⟩, hvi⟩ := (hV n).refines v hv
    exact ⟨i, hvi⟩
  classical
  have : Nonempty ι := by
    obtain ⟨i, _⟩ := mem_iUnion.1 (hcov (mem_univ (ClosedExtension.point : ClosedExtension X)))
    exact ⟨i⟩
  choose! g hg using hg
  refine ⟨hfin.toFinset.image g, fun x _ ↦ ?_⟩
  obtain ⟨v, hv, hxv⟩ := (hV n).cover ▸ mem_univ x
  have hmem : v ∈ hfin.toFinset := hfin.mem_toFinset.2 ⟨hv, ⟨x, hxv⟩⟩
  exact mem_iUnion₂.2 ⟨g v, Finset.mem_image_of_mem g hmem, hg v hv hxv⟩

/-- A closed extension is submetacompact if and only if the base space is compact. -/
theorem submetacompactSpace_iff :
    SubmetacompactSpace (ClosedExtension X) ↔ CompactSpace X := by
  constructor
  · intro _
    exact ClosedExtension.compactSpace_iff.1 (compactSpace_of_submetacompact_closedExtension)
  · intro _
    have : CompactSpace (ClosedExtension X) := ClosedExtension.compactSpace_iff.2 ‹_›
    exact submeta_of_metacompact

/-! ### Locally 1-Euclidean spaces have no isolated points -/

/-- A locally 1-Euclidean space has no isolated point: a chart would carry the isolated point to
an isolated point of an open subset of the real line. -/
theorem not_hasIsolatedPoint_of_charts (h : LocalModels.Charts X ℝ) : ¬HasIsolatedPoint X := by
  rintro ⟨x, hx⟩
  obtain ⟨e, he⟩ : ∃ e : OpenPartialHomeomorph X ℝ, x ∈ e.source := h.out x
  have hopen : IsOpen (e '' {x}) := e.isOpen_image_of_subset_source hx (by simpa using he)
  rw [image_singleton] at hopen
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hopen (e x) rfl
  have h1 : e x + ε / 2 ∈ ({e x} : Set ℝ) := hball (by
    rw [Metric.mem_ball, Real.dist_eq]
    rw [show e x + ε / 2 - e x = ε / 2 by ring, abs_of_pos (half_pos hε)]
    linarith)
  have := mem_singleton_iff.1 h1
  linarith

/-! ### Ultranormal spaces are weakly infinite-dimensional -/

/-- An ultranormal space is weakly infinite-dimensional: the empty set is a partition between any
two disjoint closed sets separated by a clopen set. -/
theorem weaklyInfiniteDimensional_of_ultranormal [h : UltranormalSpace X] :
    WeaklyInfiniteDimensionalSpace X := by
  refine ⟨fun A B hAB ↦ ?_⟩
  choose U hU hAU hBU using fun n ↦ h.out (A n) (B n) (hAB n).1 (hAB n).2.1 (hAB n).2.2
  refine ⟨fun _ ↦ ∅, fun n ↦ ⟨isClosed_empty, U n, (U n)ᶜ, (hU n).isOpen, (hU n).compl.isOpen,
    disjoint_compl_right, hAU n, hBU n, by simp⟩, iInter_const _⟩

/-! ### `ω₁` is ultranormal -/

/-- Two disjoint closed subsets of `ω₁` are not both unbounded. -/
theorem OmegaOne_bddAbove_of_disjoint {A B : Set OmegaOne} (hA : IsClosed A) (hB : IsClosed B)
    (hd : Disjoint A B) : BddAbove A ∨ BddAbove B := by
  by_contra hcon
  rw [not_or] at hcon
  obtain ⟨μ, hμ, hμAB⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove hcon.1 hcon.2
  have hl : ∃ l, l < μ := not_isMin_iff.1 hμ.not_isMin
  have key : ∀ C : Set OmegaOne, IsClosed C → (∀ β < μ, ∃ c ∈ C, β < c ∧ c < μ) → μ ∈ C := by
    intro C hC hcof
    by_contra hμC
    obtain ⟨l, hlμ, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hC.isOpen_compl.mem_nhds hμC) hl
    obtain ⟨c, hcC, hlc, hcμ⟩ := hcof l hlμ
    exact hsub ⟨hlc, hcμ.le⟩ hcC
  exact hd.le_bot ⟨key A hA fun β hβ ↦ (hμAB β hβ).1, key B hB fun β hβ ↦ (hμAB β hβ).2⟩

/-- In a zero-dimensional space a compact set and a disjoint closed set are separated by a clopen
set. -/
theorem exists_isClopen_of_isCompact {Y : Type*} [TopologicalSpace Y] [ZeroDimensionalSpace Y]
    {A B : Set Y} (hA : IsCompact A) (hB : IsClosed B) (hd : Disjoint A B) :
    ∃ U, IsClopen U ∧ A ⊆ U ∧ B ⊆ Uᶜ := by
  have hex : ∀ x ∈ A, ∃ V, IsClopen V ∧ x ∈ V ∧ V ⊆ Bᶜ := fun x hx ↦ by
    obtain ⟨V, hV, hxV, hVB⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
      (hd.le_compl_right hx) hB.isOpen_compl
    exact ⟨V, hV, hxV, hVB⟩
  choose! V hV hxV hVB using hex
  obtain ⟨t, htA, hcov⟩ := hA.elim_nhds_subcover V fun x hx ↦
    (hV x hx).isOpen.mem_nhds (hxV x hx)
  refine ⟨⋃ x ∈ t, V x, isClopen_biUnion_finset fun x hx ↦ hV x (htA x hx), hcov, ?_⟩
  intro b hb hbU
  obtain ⟨x, hx, hbx⟩ := mem_iUnion₂.1 hbU
  exact hVB x (htA x hx) hbx hb

/-- `ω₁` is ultranormal: of two disjoint closed sets one is bounded, hence compact, and a compact
set is separated from a disjoint closed set by a clopen set. -/
theorem omegaOne_ultranormalSpace : UltranormalSpace OmegaOne := by
  refine ⟨fun A B hA hB hd ↦ ?_⟩
  have hcomp : ∀ {C : Set OmegaOne}, IsClosed C → BddAbove C → IsCompact C := fun hC ⟨β, hβ⟩ ↦
    (OmegaOne.isCompact_Iic β).of_isClosed_subset hC fun c hc ↦ hβ hc
  rcases OmegaOne_bddAbove_of_disjoint hA hB hd with h | h
  · exact exists_isClopen_of_isCompact (hcomp hA h) hB hd
  · obtain ⟨U, hU, hBU, hAU⟩ := exists_isClopen_of_isCompact (hcomp hB h) hA hd.symm
    exact ⟨Uᶜ, hU.compl, hAU, by simpa using hBU⟩

/-! ### Ultraconnected spaces and collectionwise normality -/

/-- Any two nonempty closed subsets of an ultraconnected space meet. -/
theorem inter_nonempty_of_ultraconnected [UltraconnectedSpace X] {F G : Set X} (hF : IsClosed F)
    (hG : IsClosed G) (hFne : F.Nonempty) (hGne : G.Nonempty) : (F ∩ G).Nonempty := by
  obtain ⟨x, hx⟩ := hFne
  obtain ⟨y, hy⟩ := hGne
  obtain ⟨w, hwx, hwy⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
  exact ⟨w, closure_minimal (singleton_subset_iff.2 hx) hF hwx,
    closure_minimal (singleton_subset_iff.2 hy) hG hwy⟩

/-- An ultraconnected space is strongly collectionwise normal: every neighbourhood of the diagonal
is the whole square, since the open neighbourhood of a point in the closure of both `y` and `z`
contains both. -/
theorem stronglyCollectionwiseNormalSpace_of_ultraconnected [UltraconnectedSpace X] :
    StronglyCollectionwiseNormalSpace X := by
  refine ⟨fun R hR ↦ ⟨fun _ _ ↦ True, fun x ↦ ⟨univ, isOpen_univ, mem_univ _, by simp⟩, ?_⟩⟩
  intro y _ z _ _
  obtain ⟨w, hwy, hwz⟩ := UltraconnectedSpace.closure_inter_closure_nonempty y z
  obtain ⟨U, hU, hwU, hUR⟩ := hR w
  obtain ⟨y', hy'U, rfl⟩ := mem_closure_iff.1 hwy U hU hwU
  obtain ⟨z', hz'U, rfl⟩ := mem_closure_iff.1 hwz U hU hwU
  exact hUR _ hy'U _ hz'U

/-- An ultraconnected space is collectionwise normal: of a discrete family of closed sets at most
one member is nonempty. -/
theorem collectionwiseNormalSpace_of_ultraconnected [UltraconnectedSpace X] :
    CollectionwiseNormalSpace X := by
  classical
  refine ⟨fun S hS hD ↦ ⟨fun s ↦ if s.val.Nonempty then univ else ∅, fun s ↦ ?_, fun s ↦ ?_,
    fun s t hst ↦ ?_⟩⟩
  · dsimp only
    split_ifs
    exacts [isOpen_univ, isOpen_empty]
  · dsimp only
    split_ifs with h
    · exact subset_univ _
    · rw [not_nonempty_iff_eq_empty.1 h]
  · by_cases hs : s.val.Nonempty
    · by_cases ht : t.val.Nonempty
      · have hne := inter_nonempty_of_ultraconnected (hS _ s.property) (hS _ t.property) hs ht
        exact absurd (hD.pairwiseDisjoint hst) (Set.not_disjoint_iff_nonempty_inter.2 hne)
      · simp [ht]
    · simp [hs]

/-- A subspace of a hereditarily connected space is hereditarily connected. -/
theorem hereditarilyConnectedSpace_subtype [h : HereditarilyConnectedSpace X] (D : Set X) :
    HereditarilyConnectedSpace D :=
  ⟨fun _ ↦ Topology.IsInducing.subtypeVal.isPreconnected_image.1 (h.isPreconnected _)⟩

/-- A hereditarily connected space is hereditarily collectionwise normal: every subspace is
hereditarily connected, hence ultraconnected, hence collectionwise normal. -/
theorem hereditarilyCollectionwiseNormalSpace_of_hereditarilyConnected
    [HereditarilyConnectedSpace X] : HereditarilyCollectionwiseNormalSpace X := by
  refine ⟨fun D ↦ ?_⟩
  have := hereditarilyConnectedSpace_subtype D
  have : UltraconnectedSpace D := HereditarilyConnectedSpace.ultraconnectedSpace
  exact collectionwiseNormalSpace_of_ultraconnected

/-! ### `k_{ω,1}`-spaces are σ-compact -/

/-- A `k_{ω,1}`-space is σ-compact: its compact testing sequence covers the space. -/
theorem sigmaCompactSpace_of_kOmega (h : CompactTests.KOmega false X) : SigmaCompactSpace X := by
  obtain ⟨K, -, hk, -, hu, -⟩ := h.out
  exact ⟨⟨K, hk, hu⟩⟩

/-! ### Hereditary realcompactness of submetrizable spaces -/

/-- A subspace of a submetrizable space is submetrizable. -/
theorem submetrizableSpace_subtype [h : SubmetrizableSpace X] (D : Set X) :
    SubmetrizableSpace D := by
  have hle := h.exists_metrizable_le.choose_spec.1
  have hm := h.exists_metrizable_le.choose_spec.2
  have hle' : (instTopologicalSpaceSubtype : TopologicalSpace D) ≤
      h.exists_metrizable_le.choose.induced Subtype.val := induced_mono hle
  have hm' : @MetrizableSpace D (h.exists_metrizable_le.choose.induced Subtype.val) :=
    @Topology.IsEmbedding.metrizableSpace D X (h.exists_metrizable_le.choose.induced Subtype.val)
      h.exists_metrizable_le.choose hm Subtype.val
      (@Topology.IsEmbedding.mk D X (h.exists_metrizable_le.choose.induced Subtype.val)
        h.exists_metrizable_le.choose Subtype.val
        (@Topology.IsInducing.induced D X h.exists_metrizable_le.choose Subtype.val)
        Subtype.val_injective)
  exact ⟨⟨_, hle', hm'⟩⟩

/-- A completely regular submetrizable space of cardinality at most `2 ^ 𝔠` is hereditarily
realcompact: every subspace has the same three properties. -/
theorem hereditarilyRealcompactSpace_of_submetrizable [SubmetrizableSpace X]
    [CompletelyRegularSpace X] (hcard : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    HereditarilyRealcompactSpace X := by
  refine ⟨fun D ↦ ?_⟩
  have := submetrizableSpace_subtype (X := X) D
  exact realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
    ((Cardinal.mk_set_le D).trans hcard)

end TopologyByExample.SatV3

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.UniformConeSequentialLimits
section _Consolidated_009

/-!
# A contractible space with unique sequential limits that is not KC

The witness is the uniform-height cone over `[0, ω₁]` with its final point doubled. The cone is
contractible. A sequence with two limits has limits of the same height, by continuity of the
height; at positive height the cone is an open copy of the product of the base with `(0, 1]`, so
uniqueness of sequential limits passes from the base to the cone. The base embeds as a closed
subspace, so the cone is not KC because the base is not.

The declarations are in the namespace `TopologyByExample.UniformConeSequentialLimits`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UniformConeSequentialLimits

variable {X : Type*} [TopologicalSpace X]

/-- Uniqueness of sequential limits passes from a space to its uniform-height cone. -/
theorem uniqueSequentialLimitsSpace_uniformCone [UniqueSequentialLimitsSpace X] :
    UniqueSequentialLimitsSpace (UniformCone X) where
  eq_of_tendsto {u a b} ha hb := by
    classical
    have hh : UniformCone.height a = UniformCone.height b :=
      tendsto_nhds_unique ((UniformCone.continuous_height.tendsto a).comp ha)
        ((UniformCone.continuous_height.tendsto b).comp hb)
    rcases a with _ | ⟨y, t⟩
    · rcases b with _ | ⟨y', t'⟩
      · rfl
      · exfalso
        have : (0 : ℝ) = t'.val := hh
        exact t'.property.1.ne this
    · rcases b with _ | ⟨y', t'⟩
      · exfalso
        have : t.val = (0 : ℝ) := hh
        exact t.property.1.ne' this
      · have hemb := UniformCone.isOpenEmbedding_of (X := X)
        have hev : ∀ᶠ n in atTop, u n ∈ range (UniformCone.of : X × ConeHeight → UniformCone X) :=
          ha (hemb.isOpen_range.mem_nhds ⟨(y, t), rfl⟩)
        let v : ℕ → X × ConeHeight := fun n ↦
          if h : u n ∈ range (UniformCone.of : X × ConeHeight → UniformCone X) then h.choose
          else (y, t)
        have hv : (UniformCone.of ∘ v) =ᶠ[atTop] u := by
          filter_upwards [hev] with n hn
          simp only [Function.comp_apply, v, hn, ↓reduceDIte]
          exact hn.choose_spec
        have ha' : Tendsto v atTop (𝓝 (y, t)) :=
          (hemb.tendsto_nhds_iff (y := (y, t))).2 ((tendsto_congr' hv).2 ha)
        have hb' : Tendsto v atTop (𝓝 (y', t')) :=
          (hemb.tendsto_nhds_iff (y := (y', t'))).2 ((tendsto_congr' hv).2 hb)
        have hy : y = y' :=
          UniqueSequentialLimitsSpace.eq_of_tendsto (continuous_fst.tendsto _ |>.comp ha')
            (continuous_fst.tendsto _ |>.comp hb')
        have ht : t = t' := Subtype.ext hh
        subst hy ht
        rfl

/-- If a space is not KC, neither is its uniform-height cone, which contains it as a closed
subspace. -/
theorem not_kcSpace_uniformCone (h : ¬KCSpace X) : ¬KCSpace (UniformCone X) := by
  intro hc
  refine h ⟨fun K hK ↦ ?_⟩
  have hcl := hc.isClosed_of_isCompact _ (hK.image UniformCone.continuous_base)
  have := hcl.preimage UniformCone.continuous_base
  rwa [preimage_image_eq _ UniformCone.isEmbedding_base.injective] at this

end TopologyByExample.UniformConeSequentialLimits

end

end _Consolidated_009
