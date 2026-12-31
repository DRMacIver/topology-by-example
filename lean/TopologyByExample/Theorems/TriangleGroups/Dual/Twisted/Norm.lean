/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Actions
public import Mathlib.Algebra.BigOperators.Module

/-!
# The cyclic norm in a representation

The norm commutes with equivariant maps. Its value is fixed
by the generator, and differences by the generator vanish
under the norm.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open Finset

variable {G A B : Type} [Group G] [AddCommGroup A] [AddCommGroup B]
  {a : Rep G A} {b : Rep G B}

/-- Sum over one period of the action of a group element. -/
def norm (a : Rep G A) (g : G) (n : ℕ) : Module.End ℤ A := ∑ i ∈ range n, a (g ^ i)

theorem norm_apply (a : Rep G A) (g : G) (n : ℕ) (x) :
    norm a g n x = ∑ i ∈ range n, a (g ^ i) x := LinearMap.sum_apply _ _ _

theorem Equivariant.norm_apply {f : A →ₗ[ℤ] B} (h : Equivariant a b f) (g : G) (n : ℕ) (x) :
    f (norm a g n x) = norm b g n (f x) := by
  rw [Twisted.norm_apply, map_sum, Twisted.norm_apply]
  exact sum_congr rfl fun i _ ↦ h _ _

theorem norm_next (a : Rep G A) (g : G) (n : ℕ) (x) :
    norm a g (n + 1) x = a (g ^ n) x + norm a g n x := by
  rw [norm_apply, sum_range_succ, add_comm, norm_apply]

theorem norm_first (a : Rep G A) (g : G) (n : ℕ) (x) :
    norm a g (n + 1) x = x + a g (norm a g n x) := by
  rw [norm_apply, sum_range_succ', pow_zero, act_one, add_comm, norm_apply, map_sum]
  exact congrArg (x + ·) (sum_congr rfl fun i _ ↦ by rw [pow_succ', act_mul])

theorem norm_fixed (a : Rep G A) {g : G} {n : ℕ} (h : g ^ n = 1) (x) :
    a g (norm a g n x) = norm a g n x := by
  have e := (norm_first a g n x).symm.trans (norm_next _ _ _ _)
  rw [h, act_one] at e
  exact add_left_cancel e

theorem norm_move (a : Rep G A) {g : G} {n : ℕ} (h : g ^ n = 1) (x) :
    norm a g n (a g x) = norm a g n x := by
  refine Eq.trans ?_ (norm_fixed a h x)
  rw [norm_apply, norm_apply, map_sum]
  exact sum_congr rfl fun k _ ↦ by rw [← act_mul, ← act_mul, ← pow_succ, ← pow_succ']

theorem norm_difference (a : Rep G A) {g : G} {n : ℕ} (h : g ^ n = 1) (x) :
    norm a g n (a g x - x) = 0 := by rw [map_sub, norm_move _ h, sub_self]

theorem difference_norm (a : Rep G A) (g : G) (n : ℕ) (x) :
    a g (norm a g n x) - norm a g n x = a (g ^ n) x - x := by
  have h := (norm_first a g n x).symm.trans (norm_next _ _ _ _)
  rw [add_comm x] at h
  exact sub_eq_sub_iff_add_eq_add.mpr h

end TopologyByExample.TriangleGroups.Dual.Twisted
