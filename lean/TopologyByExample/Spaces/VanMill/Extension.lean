/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VanMill.Connected

/-!
# Translations from a small set of values and displacements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

/-- For a countable-to-one map the exceptional fibres form a small set.
The displacement is constant on the dense connected remainder. -/
theorem extend_of_small {G : Type} [AddCommGroup G] [TopologicalSpace G]
    [MetrizableSpace G] [IsTopologicalAddGroup G] (bool : ∀ x : G, x + x = 0)
    (del : ∀ {A : Set G}, #A < 𝔠 → Dense Aᶜ ∧ IsPreconnected Aᶜ)
    (A : Set G) (ha : A.Countable) (f : G → G) (hf : ContinuousOn f Aᶜ)
    (hc : ∀ y, {x | x ∈ Aᶜ ∧ f x = y}.Countable)
    (diag : ∃ S : Set G, #S < 𝔠 ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S) :
    ∃ a : G, ∀ x ∈ Aᶜ, f x = x + a := by
  obtain ⟨S, hs, h⟩ := diag
  let F := fun y : S ↦ {x | x ∈ Aᶜ ∧ f x = y.val}
  let D := A ∪ ⋃ y, F y
  have hd : #D < 𝔠 := by
    apply (mk_union_le _ _).trans_lt
    refine add_lt_of_lt aleph0_le_continuum
      ((le_aleph0_iff_set_countable.mpr ha).trans_lt aleph0_lt_continuum) ?_
    apply (mk_iUnion_le F).trans_lt
    exact mul_lt_of_lt aleph0_le_continuum hs
      ((ciSup_le' fun y : S ↦ le_aleph0_iff_set_countable.mpr (hc y.val)).trans_lt
        aleph0_lt_continuum)
  have sub : Dᶜ ⊆ Aᶜ := compl_subset_compl.mpr subset_union_left
  let g := fun x ↦ f x + x
  have hg : g '' Dᶜ ⊆ S := by
    rintro _ ⟨x, hx, rfl⟩
    exact (h x (sub hx)).resolve_left fun he ↦ hx (Or.inr
      (mem_iUnion.mpr ⟨⟨f x, he⟩, sub hx, rfl⟩))
  obtain ⟨dense, conn⟩ := del hd
  obtain ⟨p, hp⟩ := dense.nonempty
  have eq : EqOn f (fun x ↦ x + g p) Dᶜ := by
    intro x hx
    have he : g x = g p := by
      by_contra hn
      exact hs.not_ge ((large_connected (conn.image g
        ((hf.mono sub).add continuousOn_id)) (mem_image_of_mem g hx)
        (mem_image_of_mem g hp) hn).trans (mk_le_mk_of_subset hg))
    change f x = x + g p
    rw [← he, show g x = f x + x from rfl, add_comm, add_assoc, bool, add_zero]
  exact ⟨g p, fun _ hx ↦ eq.of_subset_closure hf
    (continuous_id.add continuous_const).continuousOn sub (fun x _ ↦ dense x) hx⟩

end TopologyByExample.VanMill
