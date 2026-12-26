/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.LocallyBounded
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Van Douwen's question below the first strongly inaccessible cardinal

The regular union property in the catalogue follows from Mathlib's
cofinality definition of regularity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions

/-- Soukup and Szentmiklóssy's affirmative solution to TBE-OP-2267. -/
theorem tbeOp2267 :
    RecentProgress3Part2.VanDouwenSzentmiklossyRegularBelowInaccessibleNoetherianBase := by
  intro X _ _ _ h
  apply NoetherianBase.below_inaccessible
  intro κ hκ
  exact h κ ⟨hκ.aleph0_lt, fun _ _ _ A hi ha ↦
    (card_iUnion_lt_iff_forall_of_isRegular (t := A) hκ.isRegular hi).mpr ha,
    fun _ hμ ↦ hκ.isStrongPrelimit hμ⟩

end TopologyByExample.OpenProblems.Solutions
