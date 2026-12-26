/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Basic
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.SmallClasses

/-!
# Covering points and compact sets by compact sets

The compact covering number tests singletons. Compact cofinality tests all compact
sets. Both lie above the Lindelöf degree. They coincide with it when every point has
a compact neighbourhood, and with the cardinality (with an infinite minimum) when
compact sets are finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X] {κ : Cardinal.{u}}

/-- The least infinite bound on the size of a cover by compact sets. -/
def compactCoveringNumber (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  max ℵ₀ (sInf {k | ∃ C : Set (Set X), (∀ K ∈ C, IsCompact K) ∧ ⋃₀ C = univ ∧ #C ≤ k})

/-- The cofinality of the compact sets ordered by inclusion, with minimum `ℵ₀`. -/
def compactCofinality (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  max ℵ₀ (Order.cof {K : Set X // IsCompact K})

/-- The infinite minimum for the compact covering number. -/
theorem aleph0_le_compactCoveringNumber (X : Type u) [TopologicalSpace X] :
    ℵ₀ ≤ compactCoveringNumber X := le_max_left _ _

/-- The infinite minimum for compact cofinality. -/
theorem aleph0_le_compactCofinality (X : Type u) [TopologicalSpace X] :
    ℵ₀ ≤ compactCofinality X := le_max_left _ _

private theorem singletons (X : Type u) [TopologicalSpace X] :
    ∃ C : Set (Set X), (∀ K ∈ C, IsCompact K) ∧ ⋃₀ C = univ ∧ #C ≤ #X := by
  refine ⟨range (fun x : X ↦ ({x} : Set X)), forall_mem_range.mpr fun _ ↦ isCompact_singleton,
    eq_univ_of_forall fun x ↦ ?_, mk_range_le⟩
  exact mem_sUnion.mpr ⟨_, mem_range_self x, mem_singleton _⟩

/-- Test the compact covering number against any infinite bound. -/
theorem compactCoveringNumber_le_iff (hκ : ℵ₀ ≤ κ) :
    compactCoveringNumber X ≤ κ ↔
      ∃ C : Set (Set X), (∀ K ∈ C, IsCompact K) ∧ ⋃₀ C = univ ∧ #C ≤ κ := by
  let S := {k | ∃ C : Set (Set X), (∀ K ∈ C, IsCompact K) ∧ ⋃₀ C = univ ∧ #C ≤ k}
  constructor
  · intro h
    have hS : S.Nonempty := ⟨#X, singletons X⟩
    obtain ⟨C, hc, hcov, hm⟩ := csInf_mem hS
    exact ⟨C, hc, hcov, hm.trans ((le_max_right _ _).trans h)⟩
  · exact fun h ↦ max_le hκ (csInf_le (OrderBot.bddBelow _) h)

/-- Test compact cofinality against any infinite bound. -/
theorem compactCofinality_le_iff (hκ : ℵ₀ ≤ κ) :
    compactCofinality X ≤ κ ↔ ∃ C : Set (Set X), (∀ K ∈ C, IsCompact K) ∧
      (∀ A : Set X, IsCompact A → ∃ K ∈ C, A ⊆ K) ∧ #C ≤ κ := by
  constructor
  · intro h
    obtain ⟨F, hf, hm⟩ := Order.exists_cof_eq {K : Set X // IsCompact K}
    refine ⟨Subtype.val '' F, ?_, ?_, mk_image_le.trans
      (hm.trans_le ((le_max_right _ _).trans h))⟩
    · rintro _ ⟨K, _, rfl⟩
      exact K.property
    intro A ha
    obtain ⟨K, hk, hs⟩ := hf ⟨A, ha⟩
    exact ⟨_, mem_image_of_mem _ hk, hs⟩
  · rintro ⟨C, hc, hco, hm⟩
    let f : C → {K : Set X // IsCompact K} := fun K ↦ ⟨K.val, hc _ K.property⟩
    refine max_le hκ ((Order.cof_le (s := range f) ?_).trans (mk_range_le.trans hm))
    intro A
    obtain ⟨K, hk, hs⟩ := hco _ A.property
    exact ⟨_, mem_range_self (f := f) ⟨K, hk⟩, hs⟩

/-- Countable compact covers are precisely σ-compactness. -/
theorem compactCoveringNumber_eq_aleph0_iff :
    compactCoveringNumber X = ℵ₀ ↔ SigmaCompactSpace X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_compactCoveringNumber X),
    compactCoveringNumber_le_iff le_rfl]
  constructor
  · rintro ⟨C, hc, hcov, hm⟩
    exact ⟨hcov ▸ isSigmaCompact_sUnion_of_isCompact
      (le_aleph0_iff_set_countable.mp hm) hc⟩
  · intro h
    exact ⟨range (compactCovering X), forall_mem_range.mpr (isCompact_compactCovering X),
      (sUnion_range _).trans (iUnion_compactCovering X),
      le_aleph0_iff_set_countable.mpr (countable_range _)⟩

/-- Singletons form a compact cover. -/
theorem compactCoveringNumber_le_card (X : Type u) [TopologicalSpace X] :
    compactCoveringNumber X ≤ card X :=
  max_le (aleph0_le_card X) ((csInf_le (OrderBot.bddBelow _) (singletons X)).trans
    (mk_le_card X))

/-- A cofinal family of compact sets covers every singleton. -/
theorem compactCoveringNumber_le_compactCofinality (X : Type u) [TopologicalSpace X] :
    compactCoveringNumber X ≤ compactCofinality X := by
  have hk := aleph0_le_compactCofinality X
  obtain ⟨C, hc, hco, hm⟩ := (compactCofinality_le_iff hk).mp le_rfl
  refine (compactCoveringNumber_le_iff hk).mpr ⟨C, hc, eq_univ_of_forall fun x ↦ ?_, hm⟩
  obtain ⟨K, hK, hs⟩ := hco {x} isCompact_singleton
  exact mem_sUnion.mpr ⟨_, hK, hs (mem_singleton _)⟩

/-- A small family of finite sets has small union. -/
theorem mk_iUnion_finite_le {ι α : Type u} (hκ : ℵ₀ ≤ κ) (hi : #ι ≤ κ)
    {s : ι → Set α} (hs : ∀ i, (s i).Finite) : #(⋃ i, s i) ≤ κ := by
  refine mk_iUnion_le_sum_mk.trans ((sum_le_sum _ (fun _ ↦ κ) ?_).trans ?_)
  · intro i
    have := (hs i).to_subtype
    exact (lt_aleph0_of_finite _).le.trans hκ
  rw [sum_const, lift_id, lift_id]
  exact (mul_le_mul' hi le_rfl).trans_eq (mul_eq_self hκ)

/-- The finite subsets of a small set have the same infinite bound. -/
theorem mk_finset_le_of_le {ι : Type u} (hκ : ℵ₀ ≤ κ) (hi : #ι ≤ κ) :
    #(Finset ι) ≤ κ := by
  cases finite_or_infinite ι with
  | inl hf =>
    let := Fintype.ofFinite ι
    exact (lt_aleph0_of_finite _).le.trans hκ
  | inr hi' => exact (mk_finset_of_infinite _).trans_le hi

/-- Restrict an open cover to each member of a compact cover and take finite subcovers. -/
theorem lindelofDegree_le_compactCoveringNumber (X : Type u) [TopologicalSpace X] :
    lindelofDegree X ≤ compactCoveringNumber X := by
  have hk := aleph0_le_compactCoveringNumber X
  obtain ⟨C, hc, hcov, hm⟩ := (compactCoveringNumber_le_iff hk).mp le_rfl
  refine (lindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  have hf (K : C) := (hc _ K.property).elim_finite_subcover_image (c := id) ho
    (show K.val ⊆ ⋃ u ∈ U, u by rw [← sUnion_eq_biUnion, hu]; exact subset_univ _)
  choose F hF hfin hsub using hf
  refine ⟨⋃ K, F K, iUnion_subset hF, mk_iUnion_finite_le hk hm hfin,
    eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨K, hK, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃₀ C)
  obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.mp (hsub ⟨K, hK⟩ hx)
  exact mem_sUnion.mpr ⟨u, mem_iUnion.mpr ⟨_, hu⟩, hxu⟩

/-- On an anticompact space a compact cover cannot use fewer than `#X` sets
unless the space is countable. -/
theorem card_le_compactCoveringNumber (X : Type u) [TopologicalSpace X]
    [AnticompactSpace X] : card X ≤ compactCoveringNumber X := by
  have hk := aleph0_le_compactCoveringNumber X
  obtain ⟨C, hc, hcov, hm⟩ := (compactCoveringNumber_le_iff hk).mp le_rfl
  rw [card_le_iff hk, ← mk_univ (α := X), ← hcov, sUnion_eq_iUnion]
  exact mk_iUnion_finite_le hk hm fun K ↦
    AnticompactSpace.finite_of_isCompact _ (hc _ K.property)

/-- In an anticompact space all finite subsets form a cofinal family. -/
theorem compactCofinality_le_card (X : Type u) [TopologicalSpace X]
    [AnticompactSpace X] : compactCofinality X ≤ card X := by
  refine (compactCofinality_le_iff (aleph0_le_card X)).mpr
    ⟨range (fun s : Finset X ↦ (s : Set X)), forall_mem_range.mpr fun s ↦ s.finite_toSet.isCompact,
      ?_, mk_range_le.trans (mk_finset_le_of_le (aleph0_le_card X) (mk_le_card X))⟩
  intro A ha
  have hA := AnticompactSpace.finite_of_isCompact A ha
  exact ⟨_, mem_range_self hA.toFinset, hA.coe_toFinset.symm.subset⟩

/-- Compact neighbourhoods give a cofinal family by finite unions. -/
theorem compactCofinality_le_lindelofDegree (X : Type u) [TopologicalSpace X]
    [WeaklyLocallyCompactSpace X] : compactCofinality X ≤ lindelofDegree X := by
  have hk := aleph0_le_lindelofDegree X
  choose K hc hn using fun x : X ↦ exists_compact_mem_nhds x
  have hcov : (⋃ x, interior (K x)) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hn x)⟩
  obtain ⟨s, hs, he⟩ := exists_indexed_subcover_of_lindelofDegree_le
    (le_refl (lindelofDegree X)) (fun _ ↦ isOpen_interior) hcov
  rw [lift_id, lift_id] at hs
  rw [biUnion_eq_iUnion] at he
  let F (t : Finset s) := ⋃ i ∈ t, K i.val
  refine (compactCofinality_le_iff hk).mpr
    ⟨range F, forall_mem_range.mpr fun t ↦ t.isCompact_biUnion fun i _ ↦ hc _,
      ?_, mk_range_le.trans (mk_finset_le_of_le hk hs)⟩
  intro A ha
  obtain ⟨t, ht⟩ := ha.elim_finite_subcover (fun i : s ↦ interior (K i.val))
    (fun _ ↦ isOpen_interior) (by rw [he]; exact subset_univ _)
  exact ⟨_, mem_range_self t, ht.trans (iUnion₂_mono fun _ _ ↦ interior_subset)⟩

end TopologyByExample.Cardinals
