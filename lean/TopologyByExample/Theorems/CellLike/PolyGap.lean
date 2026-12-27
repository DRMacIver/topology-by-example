/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Polyhedron
import Mathlib.Tactic.Linarith

/-!
# Sum distance of barycentric vectors

This distance is continuous and bounds the difference of
each individual coordinate. Its diameter on a probability
simplex is at most two.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

/-- Sum of the absolute changes of the weights. -/
def gap (x y : Poly P) : ℝ := ∑ i, |x.weight i - y.weight i|

theorem gap_nonneg (x y : Poly P) : 0 ≤ gap x y :=
  Finset.sum_nonneg fun _ _ ↦ abs_nonneg _

@[simp] theorem gap_self (x : Poly P) : gap x x = 0 := by simp [gap]

theorem gap_comm (x y : Poly P) : gap x y = gap y x :=
  Finset.sum_congr rfl fun _ _ ↦ abs_sub_comm _ _

theorem gap_triangle (x y z : Poly P) : gap x z ≤ gap x y + gap y z := by
  unfold gap
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun _ _ ↦ abs_sub_le _ _ _

theorem weight_gap (x y : Poly P) (i : P) : |x.weight i - y.weight i| ≤ gap x y :=
  Finset.single_le_sum (f := fun i ↦ |x.weight i - y.weight i|)
    (fun _ _ ↦ abs_nonneg _) (Finset.mem_univ i)

theorem gap_eq_zero {x y : Poly P} : gap x y = 0 ↔ x = y := by
  constructor
  · intro h
    exact ext fun i ↦ sub_eq_zero.mp (abs_nonpos_iff.mp ((weight_gap x y i).trans_eq h))
  · rintro rfl
    exact gap_self _

theorem gap_le_two (x y : Poly P) : gap x y ≤ 2 := by
  calc
    gap x y ≤ ∑ i, (x.weight i + y.weight i) := by
      refine Finset.sum_le_sum fun i _ ↦ ?_
      exact abs_le.mpr ⟨by linarith [x.weight_nonneg i], by linarith [y.weight_nonneg i]⟩
    _ = 2 := by rw [Finset.sum_add_distrib, x.sum_weight, y.sum_weight]; norm_num

theorem weight_pos_of_gap {x y : Poly P} {i : P} {c : ℝ} (h : c < x.weight i)
    (e : gap x y ≤ c) : 0 < y.weight i := by
  have hle := (le_abs_self _).trans (weight_gap x y i)
  linarith

@[fun_prop]
theorem continuous_gap {Y : Type*} [TopologicalSpace Y] {f g : Y → Poly P}
    (hf : Continuous f) (hg : Continuous g) : Continuous (fun y ↦ gap (f y) (g y)) := by
  unfold gap
  fun_prop

end Poly

end TopologyByExample.CellLike
