/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPSize
public import TopologyByExample.Spaces.RankedPTopology
public import TopologyByExample.Cardinals.Inequalities

/-!
# Density and weight of the three spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {A : Type} [Nonempty A] {q : Mode}

/-- A family of small sets covering all valid labels needs as many
members as there are valid labels. -/
theorem cover_labels {T : Type} (f : T → Set (Label A))
    (hs : ∀ t, #(f t) ≤ 𝔠) (hc : valids A ⊆ ⋃ t, f t) : size A ≤ #T := by
  have hm : size A ≤ max #T 𝔠 := by
    apply le_trans (b := #(⋃ t, f t : Set (Label A)))
    · rw [← valids_card A]
      exact mk_le_mk_of_subset hc
    apply (mk_iUnion_le _).trans
    exact (mul_le_mul' (le_max_left _ _) ((ciSup_le' hs).trans (le_max_right _ _))).trans_eq
      (mul_eq_self (aleph0_le_continuum.trans (le_max_right _ _)))
  exact (le_max_iff.mp hm).resolve_right (continuum_lt A).not_ge

theorem dense_lb {D : Set (Space A q)} (hd : Dense D) : size A ≤ #D := by
  apply cover_labels (fun x : D ↦ x.val.val) (fun x ↦ (subset_full q x.val.mem).1)
  intro i hi
  let y := includeSet A q ⟨{i}, countable_singleton _, singleton_subset_iff.mpr hi⟩
  obtain ⟨x, hn, hx⟩ := mem_closure_iff.mp (hd y) _ (test_clopen i).isOpen (mem_singleton _)
  exact mem_iUnion.mpr ⟨⟨x, hx⟩, hn⟩

variable (A q)

theorem density_eq : Cardinals.density (Space A q) = size A := by
  obtain ⟨D, hd, h⟩ := Cardinals.exists_dense_mk_le_density (Space A q)
  exact le_antisymm ((Cardinals.density_le_iff (aleph0_le_size A)).mpr
    ⟨univ, dense_univ, (mk_set_le _).trans_eq (space_card A q)⟩) ((dense_lb hd).trans h)

theorem weight_eq : Cardinals.weight (Space A q) = size A := by
  refine le_antisymm ?_ ((density_eq A q).symm.le.trans (Cardinals.density_le_weight _))
  apply (Cardinals.weight_le_iff (aleph0_le_size A)).mpr
  let g (t : Space A q × parts (univ : Set (Label A))) := box t.1 t.2.val
  refine ⟨range g, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨t, rfl⟩
    exact (box_clopen _ t.2.property.1).isOpen
  · intro x U hx hu
    obtain ⟨K, hk, hs⟩ := isOpen_iff.mp hu x hx
    let t : Space A q × parts (univ : Set (Label A)) := (x, ⟨K, hk, subset_univ _⟩)
    exact ⟨g t, mem_range_self _, mem_box, hs⟩
  simp only [mk_prod, lift_id, space_card]
  have hl : #(univ : Set (Label A)) ≤ size A := (mk_set_le _).trans (label_le A)
  have hp := (parts_bound hl (aleph0_le_size A)).trans_eq (size_countable_power A)
  exact (mul_le_mul' le_rfl hp).trans_eq (mul_eq_self (aleph0_le_size A))

end TopologyByExample.RankedP
