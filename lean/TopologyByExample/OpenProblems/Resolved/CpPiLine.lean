/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import Mathlib.Algebra.Order.Floor.Semiring

/-!
# Linear interpolation on the nonnegative half-line

Extend a real sequence by straight segments between consecutive integers
and by the initial value on the negative half-line. Continuity follows by
pasting closed intervals, including at all the integer vertices.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CpPi

/-- The continuous polygonal line through the values of a sequence. -/
public noncomputable def line (a : ℕ → ℝ) (t : ℝ) : ℝ :=
  let n := ⌊t⌋₊
  let r := max t 0 - n
  (1 - r) * a n + r * a (n + 1)

public theorem line_nat (a : ℕ → ℝ) (n : ℕ) : line a n = a n := by
  simp [line]

public theorem line_eq (a : ℕ → ℝ) (n : ℕ) (r : ℝ) (hr : r ∈ Icc (0 : ℝ) 1) :
    line a (n + r) = (1 - r) * a n + r * a (n + 1) := by
  rcases hr.2.eq_or_lt with h | h
  · rw [h, ← Nat.cast_succ, line_nat]
    ring
  · have h0 : 0 ≤ (n : ℝ) + r := add_nonneg (Nat.cast_nonneg _) hr.1
    have hn : ⌊(n : ℝ) + r⌋₊ = n :=
      (Nat.floor_eq_iff h0).mpr ⟨le_add_of_nonneg_right hr.1, by linarith⟩
    simp only [line, hn, max_eq_left h0, add_sub_cancel_left]

private theorem line_continuousOn (a : ℕ → ℝ) (n : ℕ) :
    ContinuousOn (line a) (Iic (n : ℝ)) := by
  induction n with
  | zero =>
    rw [Nat.cast_zero]
    refine (continuousOn_const (c := a 0)).congr ?_
    intro x hx
    have h : x ≤ 0 := hx
    simp [line, Nat.floor_of_nonpos h, max_eq_right h]
  | succ n ih =>
    rw [Nat.cast_succ, ← Iic_union_Icc_eq_Iic (le_add_of_nonneg_right zero_le_one)]
    refine ih.union_of_isClosed ?_ isClosed_Iic isClosed_Icc
    have hc : Continuous (fun x : ℝ ↦ (1 - (x - n)) * a n + (x - n) * a (n + 1)) := by
      fun_prop
    apply hc.continuousOn.congr
    rintro x ⟨hl, hu⟩
    simpa only [show (n : ℝ) + (x - n) = x by ring] using
      line_eq a n (x - n) ⟨sub_nonneg.mpr hl, by linarith⟩

public theorem continuous_line (a : ℕ → ℝ) : Continuous (line a) := by
  rw [continuous_iff_continuousAt]
  intro x
  obtain ⟨n, hn⟩ := exists_nat_gt x
  exact (line_continuousOn a n).continuousAt (Iic_mem_nhds hn)

end TopologyByExample.OpenProblems.Resolved.CpPi
