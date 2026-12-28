/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.Finsupp.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Tactic.Abel

/-!
# A Heisenberg group on two copies of the finite-support plane

Use the evaluation pairing between a discrete vector space and the same
space with the weak topology from its finite-support dual. The third
coordinate is central, with multiplication twisted by evaluation.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open scoped commutatorElement

namespace TopologyByExample.OpenProblems.Resolved.WeakPair

/-- The two-element field. -/
abbrev B := ZMod 2

/-- Finitely supported vectors. -/
abbrev V := ℕ →₀ B

/-- The finite-support vectors in the row carry the discrete topology. -/
scoped instance : TopologicalSpace V := ⊥
scoped instance : DiscreteTopology V := ⟨rfl⟩

/-- Two independent copies of the finite-support space. -/
abbrev D := V × V

/-- The ordinary finite-support scalar product. -/
def dot (x y : V) : B := x.sum (fun i z ↦ z * y i)

theorem dot_add (u v w : V) : dot (u + v) w = dot u w + dot v w :=
  Finsupp.sum_add_index' (fun _ ↦ zero_mul _) (fun _ _ _ ↦ add_mul ..)

theorem dot_add_right (u v w : V) : dot u (v + w) = dot u v + dot u w := by
  simp only [dot, Finsupp.sum, Finsupp.add_apply, mul_add, Finset.sum_add_distrib]

theorem dot_zero (u : V) : dot u 0 = 0 := by simp [dot]

theorem zero_dot (u : V) : dot 0 u = 0 := by simp [dot]

theorem dot_neg (u v : V) : dot (-u) v = -dot u v := by
  apply eq_neg_of_add_eq_zero_left
  rw [← dot_add, neg_add_cancel, zero_dot]

theorem dot_comm (u v : V) : dot u v = dot v u := by
  induction u using Finsupp.induction with
  | zero => rw [zero_dot, dot_zero]
  | single_add i z u _ _ ih =>
    rw [dot_add, dot_add_right, ih]
    congr 1
    unfold dot
    rw [Finsupp.sum_single_index (by simp only [zero_mul])]
    by_cases hi : i ∈ v.support
    · simp only [Finsupp.sum, Finsupp.single_apply, mul_comm, ite_mul, zero_mul, Finset.sum_ite_eq,
        hi, ↓reduceIte]
    · simp [Finsupp.sum, Finsupp.single_apply, hi, Finsupp.notMem_support_iff.mp hi]

/-- The coordinate vector at a given index. -/
def spike (n : ℕ) : V := Finsupp.single n 1

theorem dot_spike (u : V) (n : ℕ) : dot (spike n) u = u n := by
  simp [dot, spike]

/-- Symmetric pairing, with the second copy tested against the first. -/
def pair (x y : D) : B := dot x.1 y.1 + dot x.2 y.2

theorem pair_comm (x y : D) : pair x y = pair y x := by
  rw [pair, pair, dot_comm x.1, dot_comm x.2]

theorem pair_add (x y z : D) : pair (x + y) z = pair x z + pair y z := by
  simp only [pair, Prod.fst_add, Prod.snd_add, dot_add]
  abel

theorem pair_add_right (x y z : D) : pair x (y + z) = pair x y + pair x z := by
  rw [pair_comm, pair_add, pair_comm y, pair_comm z]

theorem zero_pair (x : D) : pair 0 x = 0 := by simp [pair, zero_dot]

theorem pair_zero (x : D) : pair x 0 = 0 := by rw [pair_comm, zero_pair]

theorem pair_neg (x y : D) : pair (-x) y = -pair x y := by
  apply eq_neg_of_add_eq_zero_left
  rw [← pair_add, neg_add_cancel, zero_pair]

theorem pair_neg_right (x y : D) : pair x (-y) = -pair x y := by
  rw [pair_comm, pair_neg, pair_comm y]

theorem test_left (d : D) (n : ℕ) : pair (spike n, 0) d = d.1 n := by
  simp [pair, dot_spike, zero_dot]

theorem test_right (d : D) (n : ℕ) : pair (0, spike n) d = d.2 n := by
  simp [pair, dot_spike, zero_dot]

theorem separates {x y : D} (h : ∀ d, pair d x = pair d y) : x = y := by
  apply Prod.ext <;> ext n
  · simpa only [test_left] using h (spike n, 0)
  · simpa only [test_right] using h (0, spike n)

/-- The underlying Heisenberg group. -/
structure G where
  /-- Discrete row. -/
  d : D
  /-- Weak column. -/
  e : D
  /-- Central bit. -/
  z : B

instance : Mul G := ⟨fun p q ↦ ⟨p.d + q.d, p.e + q.e, p.z + q.z + pair p.d q.e⟩⟩
instance : One G := ⟨⟨0, 0, 0⟩⟩
instance : Inv G := ⟨fun p ↦ ⟨-p.d, -p.e, -p.z + pair p.d p.e⟩⟩

theorem mul_mk (p q : G) : p * q = ⟨p.d + q.d, p.e + q.e, p.z + q.z + pair p.d q.e⟩ :=
  rfl

theorem one_mk : (1 : G) = ⟨0, 0, 0⟩ := rfl

theorem inv_mk (p : G) : p⁻¹ = ⟨-p.d, -p.e, -p.z + pair p.d p.e⟩ := rfl

instance : Group G where
  mul_assoc a b c := by
    simp only [mul_mk, G.mk.injEq, pair_add, pair_add_right]
    exact ⟨add_assoc .., add_assoc .., by abel⟩
  one_mul p := by cases p; simp [mul_mk, one_mk, zero_pair]
  mul_one p := by cases p; simp [mul_mk, one_mk, pair_zero]
  inv_mul_cancel p := by
    simp only [mul_mk, inv_mk, one_mk, G.mk.injEq, pair_neg, neg_add_cancel, true_and]
    abel

/-- The weak column subgroup. -/
def axis (e : D) : G := ⟨0, e, 0⟩

/-- The discrete row subgroup. -/
def row (d : D) : G := ⟨d, 0, 0⟩

/-- The central subgroup. -/
def bit (b : B) : G := ⟨0, 0, b⟩

theorem comm_axis (g : G) (e : D) : ⁅g, axis e⁆ = bit (pair g.d e) := by
  simp only [commutatorElement_def, mul_mk, inv_mk, axis, bit, G.mk.injEq, pair_add,
    pair_neg_right, pair_neg, zero_pair]
  exact ⟨by abel, by abel, by abel⟩

theorem comm_row (d : D) (g : G) : ⁅row d, g⁆ = bit (pair d g.e) := by
  simp only [commutatorElement_def, mul_mk, inv_mk, row, bit, G.mk.injEq, pair_add,
    pair_neg_right, pair_neg, pair_zero]
  exact ⟨by abel, by abel, by abel⟩

end TopologyByExample.OpenProblems.Resolved.WeakPair
