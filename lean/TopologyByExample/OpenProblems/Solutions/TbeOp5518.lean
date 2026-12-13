/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

/-!
# TBE-OP-5518: Appert space has a non-abelian homeomorphism group

We prove `¬ FrontierMined.PartialMatchAppertSpaceHasAbelianHomeomorphismGroup`. The transpositions
of `1` and `2` and of `2` and `3` fix `0` and move every number by at most one, so they map sets of
density zero to sets of density zero and are homeomorphisms of Appert space. They do not commute.
A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5518

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms.Appert
open TopologyByExample.Appert

private theorem le_swap_succ (a : ℕ) (k : ℕ) : k ≤ Equiv.swap a (a + 1) k + 1 := by
  rw [Equiv.swap_apply_def]
  split_ifs <;> omega

private theorem swap_zero (a : ℕ) (ha : a ≠ 0) : Equiv.swap a (a + 1) 0 = 0 :=
  Equiv.swap_apply_of_ne_of_ne (Ne.symm ha) (by omega)

/-- The homeomorphism of Appert space exchanging `a` and `a + 1`, for `a ≠ 0`. -/
private def swapHomeo (a : ℕ) (ha : a ≠ 0) :
    TopologyByExample.Appert ≃ₜ TopologyByExample.Appert :=
  permHomeomorph (Equiv.swap a (a + 1)) 1 (swap_zero a ha) (le_swap_succ a)
    (by simpa using le_swap_succ a)

/-- TBE-OP-5518 fails: Appert space does not have an abelian homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchAppertSpaceHasAbelianHomeomorphismGroup := by
  rintro ⟨h⟩
  have h1 := DFunLike.congr_fun (h (swapHomeo 1 one_ne_zero) (swapHomeo 2 two_ne_zero)) (ofNat 1)
  simp only [Homeomorph.trans_apply, swapHomeo, permHomeomorph_ofNat] at h1
  have h2 := ofNat_injective h1
  rw [Equiv.swap_apply_def, Equiv.swap_apply_def, Equiv.swap_apply_def,
    Equiv.swap_apply_def] at h2
  simp at h2

end TopologyByExample.OpenProblems.Solutions.TbeOp5518
