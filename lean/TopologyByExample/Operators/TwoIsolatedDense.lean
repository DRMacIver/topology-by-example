/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.TwoOpenPoints
public import TopologyByExample.Theorems.DenseSets

/-!
# The dense isolated pair

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TwoOpenPoints

/-- The tips witness density of the isolated points. -/
theorem denseIsolated {X : Type*} [TopologicalSpace X] :
    DenseIsolatedPoints (TwoOpenPoints X) := by
  have hd : Dense (range (@tip X)) := dense_tips
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨_, hx, b, rfl⟩ := hd.inter_open_nonempty U hu hn
  exact ⟨_, hx, isOpen_tip b⟩

end TopologyByExample.TwoOpenPoints
