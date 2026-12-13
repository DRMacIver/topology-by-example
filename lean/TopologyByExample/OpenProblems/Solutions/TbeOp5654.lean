/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-!
# TBE-OP-5654: the long ray is not strongly locally homogeneous

We prove `¬ FrontierMined.PartialMatchLongRayHasStronglyLocallyHomogeneous`. Removing the least
point `0` of the long ray leaves a connected space, while removing any other point disconnects
it, so every autohomeomorphism fixes `0`. Every open set containing `0` also contains some point
`b > 0`, and no autohomeomorphism (supported in that set or not) sends `0` to `b`. So strong local
homogeneity fails at `0`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5654

open Set TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-- TBE-OP-5654 fails: the long ray is not strongly locally homogeneous at its least point,
which every autohomeomorphism fixes. -/
theorem disproved : ¬FrontierMined.PartialMatchLongRayHasStronglyLocallyHomogeneous := by
  intro hS
  obtain ⟨U, hUo, hU, -, htrans⟩ := hS.out (⊥ : LongRay) univ isOpen_univ trivial
  have hcl : (⊥ : LongRay) ∈ closure (Ioi ⊥) := by
    rw [closure_Ioi' (exists_gt (⊥ : LongRay))]
    exact Set.self_mem_Ici
  obtain ⟨b, hbU, hb⟩ := mem_closure_iff.1 hcl U hUo hU
  obtain ⟨h, hh, -⟩ := htrans ⊥ hU b hbU
  exact (show (⊥ : LongRay) < b from hb).ne (hh ▸ longRay_homeo_bot h).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp5654
