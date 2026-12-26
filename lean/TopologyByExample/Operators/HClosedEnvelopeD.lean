/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.HClosedEnvelope
public import TopologyByExample.Theorems.DowkerTransfers
import Mathlib.Tactic.TypeStar

/-!
# Closed D-subspaces of H-closed envelopes

The image of a Tychonoff space in the refined product is closed,
so a closed discrete kernel argument applies to that image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.HClosedEnvelope

variable {X : Type*} [TopologicalSpace X]

/-- The van Douwen D-space property passes from the envelope to a Tychonoff base. -/
theorem vanDouwenD (ht : CompletelyRegularSpace X ∧ T2Space X)
    (h : VanDouwenDSpace (HClosedEnvelope X)) : VanDouwenDSpace X := by
  obtain ⟨_, _⟩ := ht
  let : T35Space X := {}
  exact h.of_closedEmbedding closed_base

end TopologyByExample.HClosedEnvelope
