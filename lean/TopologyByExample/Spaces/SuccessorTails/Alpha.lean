/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SuccessorTails.Tests
public import TopologyByExample.Theorems.CompactAlpha
import all TopologyByExample.Spaces.SuccessorTails.Compact

/-!
# Amalgamation of convergent sets in the ordinal example

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OmegaOneEventualSuccessors

noncomputable section

theorem alpha : Alpha.Space .one Space := by
  have : Alpha.Space .one OmegaOne := Alpha.firstCountable
  exact Alpha.one_of_compact_tests toOrder (fun _ h ↦ continuousOn_toO h)
    (fun _ _ ↦ continuous_ofO.continuousOn)

theorem power_alpha : Alpha.Space .one (ℕ → Space) :=
  Alpha.one_power_of_compact_tests toOrder (fun _ h ↦ continuousOn_toO h) continuous_ofO

end

end TopologyByExample.OmegaOneEventualSuccessors
