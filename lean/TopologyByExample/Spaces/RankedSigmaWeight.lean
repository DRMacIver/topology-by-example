/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaFamily
public import TopologyByExample.Spaces.RankedPWeight

/-!
# Counting the basic open sets under all four rules

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A : Type} [Nonempty A] {q : Rule}

theorem labels_cover {T : Type} (f : T → Set (Label A))
    (hs : ∀ t, #(f t) ≤ 𝔠) (hc : labels A q ⊆ ⋃ t, f t) : size A ≤ #T := by
  have hm : size A ≤ max #T 𝔠 := by
    apply le_trans (b := #(⋃ t, f t : Set (Label A)))
    · rw [← labels_size A q]
      exact mk_le_mk_of_subset hc
    apply (mk_iUnion_le _).trans
    exact (mul_le_mul' (le_max_left _ _) ((ciSup_le' hs).trans (le_max_right _ _))).trans_eq
      (mul_eq_self (aleph0_le_continuum.trans (le_max_right _ _)))
  exact (le_max_iff.mp hm).resolve_right (continuum_lt A).not_ge

theorem must_meet {D : Set (Model A q)} (hd : Dense D) : size A ≤ #D := by
  refine labels_cover (q := q) (fun x : D ↦ x.val.val) (fun x ↦ (bound x.val.mem).1) ?_
  intro i hi
  let y := smallPoint A q ⟨{i}, countable_singleton _, singleton_subset_iff.mpr hi⟩
  obtain ⟨x, hn, hx⟩ := mem_closure_iff.mp (hd y) _ (test_clopen i).isOpen (mem_singleton _)
  exact mem_iUnion.mpr ⟨⟨x, hx⟩, hn⟩

variable (A q)

theorem model_size : #(Model A q) = size A := by
  refine le_antisymm ?_ ((must_meet (A := A) (q := q) dense_univ).trans (mk_set_le _))
  cases q with
  | basic m => exact space_le A m
  | pieces =>
    let f (a : coords A) : Space A := ⟨supp a.val, a.val, a.property, rfl⟩
    have h : Function.Surjective f := by
      rintro ⟨_, a, ha, rfl⟩
      exact ⟨⟨a, ha⟩, rfl⟩
    exact (mk_le_of_surjective h).trans_eq (coords_card A)

theorem density : Cardinals.density (Model A q) = size A := by
  obtain ⟨D, hd, h⟩ := Cardinals.exists_dense_mk_le_density (Model A q)
  exact le_antisymm ((Cardinals.density_le_iff (aleph0_le_size A)).mpr
    ⟨univ, dense_univ, (mk_set_le _).trans_eq (model_size A q)⟩) ((must_meet hd).trans h)

theorem weight : Cardinals.weight (Model A q) = size A := by
  refine le_antisymm ?_ ((density A q).symm.le.trans (Cardinals.density_le_weight _))
  apply (Cardinals.weight_le_iff (aleph0_le_size A)).mpr
  let g (t : Model A q × parts (univ : Set (Label A))) := box t.1 t.2.val
  refine ⟨range g, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨t, rfl⟩
    exact (box_clopen _ t.2.property.1).isOpen
  · intro x U hx hu
    obtain ⟨K, hk, hs⟩ := RankedP.isOpen_iff.mp hu x hx
    let t : Model A q × parts (univ : Set (Label A)) := (x, ⟨K, hk, subset_univ _⟩)
    exact ⟨g t, mem_range_self _, mem_box, hs⟩
  simp only [mk_prod, lift_id, model_size]
  have hl : #(univ : Set (Label A)) ≤ size A := (mk_set_le _).trans (label_le A)
  have hp := (parts_bound hl (aleph0_le_size A)).trans_eq (size_countable_power A)
  exact (mul_le_mul' le_rfl hp).trans_eq (mul_eq_self (aleph0_le_size A))

end TopologyByExample.RankedSigma
