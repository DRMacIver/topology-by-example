/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Order.Round
import Mathlib.Tactic.Linarith

/-!
# A plane cover with only double intersections

The open diamonds of taxicab radius one centred on the integer
lattice cover all points except the centres of the unit squares.
Two lattice points whose diamonds intersect must be equal or adjacent.
There are no triangles in this adjacency graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.PlaneGrid

/-- A lattice point in the plane. -/
noncomputable def point (a : ℤ × ℤ) : ℂ := ⟨a.1, a.2⟩

/-- The open taxicab ball of radius one. -/
def diamond (a : ℤ × ℤ) : Set ℂ :=
  {z | |z.re - (a.1 : ℝ)| + |z.im - (a.2 : ℝ)| < 1}

/-- The diamonds are open for the usual plane topology. -/
theorem isOpen_diamond (a : ℤ × ℤ) : IsOpen (diamond a) :=
  isOpen_lt (((Complex.continuous_re.sub continuous_const).abs).add
    (Complex.continuous_im.sub continuous_const).abs) continuous_const

/-- Each diamond lies in the Euclidean unit ball with the same centre. -/
theorem norm_sub_lt_of_mem {a : ℤ × ℤ} {z : ℂ} (h : z ∈ diamond a) :
    ‖z - point a‖ < 1 :=
  (Complex.norm_le_abs_re_add_abs_im _).trans_lt h

/-- Equality in the rounding bound forces a half-integer. -/
theorem exists_int_of_round_eq {x : ℝ} (h : |x - round x| = 1 / 2) :
    ∃ n : ℤ, (n : ℝ) = 2 * x := by
  rcases le_total 0 (x - round x) with h' | h'
  · rw [abs_of_nonneg h'] at h
    refine ⟨2 * round x + 1, ?_⟩
    push_cast
    linarith
  · rw [abs_of_nonpos h'] at h
    refine ⟨2 * round x - 1, ?_⟩
    push_cast
    linarith

/-- Outside the half-lattice, at least one open diamond covers the point. -/
theorem exists_diamond {z : ℂ} (hz : ∀ a, z ≠ point a / 2) :
    ∃ a, z ∈ diamond a := by
  refine ⟨(round z.re, round z.im), ?_⟩
  change |z.re - round z.re| + |z.im - round z.im| < 1
  by_contra! h
  have hx := abs_sub_round z.re
  have hy := abs_sub_round z.im
  obtain ⟨m, hm⟩ := exists_int_of_round_eq (x := z.re) (by linarith)
  obtain ⟨n, hn⟩ := exists_int_of_round_eq (x := z.im) (by linarith)
  apply hz (m, n)
  rw [eq_div_iff two_ne_zero]
  apply Complex.ext
  · change (z * 2).re = (m : ℝ)
    simpa [mul_comm] using hm.symm
  · change (z * 2).im = (n : ℝ)
    simpa [mul_comm] using hn.symm

/-- The two diagonal coordinates of the centre of a diamond differ
by less than two from those of any intersecting diamond. -/
theorem diagonal_lt {a b : ℤ × ℤ} {z : ℂ} (ha : z ∈ diamond a) (hb : z ∈ diamond b) :
    a.1 + a.2 < b.1 + b.2 + 2 ∧ a.1 - a.2 < b.1 - b.2 + 2 := by
  change |z.re - a.1| + |z.im - a.2| < 1 at ha
  change |z.re - b.1| + |z.im - b.2| < 1 at hb
  have hx := neg_le_abs (z.re - a.1)
  have hy := le_abs_self (z.re - b.1)
  constructor
  · have h : (a.1 : ℝ) + a.2 < b.1 + (b.2 : ℝ) + 2 := by
      linarith [neg_le_abs (z.im - a.2), le_abs_self (z.im - b.2)]
    exact_mod_cast h
  · have h : (a.1 : ℝ) - a.2 < b.1 - (b.2 : ℝ) + 2 := by
      linarith [le_abs_self (z.im - a.2), neg_le_abs (z.im - b.2)]
    exact_mod_cast h

/-- There are no triple intersections. -/
theorem two_diamonds {a b c : ℤ × ℤ} {z : ℂ} (ha : z ∈ diamond a)
    (hb : z ∈ diamond b) (hc : z ∈ diamond c) : a = b ∨ a = c ∨ b = c := by
  have h₁ := diagonal_lt ha hb
  have h₂ := diagonal_lt hb ha
  have h₃ := diagonal_lt ha hc
  have h₄ := diagonal_lt hc ha
  have h₅ := diagonal_lt hb hc
  have h₆ := diagonal_lt hc hb
  simp only [Prod.ext_iff]
  omega

end TopologyByExample.PlaneGrid
