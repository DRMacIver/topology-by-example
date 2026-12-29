/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SmallIncomparables.Bridge
public import TopologyByExample.OpenProblems.Resolved.TreePiWeights

/-!
# Two π-weights for the countable tree layer

Apply the small-base and continuum-base constructions for the rigid tree
layer in one model. The small bases come from the mixed iteration of
Hechler and Mathias forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.SmallIncomparables

open Forcing.SmallIncomparables

/-- The simultaneous π-weights of TBE-OP-11195. -/
theorem op11195 (h : Hypothesis) : FrontierMined.TreeLayerTwoPiWeights :=
  treeLayerTwoPiWeights_of_small
    ((aleph_one_le_iff.mpr aleph0_lt_continuum).lt_of_ne (Ne.symm h.1)) h.2.1
    (small_incomparables h.2.1 (levels h.2.2))

end TopologyByExample.OpenProblems.Resolved.SmallIncomparables
