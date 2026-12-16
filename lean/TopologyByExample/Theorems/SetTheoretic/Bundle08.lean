/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
public import Mathlib.Topology.JacobsonSpace
public import TopologyByExample.Spaces.CompactHausdorff.Bundle04
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.General.Bundle14
public import TopologyByExample.Spaces.General.Bundle16
public import TopologyByExample.Spaces.RealAndMetric.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle05
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle03
public import TopologyByExample.Theorems.Polish.Bundle02
import all TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.Polish.Bundle07
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle05

/-!
# `TopologyByExample.Theorems.SetTheoretic.Bundle08`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CofinitePairs
section _Consolidated_001

/-!
# Permutations, covers and sizes of cofinite spaces

Keeping the complements of previous selections in the next open set makes the
complements pairwise disjoint. Each finite set then meets only finitely many of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.HasCofiniteTopology

variable {X : Type*} [TopologicalSpace X] [HasCofiniteTopology X]

/-- A pair of transpositions suffices to match two ordered pairs. -/
theorem stronglyTwo : StronglyTwoHomogeneousSpace X where
  out a b c d hab hcd := by
    classical
    let e := Equiv.swap a c
    have h : c ≠ e b := fun he ↦ hab (e.injective ((Equiv.swap_apply_left a c).trans he))
    refine ⟨homeomorph (e.trans (Equiv.swap (e b) d)), ?_, Equiv.swap_apply_left _ _⟩
    change Equiv.swap (e b) d (e a) = c
    rw [show e a = c from Equiv.swap_apply_left a c]
    exact Equiv.swap_apply_of_ne_of_ne h hcd

/-- Transposing points within an open set fixes its complement. -/
theorem stronglyLocal : StronglyLocallyHomogeneousSpace X where
  out _ W hW hx := by
    classical
    refine ⟨W, hW, hx, Subset.rfl, fun a ha b hb ↦ ?_⟩
    exact ⟨homeomorph (Equiv.swap a b), Equiv.swap_apply_left a b,
      fun z hz ↦ Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (h ▸ ha)) (fun h ↦ hz (h ▸ hb))⟩

open CoverGames

