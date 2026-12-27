/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Point
public import TopologyByExample.Forcing.Capture.Signs.Tests.Grading

/-!
# One table testing both signs

Use opposite coefficients in the first two rows. Passing this table
on a list of variables means both signs occur infinitely often along
the list. The table itself is fixed, so a single code works on all
lists and in every extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open Language Walsh Filter Program

/-- The first row tests for the affirmative answer, all other rows for
the negative answer. -/
def pointExam : Exam ℕ := fun i ↦ point i.2.1 (decide (i.1 = 0)) i.2.2

/-- The table has a code in every numerical language. -/
theorem store_pointExam (m : Language.{u}) [Numerical m] :
    ∃ e ∈ m.tests, ∀ t ∈ m.space, exam e t = pointExam := by
  have hs : m.Arith fun _ _ (i : ℕ × ℕ × Finset ℕ) ↦ i.2.2 = {i.2.1} := by
    have h : m.Arith fun _ _ (i : ℕ × ℕ × Finset ℕ) ↦ ∀ j, j ∈ i.2.2 ↔ j = i.2.1 := by
      aform
    exact h.of_iff fun _ _ _ _ i ↦ by simp [Finset.ext_iff]
  have hz : m.Arith fun _ _ (i : ℕ × ℕ × Finset ℕ) ↦ i.1 = 0 := by aform
  have ho : m.Scalar fun _ _ (_ : ℕ × ℕ × Finset ℕ) ↦ (1 : ℝ) :=
    (Scalar.of_nat (Fn.const 1)).of_eq fun _ _ _ ↦ Nat.cast_one
  apply store_exam (m := m)
  refine (Scalar.ite hs (Scalar.ite hz ho.neg ho) Scalar.zero).of_eq fun _ _ i ↦ ?_
  simp [pointExam, point, sign]

/-- Either answer occurs on every tail of a list passing the table. -/
theorem pointExam_frequent {z : ℕ → Bool} (h : MeetsExam pointExam z) (b : Bool) :
    ∃ᶠ n in atTop, z n = b := by
  cases b
  · exact Probe.points_frequent (h 1 (Probe.points (Function.injective_id) false) rfl)
  exact Probe.points_frequent (h 0 (Probe.points (Function.injective_id) true) rfl)

/-- Apply the two probes to a coded list. -/
theorem Program.Grade.frequent {e t v Z : ZFSet.{u}} (h : Grade e t v Z)
    (he : exam e t = pointExam) (b : Bool) :
    ∃ᶠ n in atTop, signs Z v t n = b := by
  unfold Grade at h
  rw [he] at h
  exact pointExam_frequent h b

end TopologyByExample.Forcing.CaptureSmall
