/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphMatch
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Obstruction to exchanging two points

In the oriented case an attempt to interchange two points would
reverse their horizontal order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Oriented

variable {A : Example}

theorem no_swap (h : Oriented A) {x y : A.graph} (hne : x ≠ y) (e : A.graph ≃ₜ A.graph)
    (hx : e x = y) (hy : e y = x) : False := by
  rcases lt_or_gt_of_ne (A.axis.injective.ne hne) with hl | hl
  · have ht := h e _ _ hl
    rw [hx, hy] at ht
    exact hl.not_gt ht
  have ht := h e _ _ hl
  rw [hx, hy] at ht
  exact hl.not_gt ht

theorem not_bihomogeneous (h : Oriented A) : ¬BihomogeneousSpace A.graph := by
  intro hb
  obtain ⟨e, he, he'⟩ := hb.out (A.axis.symm 0) (A.axis.symm 1)
  exact h.no_swap (A.axis.symm.injective.ne zero_ne_one) e he he'

theorem not_two (h : Oriented A) : ¬StronglyTwoHomogeneousSpace A.graph := by
  intro hs
  refine h.not_bihomogeneous ⟨fun x y ↦ ?_⟩
  by_cases he : x = y
  · exact ⟨Homeomorph.refl _, he, he.symm⟩
  exact hs.out x y y x he (Ne.symm he)

end Oriented

end TopologyByExample.JonesGraph
