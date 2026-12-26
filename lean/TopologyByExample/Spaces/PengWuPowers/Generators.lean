/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Parameters

/-!
# Generators with finitely many independent phases

Each generator is an oscillating column with a fixed vertical shift. Choose its shift large
enough that a small value requires a phase near a pole, and avoid zeros below its index.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

open PengWu (count pulse wave)

/-- A forbidden interval this wide around the pole will suffice. -/
def gap (n : ℕ) : ℝ := 1 / (4 * (n + 1 : ℝ))

theorem gap_pos (n : ℕ) : 0 < gap n := by unfold gap; positivity

/-- The r-th phase, prior to reduction modulo one. -/
def angle (n : ℕ) (a b : Ω) (r : Fin n) : ℝ :=
  freq n a r * count a b + phase n b

/-- The unshifted column. -/
def waves (n : ℕ) (a b : Ω) : ℝ := ∑ r, pulse (angle n a b r)

theorem height_exists (n : ℕ) (b : Ω) :
    ∃ z : ℝ, 1 + n * (gap n)⁻¹ < z ∧ ∀ a < b, z + waves n a b ≠ 0 := by
  have hc := (OmegaOne.countable_Iio b).image (fun a ↦ -waves n a b)
  obtain ⟨z, hz, he⟩ := choose_interval (lt_add_one (1 + n * (gap n)⁻¹)) hc
  exact ⟨z, hz.1, fun a ha h ↦ he ⟨a, ha, (eq_neg_of_add_eq_zero_left h).symm⟩⟩

/-- A vertical shift avoiding all forbidden values. -/
def height (n : ℕ) (b : Ω) : ℝ := (height_exists n b).choose

/-- A generator vanishing precisely on the tail starting at b. -/
def column (n : ℕ) (b : Ω) : Ω → ℝ := fun a ↦
  if a < b then height n b + waves n a b else 0

variable {a b : Ω} {n : ℕ}

theorem column_ne (n) (h : a < b) : column n b a ≠ 0 := by
  rw [column, ite_eq_left h]
  exact (height_exists n b).choose_spec.2 a h

theorem column_eq (n) (h : b ≤ a) : column n b a = 0 :=
  ite_eq_right (not_lt.mpr h)

theorem pulse_ge {x : ℝ} (hx : gap n ≤ Int.fract x) :
    -(gap n)⁻¹ ≤ pulse x := by
  have h := one_div_le_one_div_of_le (gap_pos n) hx
  simp only [one_div] at h
  refine (neg_le_neg h).trans ?_
  unfold pulse wave
  simpa only [mul_neg, mul_one] using mul_le_mul_of_nonneg_left
    (Real.neg_one_le_sin (Int.fract x)⁻¹)
    (inv_nonneg.mpr ((gap_pos n).le.trans hx))

theorem small_phase (h : a < b) (hc : column n b a < 1) :
    ∃ r, Int.fract (angle n a b r) < gap n := by
  by_contra! hn
  have hlow : ∑ _ : Fin n, -(gap n)⁻¹ ≤ waves n a b :=
    Finset.sum_le_sum fun r _ ↦ pulse_ge (hn r)
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hlow
  rw [column, ite_eq_left h, height] at hc
  linarith [(height_exists n b).choose_spec.1]

end TopologyByExample.PengWuPowers
