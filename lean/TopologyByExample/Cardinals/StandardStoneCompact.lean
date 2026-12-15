/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.SpacesAdvanced
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Character of a compact Hausdorff space

Shrink each member of an isolating family at a point. Compactness ensures
that the finite intersections of the resulting neighbourhoods form a local base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- Character is bounded by pseudocharacter in a compact Hausdorff space. -/
theorem character_le_pseudocharacter_of_compact (X : Type u) [TopologicalSpace X]
    [CompactSpace X] [T2Space X] : character X ≤ pseudocharacter X := by
  have hk := aleph0_le_pseudocharacter X
  rw [character_le_iff hk]
  intro x
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff (X := X) hk).mp le_rfl x
  have hx : x ∈ ⋂₀ B := he.symm ▸ mem_singleton x
  have hr (b : B) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ closure V ⊆ b.val := by
    obtain ⟨V, hV, hxV, hs⟩ :=
      isCompact_singleton.exists_isOpen_closure_subset
        (by simpa [nhdsSet_singleton] using
          (ho b.val b.property).mem_nhds (mem_sInter.mp hx _ b.property))
    exact ⟨V, hV, hxV rfl, hs⟩
  choose V hv hxv hs using hr
  let W := fun F : Finset B ↦ ⋂ b ∈ F, V b
  refine ⟨range W, ?_, ?_, mk_range_le.trans
    ((mk_finset_le_max_aleph0 B).trans (max_le hk hb))⟩
  · rintro _ ⟨F, rfl⟩
    exact ⟨isOpen_biInter_finset fun b _ ↦ hv b, mem_iInter₂.mpr fun b _ ↦ hxv b⟩
  intro U hU hxU
  have hcov : Uᶜ ⊆ ⋃ b, (closure (V b))ᶜ := by
    intro y hy
    by_contra h
    have hm : y ∈ ⋂₀ B := mem_sInter.mpr fun b hB ↦ hs ⟨b, hB⟩ (by
      by_contra hn
      exact h (mem_iUnion.mpr ⟨⟨b, hB⟩, hn⟩))
    rw [he, mem_singleton_iff] at hm
    exact hy (hm.symm ▸ hxU)
  obtain ⟨F, hF⟩ := hU.isClosed_compl.isCompact.elim_finite_subcover
    (fun b ↦ (closure (V b))ᶜ) (fun _ ↦ isClosed_closure.isOpen_compl) hcov
  refine ⟨W F, mem_range_self F, fun y hy ↦ ?_⟩
  by_contra hn
  obtain ⟨b, hB, hY⟩ := mem_iUnion₂.mp (hF hn)
  exact hY (subset_closure (mem_iInter₂.mp hy b hB))

assert_standard_axioms character_le_pseudocharacter_of_compact

end TopologyByExample.Cardinals.Standard
