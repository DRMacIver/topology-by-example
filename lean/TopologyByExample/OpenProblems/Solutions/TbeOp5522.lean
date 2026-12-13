/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

/-!
# TBE-OP-5522: Appert space has a homeomorphism of infinite order

We prove `¬ FrontierMined.PartialMatchAppertSpaceHasTorsionHomeomorphismGroup`. Consider the
permutation of `ℕ` that fixes `0`, sends each odd number `n` to `n + 2`, sends `2` to `1`, and
sends each even number `n ≥ 4` to `n - 2`: the positive numbers form the single orbit
`… → 6 → 4 → 2 → 1 → 3 → 5 → …`. It and its inverse move every number by at most two, so they map
sets of density zero to sets of density zero, and the permutation is a homeomorphism of Appert
space. Its `m`-th iterate sends `1` to `2m + 1`, so no positive iterate is the identity. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5522

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms.Appert
open TopologyByExample.Appert

/-- Fix `0`, send odd `n` to `n + 2`, `2` to `1`, and even `n ≥ 4` to `n - 2`. -/
def zigzag (n : ℕ) : ℕ :=
  if n = 0 then 0 else if n % 2 = 1 then n + 2 else if n = 2 then 1 else n - 2

/-- The inverse of `zigzag`. -/
def zigzagInv (n : ℕ) : ℕ :=
  if n = 0 then 0 else if n = 1 then 2 else if n % 2 = 1 then n - 2 else n + 2

/-- The permutation `zigzag` of `ℕ`, whose positive numbers form one infinite orbit. -/
def zigzagPerm : Equiv.Perm ℕ where
  toFun := zigzag
  invFun := zigzagInv
  left_inv n := by
    unfold zigzag zigzagInv
    split_ifs <;> first | omega | simp_all
  right_inv n := by
    unfold zigzag zigzagInv
    split_ifs <;> first | omega | simp_all

/-- The permutation `zigzag` fixes `0`. -/
theorem zigzagPerm_zero : zigzagPerm 0 = 0 := by
  change zigzag 0 = 0
  unfold zigzag
  simp

/-- The homeomorphism of Appert space given by `zigzag`. -/
def zigzagHomeo : TopologyByExample.Appert ≃ₜ TopologyByExample.Appert :=
  permHomeomorph zigzagPerm 2 zigzagPerm_zero (fun k ↦ by
      change k ≤ zigzag k + 2
      unfold zigzag
      split_ifs <;> omega)
    (fun k ↦ by
      change k ≤ zigzagInv k + 2
      unfold zigzagInv
      split_ifs <;> omega)

/-- The `m`-th iterate of `zigzag` sends `1` to `2m + 1`. -/
theorem zigzagHomeo_iterate (m : ℕ) :
    (zigzagHomeo : TopologyByExample.Appert → TopologyByExample.Appert)^[m] (ofNat 1) =
      ofNat (2 * m + 1) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [Function.iterate_succ_apply', ih]
    change ofNat (zigzag (2 * m + 1)) = ofNat (2 * (m + 1) + 1)
    congr 1
    unfold zigzag
    split_ifs <;> omega

/-- TBE-OP-5522 fails: Appert space does not have a torsion homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchAppertSpaceHasTorsionHomeomorphismGroup := by
  rintro ⟨h⟩
  obtain ⟨n, hn, hid⟩ := h zigzagHomeo
  have h1 := congrFun hid (ofNat 1)
  rw [zigzagHomeo_iterate, id] at h1
  have := ofNat_injective h1
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp5522
