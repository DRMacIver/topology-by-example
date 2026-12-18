/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact

/-!
# Metacompact Baire spaces with the countable chain condition

Apply Tall's theorem on point-finite open families to a refinement with its
empty members removed. The refinement argument adapts Metacompactness.lean.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample

universe u

/-- Every metacompact Baire space with the countable chain condition is Lindelöf. -/
theorem lindelofSpace_of_baire_ccc_metacompact {X : Type u} [TopologicalSpace X]
    [BaireSpace X] [MetacompactSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : LindelofSpace X := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨V, hVo, hVc, hVf, hVU⟩ := MetacompactSpace.pointFinite_refinement (range U)
    (forall_mem_range.mpr ho) (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  let J := {v : V // (v : Set X).Nonempty}
  have : Countable J := CompactHausdorff.countable_of_pointFinite_open_ccc_baire hccc
    (U := fun j : J ↦ j.val.val)
    (fun j ↦ ⟨hVo _ j.val.property, j.property⟩)
    (fun x ↦ (hVf x).preimage Subtype.val_injective.injOn)
  have href (j : J) : ∃ i, j.val.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, h⟩ := hVU _ j.val.property
    exact ⟨i, h⟩
  choose f hf using href
  refine ⟨range f, countable_range f, fun x _ ↦ ?_⟩
  obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hVc.symm ▸ mem_univ x : x ∈ ⋃₀ V)
  let j : J := ⟨⟨v, hv⟩, x, hx⟩
  exact mem_iUnion₂.mpr ⟨f j, mem_range_self j, hf j hx⟩

end TopologyByExample
