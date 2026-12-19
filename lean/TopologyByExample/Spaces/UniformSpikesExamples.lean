/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformSpikesEscape
public import TopologyByExample.Spaces.UniformSpikesGroup

/-!
# Countable and uncountable arm sets

On countably many arms a countable dense set can avoid all poles,
while another contains a pole.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.UniformSpikes

theorem countable_not_cdh (s : Bool) :
    ¬CountableDenseHomogeneousSpace (Space (ℕ × Bool) s) :=
  let := separable (ℕ × Bool) s
  not_cdh _ _

end TopologyByExample.UniformSpikes
