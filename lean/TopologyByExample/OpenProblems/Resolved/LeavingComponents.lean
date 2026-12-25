/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Connected.Clopen
import Mathlib.Tactic

/-!
# Components which leave an open set

Let `L` be a closed connected set in a compact Hausdorff space, and let `O` be an open set which
does not contain `L`. Then the components of `L ∩ cl O` which meet `O` are not contained in `O`.
This is a form of the boundary bumping theorem.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.LeavingComponents

/-- A component of the trace of a continuum on the closure of an open set leaves the open set. -/
public theorem exists_leaving {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {L O : Set X} (hL : IsClosed L) (hLc : IsPreconnected L) (hO : IsOpen O) (hLO : ¬ L ⊆ O)
    {d : X} (hd : d ∈ L ∩ O) : ∃ C : Set X, C ⊆ L ∩ closure O ∧ IsCompact C ∧ IsPreconnected C ∧
      d ∈ C ∧ ¬ C ⊆ O := by
  have hF : IsClosed (L ∩ closure O) := hL.inter isClosed_closure
  have hdF : d ∈ L ∩ closure O := ⟨hd.1, subset_closure hd.2⟩
  have hc : CompactSpace ↥(L ∩ closure O) := isCompact_iff_compactSpace.1 hF.isCompact
  let d' : ↥(L ∩ closure O) := ⟨d, hdF⟩
  refine ⟨Subtype.val '' connectedComponent d', Subtype.coe_image_subset _ _,
    isClosed_connectedComponent.isCompact.image continuous_subtypeVal,
    isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn,
    ⟨d', mem_connectedComponent, rfl⟩, fun h ↦ hLO ?_⟩
  -- a clopen set around the component inside the open set
  obtain ⟨G, hG, hdG, hGO⟩ : ∃ G : Set ↥(L ∩ closure O), IsClopen G ∧ d' ∈ G ∧
      G ⊆ Subtype.val ⁻¹' O := by
    have h1 : ⋂ s : {s : Set ↥(L ∩ closure O) // IsClopen s ∧ d' ∈ s}, s.val ⊆
        Subtype.val ⁻¹' O := by
      rw [← connectedComponent_eq_iInter_isClopen d']
      exact fun x hx ↦ h ⟨x, hx, rfl⟩
    have hne : Nonempty {s : Set ↥(L ∩ closure O) // IsClopen s ∧ d' ∈ s} :=
      ⟨⟨univ, isClopen_univ, mem_univ _⟩⟩
    obtain ⟨s, hs⟩ := exists_subset_nhds_of_isCompact'
      (V := fun s : {s : Set ↥(L ∩ closure O) // IsClopen s ∧ d' ∈ s} ↦ s.val)
      (fun s t ↦ ⟨⟨s.val ∩ t.val, s.property.1.inter t.property.1, s.property.2, t.property.2⟩,
        inter_subset_left, inter_subset_right⟩)
      (fun s ↦ s.property.1.1.isCompact) (fun s ↦ s.property.1.1)
      ((hO.preimage continuous_subtypeVal).mem_nhdsSet.2 h1)
    exact ⟨s.val, s.property.1, s.property.2, hs⟩
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hG.2
  have h2 : IsClosed (Subtype.val '' (Subtype.val ⁻¹' W : Set ↥(L ∩ closure O))) :=
    hF.isClosedMap_subtypeVal _ hG.1
  have h3 : L ⊆ Subtype.val '' (Subtype.val ⁻¹' W : Set ↥(L ∩ closure O)) := by
    by_contra h4
    obtain ⟨x, hxL, hx⟩ := not_subset.1 h4
    have h5 := isPreconnected_closed_iff.1 hLc _ (L \ (O ∩ W)) h2 (hL.sdiff (hO.inter hW))
      (fun y hy ↦ ?_) ⟨d, hd.1, d', hdG, rfl⟩ ⟨x, hxL, hxL, fun h ↦ hx
        ⟨⟨x, hxL, subset_closure h.1⟩, h.2, rfl⟩⟩
    · obtain ⟨y, -, ⟨y', hy', rfl⟩, h6⟩ := h5
      exact h6.2 ⟨hGO hy', hy'⟩
    · by_cases h6 : y ∈ O ∩ W
      · exact Or.inl ⟨⟨y, hy, subset_closure h6.1⟩, h6.2, rfl⟩
      · exact Or.inr ⟨hy, h6⟩
  intro x hx
  obtain ⟨y, hy, rfl⟩ := h3 hx
  exact hGO hy

end TopologyByExample.OpenProblems.Resolved.LeavingComponents
