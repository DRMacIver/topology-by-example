/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.TbeOp5711

/-!
# TBE-OP-5713: the real layered space does not have a torsion homeomorphism group

The real layered space has integer levels, each an ordered copy of `ℝ`, with the topology of
upper sets of a partial order. The map `(n, t) ↦ (n, t + 1)` preserves the order, so it is a
homeomorphism; its `k`-th iterate sends `(0, 0)` to `(0, k)`, so no positive iterate is the
identity. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5713

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.Spaces.RealLayeredSpace TopologyByExample.OpenProblems.Solutions.TbeOp5711

/-- The iterates of the shift by one within a level. -/
theorem iterate_shift (k : ℕ) (x : X) : (shift 0 1 : X → X)^[k] x = ⟨x.n, x.r + k⟩ := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih, shift_apply]
    push_cast
    congr 1 <;> ring

/-- TBE-OP-5713 fails: the real layered space does not have a torsion homeomorphism group. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealLayeredSpaceHasTorsionHomeomorphismGroup := by
  rintro ⟨h⟩
  obtain ⟨k, hk, hid⟩ := h (shift 0 1)
  have := congrArg X.r (congrFun hid ⟨0, 0⟩)
  rw [iterate_shift] at this
  simp at this
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp5713
