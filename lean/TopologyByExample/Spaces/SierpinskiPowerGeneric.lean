/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericPoints

/-!
# Generic points of Sierpiński powers

The point that chooses the open point in every factor is generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.SierpinskiPower

/-- Every product of copies of the Sierpiński space has a generic point. -/
theorem hasGenericPoint {I : Type*} : HasGenericPoint (I → Prop) := by
  refine ⟨fun _ ↦ True, fun x ↦ specializes_pi.mpr fun i ↦ ?_⟩
  by_cases h : x i <;> simp [h, Specializes]

end TopologyByExample.SierpinskiPower
