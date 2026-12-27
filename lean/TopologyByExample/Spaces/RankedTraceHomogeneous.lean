/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceActions
public import TopologyByExample.Spaces.RankedTraceDense
public import TopologyByExample.Spaces.RankedTraceInterpolation
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Countable dense homogeneity of all analytic extensions

Both matching properties hold without requiring continuity of the chosen bijection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem cdh : CountableDenseHomogeneousSpace (Space r) := by
  refine ⟨fun D E hD hd hE he ↦ ?_⟩
  obtain ⟨g, h⟩ := interpolation
    (hD.image out) (dense_iff.mp hd) (hE.image out) (dense_iff.mp he)
  refine ⟨lift r g, ?_⟩
  apply image_injective.mpr out.injective
  rw [image_image]
  rw [image_image] at h
  exact h

theorem bihomogeneous : BihomogeneousSpace (Space r) := by
  refine ⟨fun x y ↦ ⟨lift r (Motion.reflection (out x + out y)),
    out.injective ?_, out.injective ?_⟩⟩
  · exact add_sub_cancel_left _ _
  · exact add_sub_cancel_right _ _

end TopologyByExample.RankedTrace
