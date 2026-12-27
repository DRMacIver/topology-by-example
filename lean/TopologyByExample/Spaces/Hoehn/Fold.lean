/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Route
public import TopologyByExample.Spaces.Hoehn.Scale
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
# The sequence of maps on the star

The `n`th map reads the word on each arm from the terminal marker at the
free end to the initial marker at the hub. Each arm covers the whole star.
All the outer half-rays run isometrically along the terminal half-ray.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace

variable {n : ℕ} {d : Arm} {r s : ℝ}

theorem direction (x : T) : ∃ i : Arm, x = leg i (coord i x) := by
  obtain ⟨i, r, hr, rfl⟩ := exists_leg x
  exact ⟨i, by rw [coord_leg i hr]⟩

/-- The bonding map at stage `n`. -/
def fold (n : ℕ) (x : T) : T :=
  let d := (direction x).choose
  track n d (time n d (coord d x))

@[simp] theorem track_end (n : ℕ) (d : Arm) : track n d (total n d) = leg initial 2 := by
  rw [total, track, route_end, word_last]
  norm_num [Peak.point, tip]

@[simp] theorem track_zero (n : ℕ) (d : Arm) : track n d 0 = leg terminal 2 := by
  rw [track, route_zero, word_zero]
  norm_num [Peak.point, tip]

@[simp] theorem fold_origin (n : ℕ) : fold n (origin 5) = leg initial 2 := by
  simp [fold]

theorem fold_leg (n : ℕ) (d : Arm) (hr : r ∈ Icc 0 2) :
    fold n (leg d r) = track n d (time n d r) := by
  by_cases he : r = 0
  · simp [he]
  let i := (direction (leg d r)).choose
  have hi : leg d r = leg i (coord i (leg d r)) := (direction (leg d r)).choose_spec
  have hid : i = d := by
    by_contra h
    rw [coord_leg_of_ne h, leg_zero] at hi
    apply he
    exact (coord_leg d hr).symm.trans ((congrArg (coord d) hi).trans (coord_origin d))
  change track n i (time n i (coord i (leg d r))) = _
  rw [hid, coord_leg d hr]

theorem fold_input (hs : s ∈ Icc 0 (total n d)) :
    fold n (leg d (input n d s)) = track n d s := by
  rw [fold_leg _ _ (input_mem _ _ hs), time_input]

@[fun_prop] theorem continuous_fold (n : ℕ) : Continuous (fold n) := by
  rw [continuous_iff_isClosed]
  intro S hS
  let C (i : Arm) := Icc 0 2 ∩ (track n i ∘ time n i) ⁻¹' S
  have he : fold n ⁻¹' S = ⋃ i, leg i '' C i := by
    ext x
    constructor
    · intro hx
      obtain ⟨i, r, hr, rfl⟩ := exists_leg x
      rw [mem_preimage, fold_leg n i hr] at hx
      exact mem_iUnion.mpr ⟨i, r, ⟨hr, hx⟩, rfl⟩
    · intro hx
      obtain ⟨i, r, ⟨hr, hs⟩, rfl⟩ := mem_iUnion.mp hx
      rwa [mem_preimage, fold_leg n i hr]
  rw [he]
  refine isClosed_iUnion_of_finite fun i ↦ IsCompact.isClosed
    (IsCompact.image ?_ (continuous_leg i))
  exact isCompact_Icc.inter_right (hS.preimage ((continuous_track n i).comp (continuous_time n i)))

theorem fold_tail (n : ℕ) (d : Arm) (hr : r ∈ Icc 1 2) :
    fold n (leg d r) = leg terminal r := by
  have h : 0 < last n d := by have := last_large n d; omega
  have he := track_left h (s := r / 2) ⟨by linarith [hr.1], by linarith [hr.2]⟩
  rw [fold_leg _ _ ⟨zero_le_one.trans hr.1, hr.2⟩, time_tail _ _ hr.1]
  rw [word_zero, Peak.radius_tip, mul_div_cancel₀ _ (by norm_num)] at he
  simpa [tip] using he

theorem Near.fold_map (n : ℕ) {ε : ℝ} {x y : T} (h : Near ε x y) :
    Near ε (fold n x) (fold n y) := by
  rcases h with h | ⟨d, r, s, hr, hs, rfl, rfl, h⟩
  · exact .inl (congrArg _ h)
  · exact .inr ⟨_, _, _, hr, hs, fold_tail _ _ hr, fold_tail _ _ hs, h⟩

private theorem intermediate_tip (n : ℕ) (d i : Arm) (h : i ≠ initial) :
    ∃ j < last n d, word n d j = tip i := by
  have hl := lead_lt_last n d
  have hu : 4 < lead n := by unfold lead; omega
  fin_cases i
  · exact ⟨lead n, hl, word_check d (Nat.zero_le _)⟩
  · refine ⟨lead n - 4, by omega, ?_⟩
    rw [word_lead d hu]
    rfl
  · refine ⟨lead n - 2, by omega, ?_⟩
    rw [word_lead d (by omega)]
    rfl
  · exact False.elim (h rfl)
  · exact ⟨0, by omega, word_zero _ _⟩

theorem track_onto (n : ℕ) (d : Arm) (x : T) :
    ∃ s ∈ Icc 0 (total n d), track n d s = x := by
  obtain ⟨i, r, hr, rfl⟩ := exists_leg x
  have h : r / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hr.1], by linarith [hr.2]⟩
  have step (j : ℕ) (hj : j < last n d) : 2 * (j : ℝ) + 2 ≤ total n d := by
    have he := letter_bound n d (show j + 1 ≤ last n d from hj)
    push_cast at he
    linarith
  by_cases hi : i = initial
  · subst i
    obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero
      (show last n d ≠ 0 by have := last_large n d; omega)
    have hl : j < last n d := by omega
    refine ⟨2 * (j : ℝ) + 1 + r / 2,
      ⟨by linarith [h.1, Nat.cast_nonneg (α := ℝ) j], by linarith [h.2, step j hl]⟩, ?_⟩
    rw [track_right hl h, ← show last n d = j + 1 from hj, word_last,
      Peak.radius_tip, mul_div_cancel₀ _ (by norm_num)]
    rfl
  · obtain ⟨j, hj, he⟩ := intermediate_tip n d i hi
    refine ⟨2 * (j : ℝ) + 1 - r / 2,
      ⟨by linarith [h.2, Nat.cast_nonneg (α := ℝ) j], by linarith [h.1, step j hj]⟩, ?_⟩
    rw [track_left hj h, he, Peak.radius_tip, mul_div_cancel₀ _ (by norm_num)]
    rfl

theorem fold_covers (n : ℕ) (d : Arm) (x : T) :
    ∃ r ∈ Icc 0 2, fold n (leg d r) = x := by
  obtain ⟨s, hs, rfl⟩ := track_onto n d x
  exact ⟨_, input_mem _ _ hs, fold_input hs⟩

theorem fold_surjective (n : ℕ) : Surjective (fold n) := by
  intro x
  obtain ⟨r, _, hr⟩ := fold_covers n blue x
  exact ⟨_, hr⟩

end TopologyByExample.Hoehn
