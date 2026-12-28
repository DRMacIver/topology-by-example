/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerCells.Boxes

/-!
# Two disjoint families of axis segments on the Menger curve

The red segments have two fixed triadic coordinates. The blue ones have two fixed
coordinates with odd numerators over four times a power of three. One coordinate must
be fixed in both colours at any putative intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MengerCells

open MengerCurve

/-- Fixed coordinates of the two families of axis segments. -/
def tint : Bool → ℝ → Prop
  | false, x => ∃ n m : ℕ, x * 3 ^ n = m
  | true, x => ∃ n m : ℕ, x * 3 ^ n * 4 = 2 * m + 1

/-- The red and blue subsets each require two coordinates of the given type. -/
def frame (c : Bool) : Set MengerCurve :=
  {x | ∃ i, ∀ j, j ≠ i → tint c (x.val j)}

private theorem incompatible {x : ℝ} (hr : tint false x) (hb : tint true x) : False := by
  obtain ⟨n, m, he⟩ := hr
  obtain ⟨k, l, he'⟩ := hb
  have heq : (4 * (m : ℝ)) * 3 ^ k = (2 * (l : ℝ) + 1) * 3 ^ n := by
    rw [← he, ← he']
    ring
  have h : (4 * m) * 3 ^ k = (2 * l + 1) * 3 ^ n := by exact_mod_cast heq
  have ho : Odd ((2 * l + 1) * 3 ^ n) :=
    Odd.mul ⟨l, rfl⟩ ((show Odd (3 : ℕ) from ⟨1, rfl⟩).pow)
  rw [← h] at ho
  exact (Nat.not_even_iff_odd.mpr ho) ⟨2 * m * 3 ^ k, by ring⟩

/-- The two families are disjoint. -/
theorem disjoint_frames : Disjoint (frame false) (frame true) := by
  rw [disjoint_left]
  rintro x ⟨i, hi⟩ ⟨j, hj⟩
  have h : ∀ a b : Fin 3, ∃ k : Fin 3, k ≠ a ∧ k ≠ b := by decide
  obtain ⟨k, hki, hkj⟩ := h i j
  exact incompatible (hi k hki) (hj k hkj)

/-- Red anchors are exactly at a corner. Blue anchors are offset a quarter inward. -/
def inset : Bool → ℝ
  | false => 0
  | true => 1 / 4

/-- An anchor lies strictly inside the corresponding half-box. -/
theorem inset_range (c : Bool) : inset c ∈ Ico (0 : ℝ) (1 / 2) := by
  cases c <;> norm_num [inset]

/-- Move inward by `r` from the side of the unit interval at the given vertex. -/
def inward (u v : ℕ) (r : ℝ) : ℝ := if u = v then r else 1 - r

/-- The fixed coordinates of the anchor give Cantor points in the primal frame. -/
theorem inward_cantor (u v : ℕ) (c : Bool) : inward u v (inset c) ∈ cantorSet := by
  unfold inward
  split
  · cases c with
    | true => exact quarter_mem_cantorSet
    | false => exact zero_mem_cantorSet
  cases c with
  | true =>
    rw [show 1 - inset true = 3 / 4 by norm_num [inset]]
    exact mem_iInter.mpr fun n ↦ (quarters_mem_preCantorSet n).2
  | false =>
    rw [show 1 - inset false = 1 by norm_num [inset]]
    refine mem_iInter.mpr fun n ↦ ?_
    induction n with
    | zero => simp
    | succ n ih =>
      rw [preCantorSet_succ]
      exact Or.inr ⟨1, ih, by norm_num⟩

/-- An inward displacement by `r` has absolute size `r`. -/
theorem inward_dist {u v : ℕ} (h : v = u ∨ v = u + 1) {r : ℝ} (hr : 0 ≤ r) :
    |(u : ℝ) + inward u v r - v| = r := by
  rcases h with rfl | rfl
  · simp [inward, abs_of_nonneg hr]
  · have he : inward u (u + 1) r = 1 - r := by simp [inward]
    rw [he, Nat.cast_add, Nat.cast_one,
      show (u : ℝ) + (1 - r) - (u + 1) = -r by ring, abs_neg, abs_of_nonneg hr]

/-- Coordinates at the chosen displacement have the desired colour after rescaling. -/
theorem inward_tint (n u v : ℕ) (c : Bool) :
    tint c ((u + inward u v (inset c)) / 3 ^ n) := by
  cases c with
  | false =>
    by_cases h : u = v
    · exact ⟨n, u, by rw [div_mul_cancel₀ _ (by positivity)]; simp [inward, h, inset]⟩
    · exact ⟨n, u + 1, by rw [div_mul_cancel₀ _ (by positivity)]; simp [inward, h, inset]⟩
  | true =>
    by_cases h : u = v
    · refine ⟨n, 2 * u, ?_⟩
      rw [div_mul_cancel₀ _ (by positivity)]
      simp [inward, h, inset]
      ring
    · refine ⟨n, 2 * u + 1, ?_⟩
      rw [div_mul_cancel₀ _ (by positivity)]
      simp [inward, h, inset]
      ring

end TopologyByExample.MengerCells
