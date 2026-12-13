/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles

/-!
# TBE-OP-5541: Ultrafilter bridge tree over Balogh's Dowker space is not separable

`BridgeProfiles.BaloghOnly` is `BiconnectedBridgeTree Balogh.Space`. Since `Balogh.Space` is
uncountable, the strict descendant subtrees of distinct base points form uncountably many
pairwise disjoint nonempty open sets, so `BridgeProfiles.BaloghOnly` is not separable. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5541

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5541: `BridgeProfiles.BaloghOnly` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchBridgeTreeBaloghHasSeparable := by
  have hunc : ¬Countable Balogh.Space := fun _ ↦ by
    have hI : Countable Balogh.Index :=
      Function.Injective.countable (f := fun a : Balogh.Index ↦ (⟨a, 0⟩ : Balogh.Space))
        fun _ _ h ↦ congrArg Balogh.Layers.index h
    exact (not_le_of_gt Cardinal.aleph0_lt_continuum)
      (Cardinal.mk_set_nat ▸ Cardinal.mk_le_aleph0 (α := Balogh.Index))
  exact biconnectedBridgeTree_not_separableSpace_of_uncountable hunc

end TopologyByExample.OpenProblems.Solutions.TbeOp5541