private theorem select_omega (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .omega (U n)) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ ∀ s : Set X, s.Finite → ∃ n, s ⊆ f n := by
  classical
  have he : Nonempty X := by
    by_contra! h
    obtain ⟨u, hu'⟩ := (hu 0).1
    exact (hu 0).2.2.1 (by intro eq; cases eq)
      ((Set.eq_univ_of_forall fun x ↦ isEmptyElim x : u = Set.univ) ▸ hu')
  obtain ⟨x⟩ := he
  have aux (n : ℕ) (t : {t : Set X // t.Finite}) :
      ∃ u ∈ U n, (insert x t.val ⊆ u) ∧ uᶜ.Finite := by
    obtain ⟨u, h, hs⟩ := (hu n).2.2.2 _ (t.property.insert x)
    exact ⟨u, h, hs, (out u).mp ((hu n).2.1 u h) ⟨x, hs (mem_insert _ _)⟩⟩
  choose g hg hs hf using aux
  let T : ℕ → {s : Set X // s.Finite} :=
    Nat.rec ⟨∅, finite_empty⟩ fun n t ↦ ⟨t.val ∪ (g n t)ᶜ, t.property.union (hf n t)⟩
  let f := fun n ↦ g n (T n)
  have hm : Monotone (fun n ↦ (T n).val) :=
    monotone_nat_of_le_succ fun _ ↦ subset_union_left
  refine ⟨f, fun n ↦ hg n _, fun s hfin ↦ ?_⟩
  by_contra! h
  choose p hp hn using fun n ↦ not_subset.mp (h n)
  have inj : Function.Injective p := by
    apply Function.Injective.of_lt_imp_ne
    intro m n hmn eq
    have hmem : p m ∈ (T (m+1)).val := Or.inr (hn m)
    exact hn n (hs n _ (Or.inr (eq ▸ hm hmn hmem)))
  exact hfin.not_infinite (Set.infinite_range_of_injective inj |>.mono (range_subset_iff.mpr hp))

/-- Cofinite spaces satisfy single selection for open ω-covers. -/
theorem omegaRothberger : Wins .omega .one .sequence X := by
  classical
  choose! f hf hcov using select_omega (X := X)
  refine ⟨fun U n ↦ {f U n}, ?_, ?_⟩
  · intro U V n h
    rw [show U = V from funext fun i ↦ h i trivial]
  · intro U h
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U h n), _, rfl⟩, fun s hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := hcov U h s hs
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

/-- The power set of the real line is larger than the continuum. -/
theorem continuum_le_power : 𝔠 ≤ #(Set ℝ) := by
  rw [mk_set, mk_real]
  exact (cantor _).le

/-- Its power set still has size at least continuum. -/
theorem continuum_le_doublePower : 𝔠 ≤ #(Set (Set ℝ)) := by
  rw [mk_set]
  exact continuum_le_power.trans (cantor _).le

/-- The cofinite power set of the real line has size two to the continuum. -/
theorem power_card : #(_root_.CofiniteTopology (Set ℝ)) = 2 ^ 𝔠 := by
  rw [← mk_congr (_root_.CofiniteTopology.of (X := Set ℝ)), mk_set, mk_real]

/-- The cofinite double power set of the real line is strictly larger. -/
theorem doublePower_card : ¬#(_root_.CofiniteTopology (Set (Set ℝ))) ≤ 2 ^ 𝔠 := by
  rw [← mk_congr (_root_.CofiniteTopology.of (X := Set (Set ℝ)))]
  exact SizeTwoGapResolutions.superContinuum_not_cardinalityAtMostTwoToContinuum

/-- The indiscrete power set of the reals is nontrivial. -/
theorem indiscrete_nontrivial : Nontrivial (WithTopology (Set ℝ) ⊤) :=
  (WithTopology.equiv (Set ℝ) ⊤).symm.injective.nontrivial

/-- The indiscrete power set of the real line has size two to the continuum. -/
theorem indiscrete_card : #(WithTopology (Set ℝ) ⊤) = 2 ^ 𝔠 := by
  rw [mk_congr (WithTopology.equiv (Set ℝ) ⊤), mk_set, mk_real]

end TopologyByExample.HasCofiniteTopology

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CoordinateCardinalities
section _Consolidated_002

/-!
# Cardinalities of spaces with real coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Cardinal Topology
namespace TopologyByExample.CoordinateCardinalities

private theorem plane : CardinalityContinuum (ℝ × ℝ) :=
  ExactCardinalityTransfers.prod mk_real mk_real

private theorem halfPlane : CardinalityContinuum {p : ℝ × ℝ // 0 ≤ p.2} := by
  apply le_antisymm
  · exact (mk_set_le {p : ℝ × ℝ | 0 ≤ p.2}).trans_eq plane
  · let f : ℝ → {p : ℝ × ℝ // 0 ≤ p.2} := fun x => ⟨(x, 0), le_rfl⟩
    have hf : Function.Injective f := fun x y h => congrArg (fun z => z.val.1) h
    simpa only [mk_real] using mk_le_of_injective hf

/-- The butterfly space has continuum cardinality. -/
theorem butterfly : CardinalityContinuum Butterfly := halfPlane

/-- The half-disc topology has continuum cardinality. -/
theorem halfDisc : CardinalityContinuum HalfDisc := halfPlane

/-- The Niemytzki plane has continuum cardinality. -/
theorem niemytzki : CardinalityContinuum Niemytzki := halfPlane

/-- The deleted-diameter topology has continuum cardinality. -/
theorem deletedDiameter : CardinalityContinuum DeletedDiameter := plane

/-- The deleted-radius topology has continuum cardinality. -/
theorem deletedRadius : CardinalityContinuum DeletedRadius := plane

/-- The everywhere doubled line has continuum cardinality. -/
theorem everywhereDoubled : CardinalityContinuum EverywhereDoubledLine := by
  change #(ℝ × Bool) = continuum
  exact ExactCardinalityTransfers.prod_left mk_real
    (by rw [mk_bool]; exact (natCast_le_aleph0 (n := 2)).trans aleph0_le_continuum)

/-- The circle has continuum cardinality. -/
theorem circle : CardinalityContinuum Circle := by
  unfold CardinalityContinuum
  rw [← mk_congr Circle.nonempty_onePoint_real_homeomorph.some.toEquiv]
  exact ExactCardinalityTransfers.option mk_real

/-- The two concentric circles have continuum cardinality. -/
theorem concentricCircles : CardinalityContinuum ConcentricCircles := by
  change #(Circle × Bool) = continuum
  exact ExactCardinalityTransfers.prod_left circle
    (by rw [mk_bool]; exact (natCast_le_aleph0 (n := 2)).trans aleph0_le_continuum)

/-- The rational-sequence topology has continuum cardinality. -/
theorem rationalSequence : CardinalityContinuum RationalSequence := mk_real

/-- The strong parallel line has continuum cardinality. -/
theorem strongParallelLine : CardinalityContinuum StrongParallelLine :=
  PowerCardinalities.doubleArrow

/-- The Alexandroff plank has continuum cardinality. -/
theorem alexandroffPlank : CardinalityContinuum AlexandroffPlank := by
  change #(OnePoint OmegaOne × Icc (-1 : ℝ) 1) = continuum
  rw [mk_prod, lift_id, lift_id, mk_Icc_real (by norm_num)]
  have h : #(OnePoint OmegaOne) ≤ continuum := by
    change #(Option OmegaOne) ≤ continuum
    rw [mk_option]
    exact (add_le_add omegaOne_cardinal_le_continuum
      (one_le_aleph0.trans aleph0_le_continuum)).trans_eq (add_eq_self aleph0_le_continuum)
  rw [mul_comm]
  exact mul_eq_left aleph0_le_continuum h (mk_ne_zero _)

/-- Mysior's original space has continuum cardinality. -/
theorem mysior : CardinalityContinuum Mysior := by
  let f : Mysior → Option (ℝ × ℝ)
    | .infty => none
    | .mk x y => some (x, y.val)
  have hf : Function.Injective f := by
    intro x y h
    cases x <;> cases y <;> simp_all [f]
  apply le_antisymm
  · exact (mk_le_of_injective hf).trans_eq (ExactCardinalityTransfers.option plane)
  · have hi : Function.Injective (fun x : ℝ => Mysior.mk x 0) := by
      intro x y h
      exact (Mysior.mk.inj h).1
    simpa only [mk_real] using mk_le_of_injective hi

/-- The Thomas plank has continuum cardinality. -/
theorem thomasPlank : CardinalityContinuum ThomasPlank := by
  have hc : CardinalityContinuum (OnePoint (WithDiscreteTopology ℝ) × OnePoint ℕ) := by
    have : Nonempty (OnePoint ℕ) := ⟨OnePoint.infty⟩
    apply ExactCardinalityTransfers.prod_left
      (ExactCardinalityTransfers.option discreteReals_cardinalityContinuum)
    change #(Option ℕ) ≤ continuum
    rw [mk_option, mk_nat, add_eq_left le_rfl one_le_aleph0]
    exact aleph0_le_continuum
  apply le_antisymm
  · exact (mk_set_le _).trans_eq hc
  · let f : WithDiscreteTopology ℝ → ThomasPlank := fun x => ThomasPlank.mkNat x 0
    have hf : Function.Injective f := by
      intro x y h
      exact OnePoint.coe_injective (congrArg (fun z : ThomasPlank => z.val.1) h)
    exact (show #(WithDiscreteTopology ℝ) = continuum from
      discreteReals_cardinalityContinuum) ▸ mk_le_of_injective hf

/-- The interlocking interval topology has continuum cardinality. -/
theorem interlockingInterval : CardinalityContinuum InterlockingInterval := by
  apply le_antisymm
  · exact (mk_set_le {x : ℝ | 0 < x ∧ ∀ n : ℤ, x ≠ n}).trans_eq mk_real
  · let f : Ioo (0 : ℝ) 1 → InterlockingInterval := fun x =>
      InterlockingInterval.mk x 0 (by simpa using x.property.1) (by simpa using x.property.2)
    have hf : Function.Injective f := by
      intro x y h
      exact Subtype.ext (congrArg InterlockingInterval.toReal h)
    simpa only [mk_Ioo_real zero_lt_one] using mk_le_of_injective hf

/-- The cone over the lexicographic square has continuum cardinality. -/
theorem coneLexicographicSquare : CardinalityContinuum ConeLexicographicSquare := by
  have : Nonempty (Iio (1 : unitInterval)) := ⟨⟨0, zero_lt_one⟩⟩
  exact ExactCardinalityTransfers.option (ExactCardinalityTransfers.prod_left
    CardinalityBoundCoverage.lexicographicSquare
    ((mk_set_le (Iio (1 : unitInterval))).trans_eq mk_unitInterval))

/-- The line with continuum many origins has continuum cardinality. -/
theorem lineContinuumOrigins : CardinalityContinuum (LineWithOrigins ℝ) := by
  apply le_antisymm
  · have h := mk_le_of_surjective (Quotient.mk_surjective (s := WithOrigins.setoid ℝ 0 ℝ))
    have he : #(Σ _ : ℝ, ℝ) = continuum := by
      rw [mk_congr (Equiv.sigmaEquivProd ℝ ℝ)]
      exact plane
    exact h.trans_eq he
  · simpa only [mk_real] using mk_le_of_injective
      (WithOrigins.chart_injective (X := ℝ) (p := 0) (I := ℝ) 0)

end TopologyByExample.CoordinateCardinalities

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.DiscreteKernels
section _Consolidated_003

/-!
# Closed discrete kernels for neighbourhood assignments

Finite Cantor–Bendixson rank allows selection from the last nonempty
derivative down. Symmetric neighbourhood tests instead allow selection
by transfinite recursion in order of increasing ball index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace VanDouwenDSpace

/-- A finite set of closed points suffices in a compact T₀ space. -/
theorem of_compact_t0 [CompactSpace X] [T0Space X] : VanDouwenDSpace X := by
  intro N hn
  let S := closedPoints X
  have ho : ∀ x : S, IsOpen (N x) := fun x ↦ (hn x).2
  have hc : univ ⊆ ⋃ x : S, N x := by
    let A : Set X := (⋃ x : S, N x)ᶜ
    have ha : IsClosed A := (isOpen_iUnion ho).isClosed_compl
    intro x _
    by_contra hx
    have : Nonempty A := ⟨⟨x, hx⟩⟩
    have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
    obtain ⟨p, hp⟩ := (hasClosedPoint_of_compactSpace_t0Space (X := A)).exists_isClosed
    have h : p.val ∈ S := by
      change IsClosed ({p.val} : Set X)
      simpa using ha.isClosedEmbedding_subtypeVal.isClosedMap _ hp
    exact p.property (mem_iUnion.mpr ⟨⟨p.val, h⟩, (hn _).1⟩)
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover (fun x : S ↦ N x.val) ho hc
  let D := Subtype.val '' (F : Set S)
  have hD : D ⊆ S := image_subset_iff.mpr fun x _ ↦ x.property
  have hdf : D.Finite := F.finite_toSet.image _
  have hdc : IsClosed D := by
    rw [← biUnion_of_singleton D]
    exact hdf.isClosed_biUnion fun x hx ↦ hD hx
  refine ⟨D, hdc, hdf.isDiscrete_of_subset_closedPoints hD, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨p, hp, hx⟩ := mem_iUnion₂.mp (hf (mem_univ x))
  exact mem_iUnion₂.mpr ⟨p.val, mem_image_of_mem _ hp, hx⟩

private theorem finish {N : X → Set X} (hn : ∀ x, x ∈ N x ∧ IsOpen (N x))
    {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D)
    (h : ∀ x, ¬ IsOpen ({x} : Set X) → x ∈ ⋃ y ∈ D, N y) :
    ∃ K : Set X, IsClosed K ∧ IsDiscrete K ∧ ⋃ y ∈ K, N y = univ := by
  let E := (⋃ y ∈ D, N y)ᶜ
  have he : IsClosed E := (isOpen_biUnion fun y _ ↦ (hn y).2).isClosed_compl
  have hf : IsDiscrete E := isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨{x}, by_contra fun g ↦ hx (h x g), inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  refine ⟨_, hc.union he, hd.union hf hc he, eq_univ_of_forall fun x ↦ ?_⟩
  by_cases hx : x ∈ E
  · exact mem_iUnion₂.mpr ⟨x, .inr hx, (hn x).1⟩
  obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (not_not.mp hx)
  exact mem_iUnion₂.mpr ⟨y, .inl hy, hm⟩

/-- A closed D-subspace containing all nonisolated points suffices. -/
theorem of_closed_subspace {A : Set X} (hc : IsClosed A)
    (hi : ∀ x ∉ A, IsOpen ({x} : Set X)) (h : VanDouwenDSpace A) : VanDouwenDSpace X := by
  intro N hn
  obtain ⟨D, hd, he, hu⟩ := h (fun a ↦ Subtype.val ⁻¹' N a) fun a ↦
    ⟨(hn a).1, (hn a).2.preimage continuous_subtypeVal⟩
  refine finish hn (hc.isClosedEmbedding_subtypeVal.isClosedMap _ hd)
    (he.image IsEmbedding.subtypeVal.isInducing) ?_
  intro x hx
  let a : A := ⟨x, by_contra fun h ↦ hx (hi x h)⟩
  obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (hu.symm ▸ mem_univ a)
  exact mem_iUnion₂.mpr ⟨y.val, mem_image_of_mem _ hy, hm⟩

/-- Work down from the first empty derivative. -/
theorem of_finite_rank [FiniteCantorBendixsonRankSpace X] : VanDouwenDSpace X := by
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  suffices ∀ (k : ℕ) (Y : Type _) [TopologicalSpace Y],
      cbDerivedSetIter k (univ : Set Y) = ∅ → VanDouwenDSpace Y from this n X hn
  intro k
  induction k with
  | zero =>
    intro Y _ h N _
    exact ⟨∅, isClosed_empty, subsingleton_empty.isDiscrete,
      by simpa using (show univ = (∅ : Set Y) from h).symm⟩
  | succ k ih =>
    intro Y _ h
    let D := cbDerivedSet (univ : Set Y)
    apply of_closed_subspace (A := D) isClosed_cbDerivedSet_univ
      (fun _ hx ↦ not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hx)
    apply ih D
    apply image_eq_empty (f := Subtype.val) |>.mp
    rw [cbDerivedSetIter_subtype_val, Subtype.coe_image_univ]
    exact (cbDerivedSetIter_succ_eq k univ).symm.trans h

/-- Nonisolated points of a door space cannot be separated by disjoint opens. -/
theorem of_door [DoorSpace X] : VanDouwenDSpace X := by
  intro N hn
  by_cases h : ∃ x : X, ¬ IsOpen ({x} : Set X)
  · obtain ⟨p, hp⟩ := h
    let D := {x | ¬ IsOpen ({x} : Set X) ∧ x ∉ N p}
    have hc (S : Set X) (hs : S ⊆ D) : IsClosed S := by
      rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
      · exact isClosed_empty
      exact (DoorSpace.out S).resolve_left fun ho ↦ DoorSpace.not_separated hp
        (hs hx).1 (hn p).2 ho (hn p).1 hx (disjoint_left.mpr fun _ ha hb ↦ (hs hb).2 ha)
    have hd : IsDiscrete D := isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S hs ↦
      ⟨S, hc S hs, inter_eq_self_of_subset_left hs⟩
    have he : IsClosed ({p} : Set X) := (DoorSpace.out _).resolve_left hp
    refine finish hn (he.union (hc D subset_rfl))
      (subsingleton_singleton.isDiscrete.union hd he (hc D subset_rfl)) ?_
    intro x hx
    by_cases hm : x ∈ N p
    · exact mem_iUnion₂.mpr ⟨p, .inl rfl, hm⟩
    exact mem_iUnion₂.mpr ⟨x, .inr ⟨hx, hm⟩, (hn x).1⟩
  exact finish hn isClosed_empty subsingleton_empty.isDiscrete fun x hx ↦ (h ⟨x, hx⟩).elim

/-- Process points by increasing index of a symmetric ball inside the assignment,
selecting each point still uncovered by its predecessors. -/
theorem of_symmetrizable [h : Develop.Symmetrizable X] : VanDouwenDSpace X := by
  classical
  have : T1Space X := Develop.t1
  obtain ⟨B, -, hs, ha, -, ho⟩ := h.out
  intro N hn
  choose m hm using fun x ↦ (ho _).mp (hn x).2 x (hn x).1
  obtain ⟨ord, hw⟩ := exists_wellFoundedLT X
  let f : X → ℕ ×ₗ X := fun x ↦ toLex (m x, x)
  have hf : Function.Injective f := fun _ _ he ↦ (Prod.mk.inj (toLex.injective he)).2
  let r (x y : X) := f x < f y
  have wf : WellFounded r := InvImage.wf f wellFounded_lt
  let D := {x | wf.fix (C := fun _ ↦ Prop)
    (fun z g ↦ ∀ w, ∀ h : r w z, g w h → z ∉ N w) x}
  have hd (x : X) : x ∈ D ↔ ∀ y, r y x → y ∈ D → x ∉ N y := by
    unfold D
    simp only [mem_ofPred_eq]
    rw [WellFounded.fix_eq]
  have cov (x : X) : {y ∈ D | x ∈ N y}.Nonempty := by
    by_contra e
    have h : x ∈ D := (hd x).mpr fun y _ hy hx ↦ e ⟨y, hy, hx⟩
    exact e ⟨x, h, (hn x).1⟩
  have closed (A : Set X) (hA : A ⊆ D) : IsClosed A := by
    rw [← isOpen_compl_iff, ho]
    intro x hx
    obtain ⟨y, ⟨hy, hxy⟩, hfirst⟩ := wf.has_min {y ∈ D | x ∈ N y} (cov x)
    have ht := (hn y).2.sdiff ((finite_singleton y).subset
      (inter_subset_left (s := {y}) (t := A))).isClosed
    obtain ⟨k, hk⟩ := (ho _).mp ht x ⟨hxy, fun h ↦ hx h.2⟩
    refine ⟨max k (m y), ?_⟩
    intro z hz hza
    have hz' := hk (ha x (le_max_left _ _) hz)
    rcases lt_trichotomy (f z) (f y) with hlt | heq | hgt
    · have hmz : m z ≤ m y := (Prod.Lex.lt_iff'.mp hlt).1
      have hball := ha z (hmz.trans (le_max_right k (m y))) (hs _ _ _ hz)
      exact hfirst z ⟨hA hza, hm z hball⟩ hlt
    · exact hz'.2 ⟨hf heq, hza⟩
    exact (hd z).mp (hA hza) y hgt hy hz'.1
  refine ⟨D, closed D subset_rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    (fun A hA ↦ ⟨A, closed A hA, inter_eq_self_of_subset_left hA⟩), eq_univ_of_forall ?_⟩
  intro x
  obtain ⟨y, hy, hx⟩ := cov x
  exact mem_iUnion₂.mpr ⟨y, hy, hx⟩

end VanDouwenDSpace

/-- Equal-radius pseudometric balls form a development as their radii decrease to zero. -/
theorem Develop.of_pseudometrizable [PseudoMetrizableSpace X] : Develop.Developable X := by
  let := pseudoMetrizableSpacePseudoMetric X
  refine ⟨fun n x ↦ Metric.ball x (1 / (n + 1 : ℝ)), fun n x ↦
    ⟨Metric.isOpen_ball, Metric.mem_ball_self (by positivity)⟩, ?_⟩
  intro x U hu
  obtain ⟨ε, hε, hs⟩ := Metric.mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  refine ⟨n, fun y hy z hz ↦ hs ?_⟩
  rw [Metric.mem_ball, dist_comm] at hy
  rw [Metric.mem_ball] at hz ⊢
  exact (dist_triangle _ y _).trans_lt (by linarith)

namespace DowkerAlephTwo

/-- Each closed discrete set in the walk space is countable, by splitting
it into integer levels and bounding each level separately. -/
theorem countableExtent_walkSpace :
    ∀ D : Set Pt, ¬ D.Countable → ∃ x, AccPt x (𝓟 D) := by
  apply countableExtent_iff.mpr
  intro D hc hd
  let A (j : ℤ) := {x ∈ D | x.z = j}
  have ha (j : ℤ) : (A j).Countable := by
    have hs : A j ⊆ D := fun _ h ↦ h.1
    have hcl := isClosed_of_subset_discrete_closed hs hd hc
    have hb : ¬ Big (A j) := by
      intro h
      obtain ⟨x, ⟨hx, hx'⟩, -⟩ := big_inter_z_lt hcl h j (Classical.arbitrary Omega2)
      exact (show x.z < j from hx').ne hx.2
    obtain ⟨β, hβ⟩ := exists_subset_Le_of_not_big hb
    exact ((isLindelof_le β).of_isClosed_subset hcl hβ).countable_of_isDiscrete (hd.mono hs)
  refine (countable_iUnion ha).mono ?_
  intro x hx
  exact mem_iUnion_of_mem x.z (show x ∈ A x.z from ⟨hx, rfl⟩)

/-- The Carvalho–Rodrigues space inherits countable extent as a closed subspace. -/
theorem countableExtent_core :
    ∀ D : Set core, ¬ D.Countable → ∃ x, AccPt x (𝓟 D) := by
  apply countableExtent_iff.mpr
  intro D hc hd
  have h := countableExtent_iff.mp countableExtent_walkSpace _
    (isClosed_image_core hc) (hd.image IsEmbedding.subtypeVal.isInducing)
  exact (mapsTo_image _ D).countable_of_injOn Subtype.val_injective.injOn h

end DowkerAlephTwo

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.MillerEndpointCodes
section _Consolidated_004

/-!
# Endpoint identifications in binary inverse-branch coding

Interior initial values determine every branch bit uniquely. At the upper
endpoint only the first bit is lost. At the lower endpoint the first true
bit identifies a level, after which the same upper-endpoint identification
occurs. These are the precise pairings used by the plane arches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.BucketHandle

open MillerCantor

/-- The left branch fixes the lower endpoint. -/
theorem leftBranch_zero : leftBranch 0 = 0 := by
  apply Subtype.ext
  norm_num [leftBranch]

/-- The right branch sends the lower endpoint to the upper endpoint. -/
theorem rightBranch_zero : rightBranch 0 = 1 := by
  apply Subtype.ext
  norm_num [rightBranch]

/-- After one prefixed bit, coding continues with the tail and the new initial coordinate. -/
theorem binaryCoordinate_prepend (b : Bool) (s : ℕ → Bool) (t : I) (n : ℕ) :
    binaryCoordinate (n + 1) (prepend b s, t) =
      binaryCoordinate n (s, if b then rightBranch t else leftBranch t) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change (if s n then rightBranch (binaryCoordinate (n + 1) (prepend b s, t))
      else leftBranch (binaryCoordinate (n + 1) (prepend b s, t))) = _
    rw [ih]
    rfl

/-- A zero prefix at initial value zero delays the remaining coordinates exactly. -/
theorem binaryCoordinate_zeroPrefix (n k : ℕ) (s : ℕ → Bool) :
    binaryCoordinate (n + k) (zeroPrefix n s, 0) = binaryCoordinate k (s, 0) := by
  induction n with
  | zero => simp [zeroPrefix]
  | succ n ih =>
    rw [zeroPrefix, show n + 1 + k = (n + k) + 1 by omega, binaryCoordinate_prepend]
    simpa only [Bool.false_eq_true, ite_false, leftBranch_zero] using ih

/-- All coordinates preceding the first nonzero branch stay at zero. -/
theorem binaryCoordinate_zeroPrefix_le {n k : ℕ} (s : ℕ → Bool) (hk : k ≤ n) :
    binaryCoordinate k (zeroPrefix n s, 0) = 0 := by
  induction n generalizing k with
  | zero =>
    have : k = 0 := by omega
    subst k
    rfl
  | succ n ih =>
    cases k with
    | zero => rfl
    | succ k =>
      rw [zeroPrefix, binaryCoordinate_prepend]
      simpa only [Bool.false_eq_true, ite_false, leftBranch_zero] using ih (by omega)

/-- A first true bit gives a run of zero coordinates. -/
theorem firstTrue_coordinates_zero {s : ℕ → Bool} {n : ℕ} (hn : FirstTrue s n)
    (k : ℕ) (hk : k ≤ n) : binaryCoordinate k (s, 0) = 0 := by
  conv_lhs => rw [hn.decomposition]
  exact binaryCoordinate_zeroPrefix_le _ hk

/-- After the first true bit, coding restarts from the upper endpoint. -/
theorem firstTrue_coordinates_after {s : ℕ → Bool} {n : ℕ} (hn : FirstTrue s n) (k : ℕ) :
    binaryCoordinate (n + 1 + k) (s, 0) =
      binaryCoordinate k ((fun j ↦ s (n + 1 + j)), 1) := by
  conv_lhs => rw [hn.decomposition]
  rw [show n + 1 + k = n + (k + 1) by omega, binaryCoordinate_zeroPrefix,
    binaryCoordinate_prepend]
  simp only [ite_true, rightBranch_zero]

/-- The coordinate after the first true bit is exactly one. -/
theorem firstTrue_coordinate_one {s : ℕ → Bool} {n : ℕ} (hn : FirstTrue s n) :
    binaryCoordinate (n + 1) (s, 0) = 1 := by
  simpa only [Nat.add_zero, binaryCoordinate] using firstTrue_coordinates_after hn 0

/-- The all-zero sequence codes the all-zero inverse-limit point. -/
theorem binaryCoordinate_zero_sequence (n : ℕ) :
    binaryCoordinate n ((fun _ ↦ false), 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simpa only [binaryCoordinate, Bool.false_eq_true, ite_false, ih] using leftBranch_zero

/-- Coding over an interior height is injective in its binary sequence. -/
theorem binaryCoding_injective_interior {s r : ℕ → Bool} {t : I}
    (ht : 0 < (t : ℝ) ∧ (t : ℝ) < 1) (he : binaryCoding (s, t) = binaryCoding (r, t)) : s = r := by
  funext n
  apply branch_tag_unique (binaryCoordinate_interior n s ht).2
    (binaryCoordinate_interior n r ht).2
  exact congrArg (fun x : Space ↦ x.val (n + 1)) he

/-- From initial height one, the first coordinate is the midpoint independently of the bit. -/
theorem binaryCoordinate_one_first (s : ℕ → Bool) : binaryCoordinate 1 (s, 1) = midpoint := by
  apply Subtype.ext
  cases hs : s 0 <;> norm_num [binaryCoordinate, hs, leftBranch, rightBranch, midpoint]

/-- All later coordinates starting from height one are interior. -/
theorem binaryCoordinate_one_interior (s : ℕ → Bool) (n : ℕ) :
    0 < (binaryCoordinate (n + 1) (s, 1) : ℝ) ∧
      (binaryCoordinate (n + 1) (s, 1) : ℝ) < 1 := by
  induction n with
  | zero => rw [binaryCoordinate_one_first]; norm_num [midpoint]
  | succ n ih => exact branch_interior (s (n + 1)) ih

/-- At height one, equality loses precisely the first bit. -/
theorem binaryCoding_one_eq_iff (s r : ℕ → Bool) :
    binaryCoding (s, 1) = binaryCoding (r, 1) ↔ ∀ n, s (n + 1) = r (n + 1) := by
  constructor
  · intro he n
    apply branch_tag_unique (binaryCoordinate_one_interior s n).2
      (binaryCoordinate_one_interior r n).2
    exact congrArg (fun x : Space ↦ x.val (n + 2)) he
  · intro h
    have he (n : ℕ) : binaryCoordinate (n + 1) (s, 1) = binaryCoordinate (n + 1) (r, 1) := by
      induction n with
      | zero => rw [binaryCoordinate_one_first, binaryCoordinate_one_first]
      | succ n ih =>
        change (if s (n + 1) then rightBranch (binaryCoordinate (n + 1) (s, 1))
          else leftBranch (binaryCoordinate (n + 1) (s, 1))) = _
        rw [h n, ih]
        rfl
    apply Subtype.ext
    funext n
    cases n with
    | zero => rfl
    | succ n => exact he n

/-- Equal lower-endpoint codes with first true bits have the same first-true index. -/
theorem firstTrue_eq_of_binaryCoding_zero_eq {s r : ℕ → Bool} {n m : ℕ}
    (hs : FirstTrue s n) (hr : FirstTrue r m)
    (he : binaryCoding (s, 0) = binaryCoding (r, 0)) : n = m := by
  rcases lt_trichotomy n m with h | h | h
  · have hh := congrArg (fun x : Space ↦ x.val (n + 1)) he
    change binaryCoordinate (n + 1) (s, 0) = binaryCoordinate (n + 1) (r, 0) at hh
    rw [firstTrue_coordinate_one hs, firstTrue_coordinates_zero hr _ (by omega)] at hh
    exact False.elim (one_ne_zero hh)
  · exact h
  · have hh := congrArg (fun x : Space ↦ x.val (m + 1)) he
    change binaryCoordinate (m + 1) (s, 0) = binaryCoordinate (m + 1) (r, 0) at hh
    rw [firstTrue_coordinate_one hr, firstTrue_coordinates_zero hs _ (by omega)] at hh
    exact False.elim (zero_ne_one hh)

/-- Equal codes at zero cannot pair a first-true sequence with the exceptional sequence. -/
theorem binaryCoding_zero_ne_exceptional {s : ℕ → Bool} {n : ℕ} (hs : FirstTrue s n) :
    binaryCoding (s, 0) ≠ binaryCoding ((fun _ ↦ false), 0) := by
  intro he
  have hh := congrArg (fun x : Space ↦ x.val (n + 1)) he
  change binaryCoordinate (n + 1) (s, 0) = binaryCoordinate (n + 1) ((fun _ ↦ false), 0) at hh
  rw [firstTrue_coordinate_one hs, binaryCoordinate_zero_sequence] at hh
  exact one_ne_zero hh

/-- Within one first-true level, zero-endpoint equality is the upper-endpoint tail pairing. -/
theorem binaryCoding_zero_eq_iff_tail {s r : ℕ → Bool} {n : ℕ}
    (hs : FirstTrue s n) (hr : FirstTrue r n) :
    binaryCoding (s, 0) = binaryCoding (r, 0) ↔
      binaryCoding ((fun k ↦ s (n + 1 + k)), 1) =
        binaryCoding ((fun k ↦ r (n + 1 + k)), 1) := by
  constructor
  · intro he
    apply Subtype.ext
    funext k
    change binaryCoordinate k ((fun j ↦ s (n + 1 + j)), 1) =
      binaryCoordinate k ((fun j ↦ r (n + 1 + j)), 1)
    have hh := congrArg (fun x : Space ↦ x.val (n + 1 + k)) he
    change binaryCoordinate (n + 1 + k) (s, 0) = binaryCoordinate (n + 1 + k) (r, 0) at hh
    simpa only [firstTrue_coordinates_after hs, firstTrue_coordinates_after hr] using hh
  · intro he
    apply Subtype.ext
    funext k
    by_cases hk : k ≤ n
    · exact (firstTrue_coordinates_zero hs k hk).trans (firstTrue_coordinates_zero hr k hk).symm
    · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (show n + 1 ≤ k by omega)
      change binaryCoordinate (n + 1 + j) (s, 0) = binaryCoordinate (n + 1 + j) (r, 0)
      rw [firstTrue_coordinates_after hs, firstTrue_coordinates_after hr]
      exact congrArg (fun x : Space ↦ x.val j) he

end TopologyByExample.BucketHandle

end
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.MillerReflections
section _Consolidated_005

/-!
# Cantor reflections are exactly the endpoint identifications

Changing the first binary branch bit reflects the horizontal Cantor coordinate.
At each lower-arch level, the affine rescaling converts that reflection to
reflection about the level's actual center. These identities match the plane
apices with the precise equivalence relation of the tent inverse limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.MillerCantor

/-- A sequence is its first bit followed by its tail. -/
theorem prepend_head_tail (s : ℕ → Bool) : prepend (s 0) (fun n ↦ s (n + 1)) = s := by
  funext n
  cases n <;> rfl

/-- Flip only the first branch bit. -/
def flipFirst (s : ℕ → Bool) : ℕ → Bool := prepend (!(s 0)) (fun n ↦ s (n + 1))

/-- Flipping the first branch bit reflects the Cantor coordinate. -/
theorem coordinate_flipFirst (s : ℕ → Bool) : coordinate (flipFirst s) = 1 - coordinate s := by
  have hc := congrArg coordinate (prepend_head_tail s)
  cases hb : s 0
  · rw [hb, coordinate_prepend_false] at hc
    change coordinate (prepend (!(s 0)) (fun n ↦ s (n + 1))) = _
    rw [hb, Bool.not_false, coordinate_prepend_true]
    linarith
  · rw [hb, coordinate_prepend_true] at hc
    change coordinate (prepend (!(s 0)) (fun n ↦ s (n + 1))) = _
    rw [hb, Bool.not_true, coordinate_prepend_false]
    linarith

/-- Equal tails give equal or reflected Cantor coordinates. -/
theorem coordinate_eq_or_reflected_of_tail_eq {s r : ℕ → Bool}
    (h : ∀ n, s (n + 1) = r (n + 1)) :
    coordinate s = coordinate r ∨ coordinate s + coordinate r = 1 := by
  have ht : (fun n ↦ s (n + 1)) = (fun n ↦ r (n + 1)) := funext h
  have hs := congrArg coordinate (prepend_head_tail s)
  have hr := congrArg coordinate (prepend_head_tail r)
  cases hb : s 0 <;> cases hc : r 0
  · rw [hb, coordinate_prepend_false, ht] at hs
    rw [hc, coordinate_prepend_false] at hr
    exact Or.inl (hs.symm.trans hr)
  · rw [hb, coordinate_prepend_false, ht] at hs
    rw [hc, coordinate_prepend_true] at hr
    exact Or.inr (by linarith)
  · rw [hb, coordinate_prepend_true, ht] at hs
    rw [hc, coordinate_prepend_false] at hr
    exact Or.inr (by linarith)
  · rw [hb, coordinate_prepend_true, ht] at hs
    rw [hc, coordinate_prepend_true] at hr
    exact Or.inl (hs.symm.trans hr)

/-- Equal or reflected Cantor coordinates have identical binary tails. -/
theorem tail_eq_of_coordinate_eq_or_reflected {s r : ℕ → Bool}
    (h : coordinate s = coordinate r ∨ coordinate s + coordinate r = 1) :
    ∀ n, s (n + 1) = r (n + 1) := by
  rcases h with he | he
  · exact fun n ↦ congrFun (injective_coordinate he) (n + 1)
  · have hc : coordinate r = coordinate (flipFirst s) := by
      rw [coordinate_flipFirst]
      linarith
    have hr := injective_coordinate hc
    intro n
    rw [hr]
    rfl

/-- At the upper endpoint, coding identifies precisely the equal or reflected coordinates. -/
theorem binaryCoding_one_eq_iff_reflected (s r : ℕ → Bool) :
    BucketHandle.binaryCoding (s, 1) = BucketHandle.binaryCoding (r, 1) ↔
      coordinate s = coordinate r ∨ coordinate s + coordinate r = 1 := by
  rw [BucketHandle.binaryCoding_one_eq_iff]
  exact ⟨coordinate_eq_or_reflected_of_tail_eq, tail_eq_of_coordinate_eq_or_reflected⟩

/-- The coordinate at a first-true level is an affine reflection of the remaining tail. -/
theorem coordinate_firstTrue {s : ℕ → Bool} {n : ℕ} (hn : FirstTrue s n) :
    coordinate s = (1 / 3 : ℝ) ^ n * (1 - coordinate (fun k ↦ s (n + 1 + k)) / 3) := by
  have he := congrArg coordinate hn.decomposition
  rwa [coordinate_zeroPrefix, coordinate_prepend_true] at he

/-- At a lower-arch level the endpoint identification is reflection about its center. -/
theorem binaryCoding_zero_eq_iff_reflected {s r : ℕ → Bool} {n : ℕ}
    (hs : FirstTrue s n) (hr : FirstTrue r n) :
    BucketHandle.binaryCoding (s, 0) = BucketHandle.binaryCoding (r, 0) ↔
      coordinate s = coordinate r ∨ coordinate s + coordinate r = 2 * center s := by
  rw [BucketHandle.binaryCoding_zero_eq_iff_tail hs hr, binaryCoding_one_eq_iff_reflected]
  have hsc := coordinate_firstTrue hs
  have hrc := coordinate_firstTrue hr
  have hcenter := center_of_firstTrue hs
  change center s = (5 / 6) * (1 / 3 : ℝ) ^ n at hcenter
  have hp : (1 / 3 : ℝ) ^ n ≠ 0 := by positivity
  constructor
  · rintro (he | he)
    · left
      rw [hsc, hrc, he]
    · right
      rw [hsc, hrc, hcenter]
      nlinarith [congrArg (fun z : ℝ ↦ (1 / 3 : ℝ) ^ n * z) he]
  · rintro (he | he)
    · left
      rw [hsc, hrc] at he
      have h := mul_left_cancel₀ hp he
      linarith
    · right
      have hmul : (1 / 3 : ℝ) ^ n *
          (coordinate (fun k ↦ s (n + 1 + k)) + coordinate (fun k ↦ r (n + 1 + k))) =
          (1 / 3 : ℝ) ^ n * 1 := by
        rw [hsc, hrc, hcenter] at he
        nlinarith
      exact mul_left_cancel₀ hp hmul

end TopologyByExample.MillerCantor

end
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.PengSquare
section _Consolidated_006

/-!
# A coordinate omega-cover of the Peng–Wu group

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter TopologicalSpace Topology
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- The single-row, two-column, positive-offset case of Peng and Wu's Theorem 9. -/
def PairOffset (c : Ω → Ω → ℕ) : Prop :=
  ∀ X : Set Ω, (∀ γ, ∃ α ∈ X, γ < α) → ∀ p : ℕ, 0 < p →
    ∃ A ⊆ X, (∀ γ, ∃ α ∈ A, γ < α) ∧
      ∀ γ : Ω, ∃ β ∈ X, ∃ δ ∈ X, γ < β ∧ γ < δ ∧
        ∀ α ∈ A, α < β → α < δ → c α δ = c α β + p


private theorem irr (α : Ω) : Irrational (theta α) := by
  rintro ⟨q,hq⟩
  let M := hull (theta '' Iio α)
  have h1 : (1 : ℝ) ∈ M := Submodule.subset_span (mem_insert _ _)
  have ht : theta α ∈ M := by simpa [Rat.smul_def,hq] using M.smul_mem q h1
  have h := theta_fresh α 1 one_ne_zero 0 M.zero_mem
  rw [one_smul,add_zero] at h
  exact h (Submodule.subset_span (mem_insert_of_mem _ ⟨_,ht,rfl⟩))

private theorem phase (α : Ω) :
    ∃ p : ℕ, 0 < p ∧ ∃ n : ℤ, 3/8 < theta α * p + n ∧ theta α * p + n < 5/8 := by
  have hd : Dense (AddSubgroup.closure ({theta α,1} : Set ℝ) : Set ℝ) :=
    dense_addSubgroupClosure_pair_iff.mpr (by simpa using irr α)
  obtain ⟨x,hx,hl,hu⟩ := hd.exists_between (show (3 : ℝ)/8 < 5/8 by norm_num)
  obtain ⟨m,n,rfl⟩ := AddSubgroup.mem_closure_pair.mp hx
  simp only [zsmul_eq_mul,mul_one] at hl hu
  rcases lt_trichotomy m 0 with hm|hm|hm
  · obtain ⟨p,hp⟩ := Int.eq_ofNat_of_zero_le (neg_pos.mpr hm).le
    have h : (p : ℝ) = -(m : ℝ) := by exact_mod_cast hp.symm
    refine ⟨p,by omega,1-n,?_⟩
    rw [h]
    push_cast
    constructor <;> nlinarith
  · subst m
    simp only [Int.cast_zero,zero_mul,zero_add] at hl hu
    have h1 : (0 : ℤ) < n := by exact_mod_cast (show (0 : ℝ) < n by linarith)
    have h2 : n < (1 : ℤ) := by exact_mod_cast (show (n : ℝ) < 1 by linarith)
    omega
  obtain ⟨p,rfl⟩ := Int.eq_ofNat_of_zero_le hm.le
  refine ⟨p,by omega,n,?_⟩
  simpa [mul_comm] using And.intro hl hu

private theorem thin :
    ∃ X : Set Ω, (∀ γ, ∃ α ∈ X, γ < α) ∧ ∃ p : ℕ, 0 < p ∧
      ∀ α ∈ X, ∀ β ∈ X, ∀ δ ∈ X,
        ∃ n : ℤ, 1/3 < theta α * p + theta δ - theta β + n ∧
          theta α * p + theta δ - theta β + n < 2/3 := by
  choose p hp h using phase
  let F (α : Ω) := (p α,⌊48 * theta α⌋)
  have he : ∃ z, ∀ γ, ∃ α ∈ {α | F α = z}, γ < α := by
    by_contra! hn
    choose g hg using hn
    obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable (countable_range g)
    obtain ⟨a,ha⟩ := exists_gt b
    exact ha.not_ge ((hg (F a) a rfl).trans (hb (mem_range_self _)))
  obtain ⟨z,hz⟩ := he
  obtain ⟨a,ha,_⟩ := hz ⊥
  refine ⟨_,hz,z.1,congrArg Prod.fst (show F a = z from ha) ▸ hp a,?_⟩
  intro α hα β hβ δ hδ
  obtain ⟨n,hn,hn'⟩ := h α
  have hx : p α = z.1 := congrArg Prod.fst hα
  have hy : ⌊48 * theta β⌋ = ⌊48 * theta δ⌋ :=
    congrArg Prod.snd ((show F β = z from hβ).trans (Eq.symm hδ))
  rw [hx] at hn hn'
  have h1 := Int.floor_le (48 * theta β)
  have h2 := Int.lt_floor_add_one (48 * theta β)
  rw [hy] at h1 h2
  exact ⟨n,by constructor <;> linarith [Int.floor_le (48 * theta δ),
    Int.lt_floor_add_one (48 * theta δ)]⟩

open Real in
private theorem wave_bound {x : ℝ} (hx : 1 / 3 < x) (hu : x < 1) :
    sin 3 ≤ wave x := by
  have hx' : 0 < x := by linarith
  have h1 : 1 ≤ x⁻¹ := (one_le_inv₀ hx').mpr hu.le
  have h3 : x⁻¹ < 3 := by rw [inv_lt_iff_one_lt_mul₀ hx']; linarith
  have hπ := pi_gt_three
  have hs : sin 3 ≤ sin x⁻¹ := by
    rw [← sin_pi_sub 3]
    rcases le_total x⁻¹ (π/2) with h|h
    · exact sin_le_sin_of_le_of_le_pi_div_two (by linarith) h (by linarith [pi_lt_four])
    rw [← sin_pi_sub x⁻¹]
    exact sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
  exact hs.trans (le_mul_of_one_le_left (sin_pos_of_pos_of_lt_pi (by linarith)
    (h3.trans hπ)).le h1)

private theorem offset_bound {x y : ℝ} {n : ℤ} (h1 : 1 / 3 < y - x + n)
    (h2 : y - x + n < 2 / 3) :
    Real.sin 3 ≤ wave (Int.fract x) ∨ Real.sin 3 ≤ wave (Int.fract y) := by
  suffices 1/3 < Int.fract x ∨ 1/3 < Int.fract y from
    this.imp (fun h ↦ wave_bound h (Int.fract_lt_one _))
      (fun h ↦ wave_bound h (Int.fract_lt_one _))
  by_contra! h
  let k := ⌊y⌋ - ⌊x⌋ + n
  have he : (k : ℝ) = y - x + n + Int.fract x - Int.fract y := by
    simp only [k,Int.cast_add,Int.cast_sub,Int.fract]
    ring
  have hl : (0 : ℤ) < k := by
    exact_mod_cast (show (0 : ℝ) < k by linarith [h.2,Int.fract_nonneg x])
  have hu : k < (1 : ℤ) := by
    exact_mod_cast (show (k : ℝ) < 1 by linarith [h.1,Int.fract_nonneg y])
  omega

private theorem misses
    (h : PairOffset (osc (fun b a ↦ weight a b) traceBelow)) :
    ∃ A : Set Ω, (∀ γ, ∃ α ∈ A, γ < α) ∧ ∀ γ : Ω, ∃ u v : Space,
      ∀ α ∈ A, α ≤ γ → Real.sin 3 ≤ u.val α ∨ Real.sin 3 ≤ v.val α := by
  obtain ⟨X,hX,p,hp,hphase⟩ := thin
  obtain ⟨A,hA,hco,hB⟩ := h X hX p hp
  refine ⟨A,hco,fun γ ↦ ?_⟩
  obtain ⟨β,hβ,δ,hδ,hγ,hlt,ho⟩ := hB γ
  refine ⟨point β,point δ,fun α ha hle ↦ ?_⟩
  have hα := hle.trans_lt hγ
  obtain ⟨n,h1,h2⟩ := hphase α (hA ha) β hβ δ hδ
  change Real.sin 3 ≤ generator β α ∨ Real.sin 3 ≤ generator δ α
  rw [generator,generator,ite_eq_left hα,ite_eq_left (hle.trans_lt hlt),
    ho α ha hα (hle.trans_lt hlt),Nat.cast_add]
  exact offset_bound (n := n) (by linarith) (by linarith)

/-- Peng and Wu's two-column offset pattern obstructs the omega-cover property. -/
theorem not_omega_of_pairOffset
    (h : PairOffset (osc (fun b a ↦ weight a b) traceBelow)) :
    ¬CoverGames.CountableSubcover .omega Space := by
  intro hc
  obtain ⟨A,hA,hm⟩ := misses h
  let V (α : Ω) := {x : Space | x.val α < Real.sin 3}
  have legal : CoverGames.Legal .omega (V '' A) := by
    refine ⟨?_,?_,?_,?_⟩
    · obtain ⟨a,ha,_⟩ := hA ⊥
      exact ⟨_,a,ha,rfl⟩
    · rintro _ ⟨α,_,rfl⟩
      exact isOpen_lt ((continuous_apply α).comp continuous_subtypeVal) continuous_const
    · rintro _ ⟨α,ha,he⟩
      obtain ⟨u,v,huv⟩ := hm α
      have ht (x : Space) : x.val α < Real.sin 3 := show x ∈ V α by rw [he]; exact mem_univ _
      exact (huv α ha le_rfl).elim (not_le.mpr (ht u)) (not_le.mpr (ht v))
    intro s hs
    change s.Finite at hs
    choose b hb using bounded_support
    obtain ⟨γ,hγ⟩ := (hs.image b).bddAbove
    obtain ⟨α,ha,hlt⟩ := hA γ
    refine ⟨V α,mem_image_of_mem V ha,fun x hx ↦ ?_⟩
    change x.val α < Real.sin 3
    rw [hb x α ((hγ (mem_image_of_mem b hx)).trans hlt.le)]
    exact Real.sin_pos_of_pos_of_lt_pi (by norm_num) Real.pi_gt_three
  obtain ⟨W,hW,hw,hcov⟩ := hc.out _ legal
  have : Countable W := hw.to_subtype
  choose a ha he using fun w : W ↦ hW w.property
  obtain ⟨γ,hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  obtain ⟨u,v,huv⟩ := hm γ
  obtain ⟨w,hw',hs⟩ := hcov {u,v} (show ({u,v} : Set Space).Finite from toFinite _)
  let z : W := ⟨w,hw'⟩
  have hz : ({u,v} : Set Space) ⊆ V (a z) := (he z).symm ▸ hs
  exact (huv _ (ha z) (hγ (mem_range_self z))).elim (not_le.mpr (hz (.inl rfl)))
    (not_le.mpr (hz (.inr rfl)))

end TopologyByExample.PengWu

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.PengOffsets
section _Consolidated_007

/-!
# Constant offsets for Peng–Wu oscillations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

variable {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω}

/-- Thin two cofinal tuple families so that column differences are constant. -/
theorem offsets (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    OffsetHypothesis (osc e L) := by
  intro k l A B hA hB _ hmono
  obtain ⟨F, hf, h⟩ := reflection he L A B
  obtain ⟨δ, -, hd, hc, -⟩ := exists_closedUnder F hf ⊥
  obtain ⟨a, ha, hu⟩ := hA δ
  obtain ⟨b, hb, hv⟩ := hB δ
  obtain ⟨b', hb', hv', hal⟩ := align he hL hd (h δ hc) a hb (fun j ↦ (hv j).le)
  obtain ⟨A', ha', B', hb'', hA', hB', hr⟩ :=
    replicate he hL hd (h δ hc) ha (fun i ↦ (hu i).le) hb' hv' hal (Nat.succ_pos _)
  refine ⟨A', ha', B', hb'', hA', hB', fun i j ↦
    (initial e L δ (a i) (b' j) : ℤ) - initial e L δ (a i) (b' 0), ?_⟩
  intro r hm s hn hs i j
  obtain ⟨n, hk⟩ := hr r hm s hn
    (fun i j ↦ (hs i).trans_le ((hmono s (hb'' hn)).monotone (Fin.zero_le j))) i
  rw [hk j, hk 0]
  dsimp only
  omega

/-- On any cofinal subset of the ordinals, two columns can be required
to differ by a prescribed positive integer throughout a cofinal row family. -/
theorem prescribed (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    PairOffset (osc e L) := by
  intro X hX p _
  let A := {a : Fin 1 → Ω | a 0 ∈ X}
  let B := {b : Fin 2 → Ω | ∀ j, b j ∈ X}
  obtain ⟨F, hf, h⟩ := reflection he L A B
  obtain ⟨δ, hd, hc, a, ha, hu, b, hb, hv, c, hc', hw, hm, hn⟩ :=
    pair_prototype e L he hL X hX p F hf
  let t (j : Fin 2) := if j = 0 then b else c
  have ht : t ∈ B := by
    intro j
    unfold t
    split <;> assumption
  have hv' (j : Fin 2) : δ ≤ t j := by unfold t; split <;> assumption
  have hal : Aligned e L δ (fun _ : Fin 1 ↦ a) t := by
    intro i
    refine ⟨False, fun j ↦ ?_⟩
    obtain ⟨x, hx, hx', hgt⟩ := hm (t j) (by unfold t; split <;> simp)
    exact ⟨x, hx, hx', iff_false_intro hgt.not_ge⟩
  obtain ⟨A', ha', B', hb', hA', hB', hr⟩ :=
    replicate he hL hd (h δ hc) (a := fun _ ↦ a) ha (fun _ ↦ hu) ht hv' hal (by decide)
  refine ⟨(fun r ↦ r 0) '' A', ?_, ?_, ?_⟩
  · rintro _ ⟨r, h, rfl⟩
    exact ha' h
  · intro γ
    obtain ⟨r, hu, hx⟩ := hA' γ
    exact ⟨_, mem_image_of_mem _ hu, hx 0⟩
  intro γ
  obtain ⟨s, hs, hy⟩ := hB' γ
  refine ⟨s 0, hb' hs 0, s 1, hb' hs 1, hy 0, hy 1, ?_⟩
  rintro _ ⟨r, hr', rfl⟩ h₀ h₁
  have hlt (i : Fin 1) (j : Fin 2) : r i < s j := by
    fin_cases i
    fin_cases j
    · exact h₀
    exact h₁
  obtain ⟨n, hk⟩ := hr r hr' s hs hlt 0
  rw [hk 1, hk 0]
  change initial e L δ a c + n = initial e L δ a b + n + p
  change initial e L δ a c = initial e L δ a b + p at hn
  omega


/-- The Peng–Wu group is hereditarily Lindelöf. -/
theorem hereditary : HereditarilyLindelofSpace Space :=
  hereditary_of_osc (oscHypothesis_of _ _ weight_coherent traceBelowAxioms)
    (offsets weight_coherent traceBelowAxioms)

/-- An open ω-cover without a countable ω-subcover. -/
theorem not_omega : ¬CoverGames.CountableSubcover .omega Space :=
  not_omega_of_pairOffset (prescribed weight_coherent traceBelowAxioms)


end TopologyByExample.PengWu

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.PlankDiscreteEdges
section _Consolidated_008

/-!
# Closed discrete edges of deleted products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology OnePoint Cardinal

namespace TopologyByExample

/-- In a product with one corner removed, the edge at a closed second coordinate is closed
and discrete if the first coordinates left on it are isolated. -/
theorem isClosed_isDiscrete_deletedProduct_edge {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (a : X) (b : Y) (hb : IsClosed ({b} : Set Y))
    (hiso : ∀ x ≠ a, IsOpen ({x} : Set X)) :
    let D := ↥({(a, b)}ᶜ : Set (X × Y))
    let E := {z : D | z.val.2 = b}
    IsClosed E ∧ IsDiscrete E := by
  dsimp only
  refine ⟨hb.preimage (continuous_snd.comp continuous_subtypeVal),
    isDiscrete_iff_forall_mem_exists_isOpen.2 ?_⟩
  intro z hz
  have hne : z.val.1 ≠ a := fun h ↦ z.property (Prod.ext h hz)
  refine ⟨{w | w.val.1 = z.val.1},
    (hiso z.val.1 hne).preimage (continuous_fst.comp continuous_subtypeVal), ?_⟩
  ext w
  change (w.val.1 = z.val.1 ∧ w.val.2 = b) ↔ w = z
  exact ⟨fun h ↦ Subtype.ext (Prod.ext h.1 (h.2.trans hz.symm)), by rintro rfl; exact ⟨rfl, hz⟩⟩

/-- The top edge of the deleted Dieudonné plank is an uncountable closed discrete set. -/
theorem DeletedDieudonnePlank.not_countableExtent :
    ¬∀ s : Set DeletedDieudonnePlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  let E := {z : DeletedDieudonnePlank | z.val.2 = ∞}
  have hE := isClosed_isDiscrete_deletedProduct_edge (Fortissimo.point : Fortissimo OmegaOne)
    (∞ : OnePoint ℕ) isClosed_singleton (by
      intro z hz
      cases z with
      | point => exact (hz rfl).elim
      | coe x => exact Fortissimo.isOpen_singleton_some x)
  have hc := (countableExtent_iff.1 h E hE.1 hE.2).to_subtype
  let f (x : OmegaOne) : E := ⟨mkSome x ∞, rfl⟩
  have hi : Function.Injective f := fun _ _ he ↦
    Fortissimo.some_injective (congrArg (fun z : E ↦ z.val.val.1) he)
  exact not_countable hi.countable

/-- The top edge of the Thomas plank is a closed discrete set of cardinality continuum. -/
theorem ThomasPlank.exists_closed_discrete_continuum_le :
    ∃ s : Set ThomasPlank, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  let E := {z : ThomasPlank | z.val.2 = ∞}
  have hE := isClosed_isDiscrete_deletedProduct_edge (∞ : OnePoint (WithDiscreteTopology ℝ))
    (∞ : OnePoint ℕ) isClosed_singleton (by
      intro z hz
      obtain ⟨x, rfl⟩ := OnePoint.ne_infty_iff_exists.mp hz
      exact FortSpaces.isOpen_singleton_coe x)
  refine ⟨E, hE.1, hE.2, ?_⟩
  let f (x : WithDiscreteTopology ℝ) : E := ⟨⟨((x : OnePoint _), ∞), by simp⟩, rfl⟩
  have hi : Function.Injective f := fun _ _ he ↦
    OnePoint.coe_injective (congrArg (fun z : E ↦ z.val.val.1) he)
  rw [← Cardinal.mk_real, ← Cardinal.mk_congr (WithTopology.equiv ℝ ⊥)]
  exact Cardinal.mk_le_of_injective hi

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.TowerCardinalityCases
section _Consolidated_009

/-!
# Tower-number cardinality cases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal
open scoped TopologyByExample
namespace TopologyByExample.TowerCardinalityCases

/-- Under CH the tower number equals continuum. -/
theorem of_ch (h : (𝔠 : Cardinal.{0}) = aleph 1) : 𝔱 = 𝔠 :=
  (towerNumber_eq_aleph_one_of_continuum_eq h).trans h.symm

/-- A space of tower-number size has continuum size when the two cardinals agree. -/
theorem continuum {X : Type} (hX : #X = 𝔱) (h : 𝔱 = 𝔠) : CardinalityContinuum X :=
  hX.trans h

/-- A space of tower-number size is not smaller than continuum when they agree. -/
theorem not_less {X : Type} (hX : #X = 𝔱) (h : 𝔱 = 𝔠) :
    ¬ CardinalityLessThanContinuum X := by
  unfold CardinalityLessThanContinuum
  rw [hX, h]
  exact lt_irrefl _

/-- If the tower number differs from continuum, a space of that size is smaller. -/
theorem less {X : Type} (hX : #X = 𝔱) (h : 𝔱 ≠ 𝔠) : CardinalityLessThanContinuum X := by
  unfold CardinalityLessThanContinuum
  rw [hX]
  exact lt_of_le_of_ne towerNumber_le_continuum h

/-- The corresponding negative continuum-cardinality case. -/
theorem not_continuum {X : Type} (hX : #X = 𝔱) (h : 𝔱 ≠ 𝔠) :
    ¬ CardinalityContinuum X := fun hx => h (hX.symm.trans hx)

/-- Adding one point to the Franklin–Rajagopalan carrier preserves its size. -/
theorem point : #FranklinRajagopalanPoint = 𝔱 := by
  change #(Option FranklinRajagopalan) = 𝔱
  rw [mk_option, ResidualContinuumCardinalities.franklinRajagopalan_cardinal]
  exact add_eq_left aleph0_lt_towerNumber.le (one_le_aleph0.trans aleph0_lt_towerNumber.le)

/-- The product with its one-point compactification also has tower-number size. -/
theorem plank : #(FranklinRajagopalan × OnePoint FranklinRajagopalan) = 𝔱 := by
  rw [mk_prod, lift_id, lift_id, ResidualContinuumCardinalities.franklinRajagopalan_cardinal]
  change 𝔱 * #(Option FranklinRajagopalan) = 𝔱
  rw [show #(Option FranklinRajagopalan) = 𝔱 from point]
  exact mul_eq_self aleph0_lt_towerNumber.le

/-- Adjoining the compactified rational-sequence space gives continuum size. -/
theorem plusCompactification :
    CardinalityContinuum (FranklinRajagopalan ⊕ OnePoint RationalSequence) := by
  unfold CardinalityContinuum
  rw [mk_sum, lift_id, lift_id, ResidualContinuumCardinalities.franklinRajagopalan_cardinal]
  have h : #(OnePoint RationalSequence) = 𝔠 :=
    ExactCardinalityTransfers.onePoint CoordinateCardinalities.rationalSequence
  rw [h, add_comm]
  exact add_eq_left aleph0_le_continuum towerNumber_le_continuum

end TopologyByExample.TowerCardinalityCases

end

end _Consolidated_009
