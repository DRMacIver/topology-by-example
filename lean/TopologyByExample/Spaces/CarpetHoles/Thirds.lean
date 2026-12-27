/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPolygon.Annulus
public import TopologyByExample.Spaces.MengerCells.Thirds
import Mathlib.Tactic.Linarith

/-!
# The first forbidden pairs of middle thirds

For each ternary cell consider its open middle square. Retain that square precisely
when the centre passed all earlier tests. At level `n` work in units of one over
three to the power `n + 1`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetHoles

open Metric CarpetPlane CarpetPolygon MengerCells

/-- The direct middle-third test defining the Sierpiński carpet. -/
def carpet : Set P :=
  {p | (0 ≤ p.1 ∧ p.1 ≤ 1 ∧ 0 ≤ p.2 ∧ p.2 ≤ 1) ∧
    ∀ n : ℕ, ¬ (middle n p.1 ∧ middle n p.2)}

/-- Magnification for testing a level. -/
def scale (n : ℕ) := (3 : ℝ) ^ (n + 1)

/-- Midpoint of a level-`n` ternary cell. -/
def mid (n i : ℕ) := (3 * (i : ℝ) + 3 / 2) / scale n

/-- An open coordinate interval in magnified coordinates. -/
def cut (n i : ℕ) (t : ℝ) : Prop :=
  3 * (i : ℝ) + 1 < t * scale n ∧ t * scale n < 3 * (i : ℝ) + 2

/-- The closed coordinate interval. -/
def span (n i : ℕ) (t : ℝ) : Prop :=
  3 * (i : ℝ) + 1 ≤ t * scale n ∧ t * scale n ≤ 3 * (i : ℝ) + 2

theorem scale_pos (n : ℕ) : 0 < scale n := by unfold scale; positivity

/-- Open middle square of the ternary cell with indices `i,j`. -/
def tile (n i j : ℕ) : Square :=
  ⟨(mid n i, mid n j), (1 / 2) / scale n, div_pos (by norm_num) (scale_pos n)⟩

/-- Keep exactly the squares with no earlier simultaneous pair at their centre. -/
def holes : Set Square :=
  {D | ∃ n i j : ℕ, i < 3 ^ n ∧ j < 3 ^ n ∧ D = tile n i j ∧
    ∀ m < n, ¬(middle m D.c.1 ∧ middle m D.c.2)}

variable {n i j : ℕ} {t : ℝ} {x : P}

theorem outer_iff :
    x ∈ outer.disk ↔ 0 ≤ x.1 ∧ x.1 ≤ 1 ∧ 0 ≤ x.2 ∧ x.2 ≤ 1 := by
  change dist x o ≤ 1 / 2 ↔ _
  rw [dist_eq_max, max_le_iff, abs_le, abs_le]
  simp only [o]
  constructor
  · rintro ⟨⟨_, _⟩, _, _⟩
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨_, _, _, _⟩
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

theorem inside_iff :
    x ∈ outer.hole ↔ 0 < x.1 ∧ x.1 < 1 ∧ 0 < x.2 ∧ x.2 < 1 := by
  change dist x o < 1 / 2 ↔ _
  rw [dist_eq_max, max_lt_iff, abs_lt, abs_lt]
  simp only [o]
  constructor
  · rintro ⟨⟨_, _⟩, _, _⟩
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨_, _, _, _⟩
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

theorem cut_iff :
    |t - mid n i| < (1 / 2) / scale n ↔ cut n i t := by
  rw [lt_div_iff₀ (scale_pos n)]
  have h (s : ℝ) : |s| * scale n = |s * scale n| := by
    rw [abs_mul, abs_of_pos (scale_pos n)]
  rw [h, sub_mul, mid, div_mul_cancel₀ _ (scale_pos n).ne', abs_lt, cut]
  constructor <;> rintro ⟨_, _⟩ <;> constructor <;> linarith

theorem span_iff :
    |t - mid n i| ≤ (1 / 2) / scale n ↔ span n i t := by
  rw [le_div_iff₀ (scale_pos n)]
  have h (s : ℝ) : |s| * scale n = |s * scale n| := by
    rw [abs_mul, abs_of_pos (scale_pos n)]
  rw [h, sub_mul, mid, div_mul_cancel₀ _ (scale_pos n).ne', abs_le, span]
  constructor <;> rintro ⟨_, _⟩ <;> constructor <;> linarith

theorem hole_iff : x ∈ (tile n i j).hole ↔ cut n i x.1 ∧ cut n j x.2 := by
  rw [Square.hole, mem_ball, dist_eq_max, max_lt_iff]
  exact and_congr cut_iff cut_iff

theorem disk_iff : x ∈ (tile n i j).disk ↔ span n i x.1 ∧ span n j x.2 := by
  rw [Square.disk, mem_closedBall, dist_eq_max, max_le_iff]
  exact and_congr span_iff span_iff

theorem middle_cut : middle n t ↔ ∃ i, cut n i t := middle_iff

theorem bounded (hi : i < 3 ^ n) (ht : span n i t) : 0 < t ∧ t < 1 := by
  have h : (i : ℝ) + 1 ≤ 3 ^ n := by exact_mod_cast hi
  have h' : 0 ≤ (i : ℝ) := by positivity
  have h₁ : 0 < t * scale n := by linarith [ht.1]
  have h₂ : t * scale n < scale n := by
    have he : scale n = (3 : ℝ) ^ n * 3 := pow_succ _ _
    linarith [ht.2]
  exact ⟨pos_of_mul_pos_left h₁ (scale_pos n).le,
    (mul_lt_mul_iff_left₀ (scale_pos n)).mp (by rwa [one_mul])⟩

theorem bound_index (ht : t ≤ 1) (hc : cut n i t) : i < 3 ^ n := by
  have h₁ := mul_le_mul_of_nonneg_right ht (scale_pos n).le
  have he : scale n = (3 : ℝ) ^ n * 3 := pow_succ _ _
  have hi : (i : ℝ) < 3 ^ n := by linarith [hc.1]
  exact_mod_cast hi

theorem nested (hi : i < 3 ^ n) (hj : j < 3 ^ n) :
    (tile n i j).disk ⊆ outer.hole := by
  intro x hx
  obtain ⟨h₁, h₂⟩ := disk_iff.mp hx
  exact inside_iff.mpr ⟨(bounded hi h₁).1, (bounded hi h₁).2, bounded hj h₂⟩

theorem central : centre ∈ holes := by
  refine ⟨0, 0, 0, by norm_num, by norm_num, ?_, by simp⟩
  norm_num [centre, tile, scale, mid, o]

end TopologyByExample.CarpetHoles
