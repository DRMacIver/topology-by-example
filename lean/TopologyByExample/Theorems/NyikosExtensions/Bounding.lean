/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle031

/-!
# The bounding number obstructs countably compact extensions

The Mrówka space associated with a suitable unbounded family is separable
and has cardinality at most the bounding number. We derive this version of
the obstruction from the weight bound for that space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos

open CardinalCharacteristics PsiSpace

variable {𝒜 : Set (Set ℕ)}

/-- An infinite cardinal bound for a family also bounds the size of its Mrówka space. -/
theorem mk_psiSpace_le {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (h : #𝒜 ≤ κ) : #(PsiSpace 𝒜) ≤ κ := by
  let f : ℕ ⊕ 𝒜 → PsiSpace 𝒜 := Sum.elim nat point
  have hs : Function.Surjective f := by
    rintro (n | A)
    · exact ⟨.inl n, rfl⟩
    · exact ⟨.inr A, rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  simp only [mk_sum, mk_nat, lift_id]
  exact add_le_of_le hκ hκ h

/-- Every Mrówka space is separable even if the family is allowed to
contain finite sets. There are only countably many of those. -/
theorem separable_psiSpace (𝒜 : Set (Set ℕ)) : SeparableSpace (PsiSpace 𝒜) := by
  have hc : {A : 𝒜 | A.val.Finite}.Countable :=
    Countable.ofPred_finite.preimage Subtype.val_injective
  refine ⟨⟨range nat ∪ point '' {A : 𝒜 | A.val.Finite},
    (countable_range _).union (hc.image _), dense_iff_inter_open.mpr ?_⟩⟩
  rintro U hU ⟨n | A, hx⟩
  · exact ⟨_, hx, Or.inl (mem_range_self n)⟩
  by_cases hA : A.val.Finite
  · exact ⟨_, hx, Or.inr ⟨A, hA, rfl⟩⟩
  obtain ⟨n, hnA, hn⟩ := Set.Infinite.exists_notMem_finite hA (isOpen_iff.mp hU A hx)
  exact ⟨nat n, by_contra fun h ↦ hn ⟨hnA, h⟩, Or.inl (mem_range_self n)⟩

/-- The added points of a Mrówka space are relatively discrete, so their
cardinality is bounded by that of any basis. -/
theorem mk_family_le_basis {B : Set (Set (PsiSpace 𝒜))} (hB : IsTopologicalBasis B) :
    #𝒜 ≤ #B := by
  have h (A : 𝒜) : ∃ U : B, point A ∈ U.val ∧ U.val ⊆ basic A ∅ := by
    obtain ⟨U, hU, hx, hs⟩ := hB.exists_subset_of_mem_open (mem_basic A ∅) (isOpen_basic A ∅)
    exact ⟨⟨U, hU⟩, hx, hs⟩
  choose U hU using h
  refine mk_le_of_injective (f := U) fun A A' he ↦ inr_mem_basic_iff.mp ((hU A').2 ?_)
  exact he ▸ (hU A).1

/-- A locally compact, zero-dimensional, separable obstruction of cardinality
at most 𝔟 to first countable countably compact Hausdorff extensions. -/
theorem exists_bounding_counterexample :
    ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ ZeroDimensionalSpace X ∧
      FirstCountableTopology X ∧ LocallyCompactSpace X ∧ SeparableSpace X ∧
      #X ≤ boundingNumber ∧
      ∀ (Y : Type) [TopologicalSpace Y] [T2Space Y] [FirstCountableTopology Y]
        [CountablyCompactSpace Y] (e : X → Y), ¬ IsEmbedding e := by
  obtain ⟨𝒜, hd, ⟨B, hB, hc⟩, h⟩ := MrowkaBounding.exists_mrowka_weight_le_boundingNumber
  have := PsiSpace.t2Space hd
  exact ⟨PsiSpace 𝒜, inferInstance, inferInstance, PsiSpace.zeroDimensionalSpace hd,
    inferInstance, inferInstance, separable_psiSpace 𝒜,
    mk_psiSpace_le aleph0_lt_boundingNumber.le ((mk_family_le_basis hB).trans hc), h⟩

end TopologyByExample.Nyikos
