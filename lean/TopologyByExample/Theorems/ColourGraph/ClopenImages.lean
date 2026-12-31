/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Vertical
public import TopologyByExample.Theorems.CompleteProperties

/-!
# A clopen separator on a graph descends to the second coordinate

Every colour occurs above each nonempty open piece of the base,
so a local clopen description is enough for separation of fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X D Y : Type*} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace Y]

namespace GraphMap

variable (g : GraphMap X D Y) {A B : Set X}

variable {g} [BaireSpace D] [PSpace D] [Nonempty D]
  [RegularSpace Y] [SecondCountableTopology Y]

/-- Clopen separation of inverse images gives clopen separation in
the second coordinate. -/
theorem Full.descend (h : g.Full) {S T : Set Y} (ha : IsClopen A)
    (hs : g.value ⁻¹' S ⊆ A) (ht : g.value ⁻¹' T ⊆ Aᶜ) :
    ∃ V, IsClopen V ∧ S ⊆ V ∧ T ⊆ Vᶜ := by
  obtain ⟨U,V,ho,hn,-,hv,he⟩ := h.local_clopen ha isOpen_univ univ_nonempty
  refine ⟨V,hv,fun y hy ↦ ?_,fun y hy ↦ ?_⟩
  · obtain ⟨x,hx,rfl⟩ := h U ho hn y
    exact (he x hx).mp (hs hy)
  obtain ⟨x,hx,rfl⟩ := h U ho hn y
  exact fun hm ↦ ht hy ((he x hx).mpr hm)

/-- If the second coordinate is connected, two prescribed fibres
cannot be separated by a clopen subset of the graph. -/
theorem Full.no_separator [PreconnectedSpace Y] (h : g.Full) (a b : Y) :
    ¬ ∃ U, IsClopen U ∧ g.value ⁻¹' {a} ⊆ U ∧ g.value ⁻¹' {b} ⊆ Uᶜ := by
  rintro ⟨U,hu,ha,hb⟩
  obtain ⟨V,hv,hs,ht⟩ := h.descend hu ha hb
  exact ht (mem_singleton b) ((hv.eq_univ ⟨a,hs (mem_singleton a)⟩).symm.subset (mem_univ b))

/-- Strong zero-dimensionality of the graph implies strong
zero-dimensionality of the space of colours. -/
theorem Full.strongly_zero_dimensional (h : g.Full) [StronglyZeroDimensionalSpace X] :
    StronglyZeroDimensionalSpace Y := by
  refine ⟨fun S T hs ht hd ↦ ?_⟩
  obtain ⟨U,hu,ha,hb⟩ := StronglyZeroDimensionalSpace.out _ _
    (hs.preimage g.continuous_value) (ht.preimage g.continuous_value)
    (hd.preimage g.value)
  exact h.descend hu ha hb

end GraphMap

end TopologyByExample.ColourGraph
