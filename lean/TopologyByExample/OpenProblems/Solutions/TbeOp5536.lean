/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
public import TopologyByExample.Spaces.BaloghSpaces

/-!
# TBE-OP-5536: Balogh's Dowker space is not separable

In `Balogh.Space = Balogh.Layers d`, every bottom-layer singleton `{⟨a, 0⟩}` is open because the
openness condition only constrains points of positive height. Since `Balogh.Index = Set ℕ` is
uncountable, these singletons form an uncountable family of pairwise disjoint nonempty open sets,
so `Balogh.Space` is not separable. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5536

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5536: `Balogh.Space` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchBaloghDowkerHasSeparable := by
  have hunc : ¬Countable Balogh.Index := fun _ ↦
    (not_le_of_gt Cardinal.aleph0_lt_continuum)
      (Cardinal.mk_set_nat ▸ Cardinal.mk_le_aleph0 (α := Balogh.Index))
  refine not_separableSpace_of_pairwiseDisjoint_open hunc
    (fun a : Balogh.Index ↦ ({⟨a, 0⟩} : Set Balogh.Space))
    (fun a ↦ (Balogh.isOpen_iff _ _).2 fun b n hb ↦ by cases hb)
    (fun a ↦ singleton_nonempty _)
    fun a b hab ↦ disjoint_singleton.2 fun h ↦ hab (congrArg Balogh.Layers.index h)

end TopologyByExample.OpenProblems.Solutions.TbeOp5536
