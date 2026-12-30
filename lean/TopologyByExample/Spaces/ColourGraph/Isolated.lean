/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Vertical
public import TopologyByExample.Theorems.ColourGraph.Character

/-!
# Countability conditions on graphs over P-spaces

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

include g in
/-- Projection onto a T₁ P-space makes every countable subset closed. -/
theorem countable_closed [PSpace D] [T1Space D] : CountableSetsClosed X := by
  refine ⟨fun S hs ↦ ?_⟩
  have hc := (PSpace.isClosed_of_countable (hs.image g.base)).preimage g.continuous_base
  rwa [preimage_image_eq _ g.injective] at hc

variable {g}

/-- When each colour occurs over every nonempty base open set, an
isolated point of the graph projects to an isolated colour. -/
theorem Full.isolated (h : g.Full) (hi : HasIsolatedPoint X) : HasIsolatedPoint Y := by
  obtain ⟨x,hx⟩ := hi.exists_isOpen_singleton
  obtain ⟨H,K,ho,hk,hm,hs⟩ := g.rectangle hx (mem_singleton x)
  have he : K = {g.value x} := by
    refine subset_antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr hm.2)
    obtain ⟨z,hz,rfl⟩ := h H ho ⟨_,hm.1⟩ y
    exact congrArg g.value (show z = x from hs ⟨hz,hy⟩)
  exact ⟨g.value x,he ▸ hk⟩

/-- A graph over a T₁ P-space has no nonempty compact subset of countable
character when all colours are dense over the base and the space of
colours has no isolated points. -/
theorem Full.not_compact_character [PSpace D] [T1Space D] (h : g.Full)
    (hi : ¬ HasIsolatedPoint Y) : ¬ HasCompactSetOfCountableCharacter X := by
  have := g.countable_closed
  exact fun hc ↦ hi (h.isolated (isolated_of_compact_character hc))

end GraphMap

end TopologyByExample.ColourGraph
