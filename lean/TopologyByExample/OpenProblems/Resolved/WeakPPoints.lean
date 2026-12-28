/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.WeakP
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters

/-!
# Weak P-points among uniform ultrafilters over ω₁

Apply the Baker–Kunen theorem at the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

/-- Baker and Kunen's affirmative solution to TBE-OP-1739. -/
theorem tbeOp1739 : BetaNatAndUltrafilters.UniformOmega1HasWeakPAleph2Point := by
  have hx : Cardinal.mk OrdinalCombinatorics.OmegaOne = Cardinal.aleph 1 := by
    simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
  exact WeakPPoints.exists_weak_point Cardinal.isRegular_aleph_one hx

end TopologyByExample.OpenProblems.Solutions
