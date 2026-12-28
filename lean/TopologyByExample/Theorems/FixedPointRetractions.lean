/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.ContinuousMap.Basic

/-!
# Fixed points on retracts

Retractions carry the fixed-point property to the target.
The ambient space and retract may be in different universes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous self-map of a retract extends to a self-map with image in the retract. -/
theorem FixedPointProperty.of_retraction [h : FixedPointProperty X]
    (r : C(X, Y)) (i : C(Y, X)) (hr : ∀ y, r (i y) = y) : FixedPointProperty Y := by
  refine ⟨fun g hg ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.out (fun x ↦ i (g (r x))) (i.continuous.comp (hg.comp r.continuous))
  exact ⟨r x, (hr _).symm.trans (congrArg r hx)⟩

end TopologyByExample
