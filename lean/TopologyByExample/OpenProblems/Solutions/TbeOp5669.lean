/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms

/-!
# TBE-OP-5669: the modified Fort space on ℝ has a fixed-point-free homeomorphism

The modified Fort space on `ℝ` is `ℝ ⊕ Bool`, where a set is open when, if it contains one of
the two new points, it contains all but finitely many reals; its topology does not involve the
topology of `ℝ`. So any bijection of `ℝ` together with any permutation of the two new points is a
homeomorphism.
Translating the reals by `1` and exchanging the two new points gives a homeomorphism without
fixed points. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5669

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms


/-- TBE-OP-5669 fails: translating the reals by `1` and exchanging the two new points is a
fixed-point-free homeomorphism of the modified Fort space on `ℝ`. -/
theorem disproved : ¬ FrontierMined.PartialMatchModifiedFortHasHomeomorphismFixedPointProperty := by
  intro h
  obtain ⟨x, hx⟩ := h.out (modifiedFortHomeomorph (Equiv.addRight (1 : ℝ)) (Equiv.swap false true))
  induction x with
  | coe x =>
    rw [modifiedFortHomeomorph_some, ModifiedFort.some_inj] at hx
    simp at hx
  | infty b =>
    rw [modifiedFortHomeomorph_infty, ModifiedFort.infty_inj] at hx
    cases b <;> simp at hx

end TopologyByExample.OpenProblems.Solutions.TbeOp5669
