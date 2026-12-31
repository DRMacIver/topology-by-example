/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.PrismLifts
public import TopologyByExample.Theorems.TriangleGroups.Dual.Division
import Mathlib.Tactic.Abel

/-!
# Integral cycles from sums over adjacent chambers

The sum over chambers at each prism is a cycle by a local
telescoping calculation. This allows an infinite potential on
the full chamber graph, with only its wall sums invariant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

open Product Finset

variable {t u : Signature}

theorem around_sum (d : t.D) (i : Fin 3) (f : t.W → ℤ) :
    ∑ k ∈ range (t.n i), (f ((around d i k).val * t.s (i + 1)) -
      f ((around d i k).val * t.s (i + 2))) = 0 := by
  have e (k : ℕ) :
      (around d i k).val * t.s (i + 1) = (around d i (k + 1)).val * t.s (i + 2) := by
    rw [around, around, pow_succ, ← mul_assoc]
    change _ = (d * t.rot i ^ k).val * (t.rot i).val * t.s (i + 2)
    rw [mul_assoc]
    change _ = _ * (t.s (i + 1) * t.s (i + 2) * t.s (i + 2))
    rw [t.cancel']
  simp only [e]
  rw [sum_range_sub (fun k ↦ f ((around d i k).val * t.s (i + 2)))]
  simp only [around, t.rot_pow, pow_zero, sub_self]

namespace Diagram

variable {G : Type} [Group G] (R : Diagram t u G)
  (ht : ∀ i, orderOf (t.rot i) = t.n i) (hu : ∀ j, orderOf (u.rot j) = u.n j)

include ht hu in
theorem wall_cycle (f : t.W → u.W → ℤ) (z : Ch (C₃ t u))
    (h : ∀ v, R.read 3 z v = wall f v) : R.projectCells 2 (D₃ t u z) = 0 := by
  rw [project_zero]
  rintro (⟨x, v⟩ | ⟨a, b⟩ | ⟨v, y⟩)
  · change R.read 2 (D₃ t u z) (i20 x v) = 0
    induction v using vertex_cases with
    | h d i =>
      rw [R.read_D₃_i20 z x d i (hu i)]
      simp only [h, wall_right, add_sub_add_left_eq_sub]
      exact around_sum d i (f x)
  · change R.read 2 (D₃ t u z) (i11 a b) = 0
    induction a using edge_cases with
    | h d i =>
      induction b using edge_cases with
      | h e j =>
        rw [read_D₃_i11]
        simp only [h, wall_right, wall_left]
        abel
  · change R.read 2 (D₃ t u z) (i02 v y) = 0
    induction v using vertex_cases with
    | h d i =>
      rw [R.read_D₃_i02 z d y i (ht i)]
      simp only [h, wall_left, add_sub_add_left_eq_sub]
      exact around_sum d i (fun x ↦ f x y)

end Diagram

end TopologyByExample.TriangleGroups.Dual
