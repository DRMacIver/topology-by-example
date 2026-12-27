/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionClip
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Condensation points and a lower bound for tightness

A large nowhere dense subspace of a hereditarily Lindelöf
space has a point where every neighbourhood meets the
punctured subspace in more than the deletion bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal Cardinals IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem condensation [HereditarilyLindelofSpace X] {F : Set X}
    (hk : ℵ₀ ≤ κ) (hf : κ < #F) :
    ∃ p ∈ F, ∀ V, IsOpen V → p ∈ V → κ < #(V ∩ (F \ {p}) : Set X) := by
  by_contra! h
  choose V hv hx hb using fun x : F ↦ h x x.property
  have hc (x : F) : #(V x ∩ F : Set X) ≤ κ := by
    have hs : V x ∩ F ⊆ insert x.val (V x ∩ (F \ {x.val})) := by
      intro y hy
      exact or_iff_not_imp_left.mpr fun hn ↦ ⟨hy.1, hy.2, hn⟩
    exact (mk_le_mk_of_subset hs).trans (mk_insert_le.trans
      (Cardinal.add_le_of_le hk (hb x) (one_le_aleph0.trans hk)))
  obtain ⟨T, ht, he⟩ := eq_open_union_countable V hv
  have hs : F ⊆ ⋃ i ∈ T, V i ∩ F := by
    intro y hy
    obtain ⟨i, hi, hym⟩ := mem_iUnion₂.mp
      (he.ge (mem_iUnion.mpr ⟨⟨y, hy⟩, hx _⟩))
    exact mem_iUnion₂.mpr ⟨i, hi, hym, hy⟩
  exact hf.not_ge ((mk_le_mk_of_subset hs).trans
    ((mk_biUnion_le (fun i ↦ V i ∩ F) T).trans
      (Cardinal.mul_le_of_le hk ((le_aleph0_iff_set_countable.mpr ht).trans hk)
        (ciSup_le' fun i ↦ hc i))))

theorem lower [HereditarilyLindelofSpace X] {F : Set X} (hn : IsNowhereDense F)
    (hf : max ℵ₀ κ < #F) : Order.succ (max ℵ₀ κ) ≤ tightness (Space X κ) := by
  obtain ⟨p, -, h⟩ := condensation (le_max_left _ _) hf
  let x : Space X κ := toBase.symm p
  let A := F \ {p}
  have hx : x ∈ closure (toBase ⁻¹' A) := closure_iff.mpr
    (.inr fun V hv hx hE ↦ (h V hv hx).not_ge (mem_ideal.mp hE).2)
  rw [Order.succ_le_iff]
  by_contra! hc
  obtain ⟨C, hs, he, hm⟩ := (tightness_le_iff (le_max_left _ _)).mp hc _ x hx
  have hC : toBase '' C ∈ ideal X κ := ⟨(hn.mono sdiff_subset).mono (image_subset_iff.mpr hs),
    mk_image_le.trans he⟩
  have hcl := isClosed_of_mem hC
  rw [preimage_image_eq _ toBase.injective] at hcl
  exact (hs (closure_minimal Subset.rfl hcl hm)).2 rfl

end TopologyByExample.ThinDeletion
