/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailFactor
public import TopologyByExample.Spaces.PLots

/-!
# The second uncountable ordinal as an alphabet

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open PLotsSpace

theorem long_second : Long OmegaTwo :=
  long_of_bound OmegaTwo.exists_gt_of_omegaOne

theorem second_counterexample :
    RFactorizableGroup (Space OmegaTwo) ∧ ¬WeaklyLindelofSpace (Space OmegaTwo) :=
  ⟨factor (.inr long_second), not_weak long_second.not_short⟩

end TopologyByExample.OrdinalTail
