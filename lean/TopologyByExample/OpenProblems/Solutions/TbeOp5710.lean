/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Spaces.RealDirectSum

/-!
# TBE-OP-5710: the countable direct sum of real lines has a homeomorphism of infinite order

We prove `¬ FrontierMined.PartialMatchRealDirectSumHasTorsionHomeomorphismGroup`: the direct
sum `ℝ^(∞)` of countably many real lines, with the inductive-limit topology, is a topological
group, so translation by the nonzero vector `e₀` is a homeomorphism; its `n`-th iterate is
translation by `n • e₀`, which moves every point when `n > 0`. So the homeomorphism group is not
torsion. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5710

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5710 fails: translation by the first basis vector is a homeomorphism of the countable
direct sum of real lines with no positive iterate equal to the identity. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealDirectSumHasTorsionHomeomorphismGroup := by
  rintro ⟨h⟩
  obtain ⟨n, hn, hid⟩ := h (Homeomorph.addRight (RealDirectSum.single 0 1))
  have key : ∀ m : ℕ,
      ((Homeomorph.addRight (RealDirectSum.single 0 1) : RealDirectSum ≃ₜ RealDirectSum) :
        RealDirectSum → RealDirectSum)^[m] 0 = (m : ℝ) • RealDirectSum.single 0 1 := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih]
      simp [add_smul]
  have h0 := congrFun hid 0
  rw [key] at h0
  have := congrArg (fun x : RealDirectSum ↦ x 0) h0
  simp only [RealDirectSum.smul_apply, RealDirectSum.single_apply, RealDirectSum.zero_apply,
    id] at this
  simp at this
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp5710
