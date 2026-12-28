/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceRemainder
public import TopologyByExample.Theorems.SmallDiagonalLimits
import Mathlib.Analysis.Real.Cardinality

/-!
# A continuum cube in the remainder obstructs a small diagonal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.SequenceRemainder

/-- The remainder has uncountably many nontrivial factors. -/
theorem cube_not_smallDiagonal : ¬ SmallDiagonal Cube := by
  intro h
  have he := embedding denseCube bad
  have hs := SmallDiagonal.of_injective he.continuous he.injective h
  have hc := SmallDiagonal.countable_nontrivial (A := fun _ : unitInterval ↦ unitInterval) hs
  have ht : Countable unitInterval :=
    countable_univ_iff.mp (hc.mono fun _ _ ↦ inferInstanceAs (Nontrivial unitInterval))
  exact zero_lt_one.not_ge (Cardinal.Real.Icc_countable_iff.mp (countable_coe_iff.mp ht))

end TopologyByExample.SequenceRemainder
