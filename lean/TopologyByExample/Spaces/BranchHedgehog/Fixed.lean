/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Space
public import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# The fixed-point property

If the root moves, retract onto the arm it moves into and
apply the interval fixed-point theorem. Since the fixed height
is positive, the original map fixes that point too.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

theorem fixed : FixedPointProperty Space := by
  constructor
  intro f hf
  by_cases ho : f root = root
  · exact ⟨root, ho⟩
  obtain ⟨w, hw⟩ := away ho
  obtain ⟨t, ht⟩ := PolishSpaces.unitInterval_fixedPointProperty.out (height w ∘ f ∘ arm w)
    ((continuous_height w).comp (hf.comp (continuous_arm w)))
  change height w (f (arm w t)) = t at ht
  have ht' : t ≠ 0 := by
    rintro rfl
    rw [arm_zero] at ht
    exact hw (congrArg (fun z : I ↦ z.val) ht)
  have hn : coord w (f (arm w t)) ≠ 0 :=
    fun he ↦ ht' (ht.symm.trans (Subtype.ext he))
  exact ⟨arm w t, (on_arm hn).symm.trans (congrArg _ ht)⟩

end TopologyByExample.BranchHedgehog
