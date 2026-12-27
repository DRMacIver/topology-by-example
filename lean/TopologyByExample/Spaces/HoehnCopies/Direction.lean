/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Order.Floor
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# A rectangular angular coordinate

Parametrize the boundary of a rectangle once in each interval of
length three. Five prescribed directions lie along the top side.
The first three are encountered at successive integers, and the
last two during the return to the first.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

/-- The plane, with its maximum metric. -/
abbrev Plane := ℝ × ℝ

/-- The angular coordinate of the fourth ray in a turn. -/
def penultimate : ℝ := 21 / 8

/-- The angular coordinate of the fifth ray in a turn. -/
def ultimate : ℝ := 11 / 4

/-- Motion across the upper side of the rectangle. -/
def topSide (t : ℝ) : ℝ :=
  max (max (t - 2) (8 / 5 * (t - 2))) (1 + 8 * (t - 21 / 8))

theorem topSide_cont : Continuous topSide := by unfold topSide; fun_prop

theorem topSide_strict : StrictMono topSide := by
  intro t u h
  exact max_lt_max (max_lt_max (by linarith) (by linarith)) (by linarith)

@[simp] theorem topSide_zero : topSide 0 = -2 := by norm_num [topSide]
@[simp] theorem topSide_end : topSide ultimate = 2 := by norm_num [topSide, ultimate]

/-- A single circuit, beginning at the upper left corner. -/
def circuit (t : ℝ) : Plane :=
  if t ≤ ultimate then (topSide t, 1)
  else if t ≤ 45 / 16 then (2, 1 - 32 * (t - 11 / 4))
  else if t ≤ 47 / 16 then (2 - 32 * (t - 45 / 16), -1)
  else (-2, -1 + 32 * (t - 47 / 16))

theorem circuit_cont : Continuous circuit := by
  apply Continuous.if_le (topSide_cont.prodMk continuous_const) _ continuous_id continuous_const
  · intro t h
    norm_num [show t = ultimate from h, ultimate, topSide]
  apply Continuous.if_le (by fun_prop) _ continuous_id continuous_const
  · intro t h
    norm_num [show t = 45 / 16 from h]
  apply Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const
  intro t h
  norm_num [show t = 47 / 16 from h]

private theorem top_bounds {t : ℝ} (ht : 0 ≤ t) (hu : t ≤ ultimate) :
    -2 ≤ topSide t ∧ topSide t ≤ 2 :=
  ⟨topSide_zero ▸ topSide_strict.monotone ht, topSide_end ▸ topSide_strict.monotone hu⟩

private theorem circuit_inj : InjOn circuit (Ico 0 3) := by
  rintro t ⟨ht, ht'⟩ u ⟨hu, hu'⟩ he
  have h₁ : topSide t = topSide u → t = u := fun h ↦ topSide_strict.injective h
  unfold circuit ultimate at he
  split_ifs at he <;> simp only [Prod.mk.injEq] at he
  all_goals first | exact h₁ he.1 | linarith [he.1, he.2]

/-- The homogeneous rectangular gauge, scaled to give the value two
on the entire circuit. -/
def gauge (z : Plane) := max |z.1| (2 * |z.2|)

private theorem circuit_gauge {t : ℝ} (h : t ∈ Ico (0 : ℝ) 3) : gauge (circuit t) = 2 := by
  obtain ⟨ht, ht'⟩ := h
  unfold circuit
  split
  · rename_i hu
    simp only [gauge, abs_one, mul_one, max_eq_right (abs_le.mpr (top_bounds ht hu))]
  unfold ultimate at *
  split
  · simp only [gauge, abs_of_pos (show (0 : ℝ) < 2 by norm_num)]
    exact max_eq_left ((mul_le_iff_le_one_right (by norm_num : (0 : ℝ) < 2)).mpr
      (abs_le.mpr ⟨by linarith, by linarith⟩))
  split
  · simp only [gauge, abs_neg, abs_one, mul_one]
    exact max_eq_right (abs_le.mpr ⟨by linarith, by linarith⟩)
  simp only [gauge, abs_neg, abs_of_pos (show (0 : ℝ) < 2 by norm_num)]
  exact max_eq_left ((mul_le_iff_le_one_right (by norm_num : (0 : ℝ) < 2)).mpr
    (abs_le.mpr ⟨by linarith, by linarith⟩))

/-- The direction corresponding to an arbitrary angular coordinate. -/
def direction (t : ℝ) := circuit (3 * Int.fract (t / 3))

private theorem angle_mem (t : ℝ) : 3 * Int.fract (t / 3) ∈ Ico (0 : ℝ) 3 :=
  ⟨mul_nonneg (by norm_num) (Int.fract_nonneg _), by linarith [Int.fract_lt_one (t / 3)]⟩

theorem direction_cont : Continuous direction := by
  have h : Continuous (fun t : ℝ ↦ circuit (3 * t)) := circuit_cont.comp (by fun_prop)
  have he : circuit (3 * 0) = circuit (3 * 1) := by norm_num [circuit, ultimate]
  exact (h.continuousOn.comp_fract'' he).comp (continuous_id.div_const 3)

theorem direction_gauge (t : ℝ) : gauge (direction t) = 2 := circuit_gauge (angle_mem t)

theorem direction_eq {t : ℝ} (ht : t ∈ Ico 0 3) : direction t = circuit t := by
  rw [direction, Int.fract_eq_self.mpr ⟨by linarith [ht.1], by linarith [ht.2]⟩,
    mul_div_cancel₀ _ (by norm_num)]

theorem direction_period (t : ℝ) (k : ℤ) : direction (t + 3 * k) = direction t := by
  rw [direction, direction, add_div, mul_div_cancel_left₀ _ (by norm_num), Int.fract_add_intCast]

theorem direction_inj {t u : ℝ} (he : direction t = direction u) :
    ∃ k : ℤ, u = t + 3 * k := by
  have hh := circuit_inj (angle_mem t) (angle_mem u) he
  unfold Int.fract at hh
  exact ⟨⌊u / 3⌋ - ⌊t / 3⌋, by push_cast; linarith⟩

end TopologyByExample.HoehnCopies
