/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointBand

/-!
# Infinite sets of labels agreeing on prescribed coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- A finite test at a label, omitting the test coordinates themselves. -/
def matchesAt (A : Set Index) (b : Index) (K : Set Label) : Set Index :=
  {d ∈ A | d.val ∉ K ∧ EqOn (code d.val) (code b.val) K}

/-- Failure of sparsity gives infinitely many matches for every finite test. -/
theorem infinite_matches {A : Set Index} {b : Index}
    (hb : ¬SparseAt (Subtype.val '' A) b.val) {K : Set Label} (hk : K.Finite) :
    (matchesAt A b K).Infinite := by
  intro hf
  apply hb
  refine ⟨_, hk.union (hf.image Subtype.val), ?_⟩
  rintro _ ⟨d, hd, rfl⟩ he
  exact or_iff_not_imp_left.mpr fun hn ↦ mem_image_of_mem _
    (show d ∈ matchesAt A b K from ⟨hd, hn, he.mono subset_union_left⟩)

/-- On a countable set of labels, a countable family of tests suffices. -/
theorem countable_matches {A : Set Index} (ha : A.Countable) (b : Index) :
    ∃ C : Set (Set Index), C.Countable ∧
      (∀ B ∈ C, ∃ K : Set Label, K.Finite ∧ matchesAt A b K = B) ∧
      ∀ K : Set Label, K.Finite → matchesAt A b K ∈ C := by
  let T := Subtype.val '' A ∪ supp b.val ∪ ⋃ d ∈ A, supp d.val
  have ht : T.Countable := ((ha.image _).union (countable_supp _)).union
    (ha.biUnion fun d _ ↦ countable_supp d.val)
  refine ⟨_, (countable_ofPred_finite_subset ht).image (matchesAt A b), ?_, ?_⟩
  · rintro _ ⟨K, hk, rfl⟩
    exact ⟨K, hk.1, rfl⟩
  intro K hk
  refine ⟨K ∩ T, ⟨hk.inter_of_left _, inter_subset_right⟩, ?_⟩
  ext d
  constructor
  · rintro ⟨hd, hn, he⟩
    refine ⟨hd, fun h ↦ hn ⟨h, Or.inl (Or.inl (mem_image_of_mem _ hd))⟩, ?_⟩
    intro i hi
    by_cases h : i ∈ T
    · exact he ⟨hi, h⟩
    have hu : i ∉ supp d.val := fun hu ↦ h (Or.inr (mem_iUnion₂.mpr ⟨d, hd, hu⟩))
    have hv : i ∉ supp b.val := fun hv ↦ h (Or.inl (Or.inr hv))
    simp [RankedSupports.code, hu, hv]
  exact fun ⟨hd, hn, he⟩ ↦ ⟨hd, fun h ↦ hn h.1, he.mono inter_subset_left⟩

end Ranked

end TopologyByExample.IdealPoint
