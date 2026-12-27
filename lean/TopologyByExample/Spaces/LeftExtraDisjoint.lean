/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftExtraLayer
public import TopologyByExample.Spaces.LeftDeletionNonregular
public import TopologyByExample.Theorems.Collectionwise

/-!
# A closed discrete set without disjoint neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

variable {I : Rule}

theorem not_collectionwise (hi : Thin I) : ¬CollectionwiseHausdorffSpace (Line I) := by
  intro h
  let x : Line I := ⟨0⟩
  obtain ⟨B, hb, hd, hc⟩ := (RightGaps.singleton x.val).next_layer
  have ha := (RightGaps.singleton x.val).union hb
  let D : Set (Line I) := val ⁻¹' ({x.val} ∪ B)
  have he : IsDiscrete D := by
    refine isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S hs ↦ ?_
    have ht : val '' S ⊆ {x.val} ∪ B := image_subset_iff.mpr hs
    refine ⟨S, ?_, inter_eq_left.mpr hs⟩
    simpa only [preimage_image_eq _ (show Injective (val : Line I → ℝ) from
      fun _ _ e ↦ Line.ext e)] using (ha.mono ht).closed I
  obtain ⟨U, ho, hp, hh⟩ := h.expand D (ha.closed I) he
  let i : D := ⟨x, Or.inl rfl⟩
  obtain ⟨V, hv, hs⟩ := closed_neighbourhood hi isClosed_closure
    (mem_of_superset ((ho i).mem_nhds (hp i)) subset_closure)
  obtain ⟨t, ht, ht'⟩ := mem_closure_iff_nhds.mp (hc rfl) V hv
  let j : D := ⟨⟨t⟩, Or.inr ht'⟩
  have hij : i ≠ j := by
    intro h'
    have : x.val = t := congrArg (fun k : D ↦ k.val.val) h'
    exact disjoint_left.mp hd (mem_singleton_iff.mpr this.symm) ht'
  have hm : j.val ∈ closure (U i) := hs ht
  obtain ⟨_, h₁, h₂⟩ := mem_closure_iff.mp hm _ (ho j) (hp j)
  exact disjoint_left.mp (hh hij) h₂ h₁

end TopologyByExample.LeftDeletion.Line
