/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OdSpace.Profile

/-!
# The stationary Ingram bonding map

The subdivision word is the one in Definition 7.2 of Hoehn and Maldonado-Garcia,
*Combinatorial n-od covers of graphs*. The last edge is parametrized so that each point
in the outer half of its leg maps to the point of the same radius on leg zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OdSpace

variable {n : ℕ}

/-- Slope of the scaled parameter on the inner half of each leg. -/
def slope (n : ℕ) : ℝ := 2 * (n : ℝ) + 2

theorem slope_pos (n : ℕ) : 0 < slope n := by unfold slope; positivity

/-- A subdivision point on the inner half of a leg. -/
def cut (n j : ℕ) : ℝ := j / slope n

@[simp] theorem cut_zero (n : ℕ) : cut n 0 = 0 := by simp [cut]

theorem cut_mem (n j : ℕ) (hj : j ≤ 2 * n + 2) : cut n j ∈ Icc 0 1 := by
  have hp := slope_pos n
  exact ⟨div_nonneg (by positivity) hp.le, (div_le_one hp).mpr (by
    unfold slope
    exact_mod_cast hj)⟩

/-- The parameter has slope one on the outer half, immediately after the last cut. -/
def scale (n : ℕ) (r : ℝ) : ℝ := min (slope n * r) (r + (2 * (n : ℝ) + 1))

@[fun_prop] theorem continuous_scale (n : ℕ) : Continuous (scale n) := by
  unfold scale
  fun_prop

variable {r : ℝ}

theorem scale_inner (n : ℕ) (hr : r ≤ 1) : scale n r = slope n * r := by
  unfold scale slope
  have h : 0 ≤ (2 * (n : ℝ) + 1) * (1 - r) := mul_nonneg (by positivity) (by linarith)
  exact min_eq_left (by linarith)

theorem scale_outer (n : ℕ) (hr : 1 ≤ r) : scale n r = r + (2 * (n : ℝ) + 1) := by
  unfold scale slope
  have h : 0 ≤ (2 * (n : ℝ) + 1) * (r - 1) := mul_nonneg (by positivity) (by linarith)
  exact min_eq_right (by linarith)

theorem scale_strictMono (n : ℕ) : StrictMono (scale n) := by
  intro r s h
  exact lt_min ((min_le_left _ _).trans_lt (mul_lt_mul_of_pos_left h (slope_pos n)))
    ((min_le_right _ _).trans_lt (add_lt_add_left h _))

theorem scale_cut (n j : ℕ) (hj : j ≤ 2 * n + 2) : scale n (cut n j) = j := by
  rw [scale_inner n (cut_mem n j hj).2, cut, mul_div_cancel₀ _ (slope_pos n).ne']

@[simp] theorem scale_zero (n : ℕ) : scale n 0 = 0 := by
  rw [scale_inner n zero_le_one, mul_zero]

@[simp] theorem trace_zero (i : Fin (n + 1)) : trace i 0 = leg 0 2 := by
  rw [trace_first i zero_le_one]
  norm_num

theorem exists_direction (x : Star (n + 1)) :
    ∃ i : Fin (n + 1), x = leg i (coord i x) := by
  obtain ⟨i, r, hr, rfl⟩ := exists_leg x
  exact ⟨i, by rw [coord_leg i hr]⟩

/-- The fixed bond on the coordinate star. Its value is independent of the choice of a
direction at the origin. -/
def bond (x : Star (n + 1)) : Star (n + 1) :=
  let i := (exists_direction x).choose
  trace i (scale n (coord i x))

@[simp] theorem bond_origin (n : ℕ) :
    bond (origin (n + 1)) = leg 0 2 := by simp [bond]

theorem bond_leg (i : Fin (n + 1)) (hr : r ∈ Icc 0 2) :
    bond (leg i r) = trace i (scale n r) := by
  by_cases he : r = 0
  · simp [he]
  let j := (exists_direction (leg i r)).choose
  have hj : leg i r = leg j (coord j (leg i r)) := (exists_direction (leg i r)).choose_spec
  have hji : j = i := by
    by_contra h
    rw [coord_leg_of_ne h, leg_zero] at hj
    apply he
    exact (coord_leg i hr).symm.trans ((congrArg (coord i) hj).trans (coord_origin i))
  change trace j (scale n (coord j (leg i r))) = _
  rw [hji, coord_leg i hr]

/-- Continuity follows by gluing the leg parametrizations along their common endpoint. -/
@[fun_prop] theorem continuous_bond : Continuous (bond (n := n)) := by
  rw [continuous_iff_isClosed]
  intro S hS
  let C (i : Fin (n + 1)) := Icc 0 2 ∩ (trace i ∘ scale n) ⁻¹' S
  have he : bond ⁻¹' S = ⋃ i, leg i '' C i := by
    ext x
    constructor
    · intro hx
      obtain ⟨i, r, hr, rfl⟩ := exists_leg x
      rw [mem_preimage, bond_leg i hr] at hx
      exact mem_iUnion.mpr ⟨i, r, ⟨hr, hx⟩, rfl⟩
    · intro hx
      obtain ⟨i, r, ⟨hr, hs⟩, rfl⟩ := mem_iUnion.mp hx
      rwa [mem_preimage, bond_leg i hr]
  rw [he]
  refine isClosed_iUnion_of_finite fun i ↦ IsCompact.isClosed
    (IsCompact.image ?_ (continuous_leg i))
  exact isCompact_Icc.inter_right (hS.preimage ((continuous_trace i).comp (continuous_scale n)))

theorem bond_tail (i : Fin (n + 1)) (hr : r ∈ Icc 1 2) :
    bond (leg i r) = leg 0 r := by
  rw [bond_leg i ⟨zero_le_one.trans hr.1, hr.2⟩, scale_outer n hr.1,
    trace_last i (by linarith [hr.1]), add_sub_cancel_right]

theorem bond_cut (i : Fin (n + 1)) {j : ℕ} (hj : j ≤ 2 * n + 2) :
    bond (leg i (cut n j)) = trace i j := by
  obtain ⟨h₁, h₂⟩ := cut_mem n j hj
  rw [bond_leg i ⟨h₁, by linarith⟩, scale_cut n j hj]

theorem bond_odd (i : Fin (n + 1)) {q : ℕ} (hq : q ≤ n) :
    bond (leg i (cut n (2 * q + 1))) = origin (n + 1) := by
  rw [bond_cut i (by omega)]
  push_cast
  by_cases h : q = 0
  · subst q
    norm_num
    rw [trace_first i le_rfl]
    simp
  let j : Fin (n + 1) := ⟨q, by omega⟩
  have hj : j ≠ 0 := fun he ↦ h (congrArg Fin.val he)
  rw [trace_middle i hj (by dsimp [j]; linarith) (by rfl)]
  simp [j]

theorem bond_even (i q : Fin (n + 1)) (hq : q ≠ 0) :
    bond (leg i (cut n (2 * q.val))) = leg q (peak i) := by
  rw [bond_cut i (by omega)]
  push_cast
  rw [trace_middle i hq (by linarith) (by linarith)]
  simp

end TopologyByExample.OdSpace
