/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.ProbeCode

/-!
# Prescribed bounds for a probe

One natural number suffices to bound the degree, the total weight of
each polynomial and the absolute sum in each coefficient column.
Testing a given bound uses just the numerical language of the exam.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

open Walsh

variable {ι : Type*} {F : ℕ → Series ι} {d : ℕ}

/-- All three probe bounds with a specified common constant. -/
def ProbeBound (F : ℕ → Series ι) (d : ℕ) :=
  (∀ n, Weight (F n) d d) ∧ ∀ a, ∀ s : Finset ℕ, ∑ n ∈ s, |F n a| ≤ (d : ℝ)

theorem ProbeBound.zero (d : ℕ) : ProbeBound (fun _ ↦ fun _ : Finset ι ↦ 0) d :=
  ⟨fun _ ↦ ⟨fun _ _ ↦ rfl, by simp⟩, by simp⟩

/-- A common numerical bound exhibits the series as a probe. -/
def ProbeBound.probe (h : ProbeBound F d) : Probe ι :=
  ⟨F, d, d, d, h.1, h.2⟩

namespace Language

universe u

variable {m : Language.{u}} [Numerical m] {α κ : Type*} [Codec m α] [Codec m κ]

/-- Testing the bound, with both the sequence and the bound allowed to vary. -/
theorem arith_bound {P : ZFSet.{u} → Oracle.{u} → α → ℕ → Series κ}
    {b : ZFSet.{u} → Oracle.{u} → α → ℕ}
    (h : m.Expansion fun t f (p : α × ℕ) ↦ P t f p.1 p.2) (hb : m.Fn b) :
    m.Arith fun t f a ↦ ProbeBound (P t f a) (b t f a) := by
  apply Arith.and
  · apply Arith.all
    exact h.weight (hb.pull Simple.id.fst) (Scalar.of_nat (hb.pull Simple.id.fst))
  apply Arith.all
  apply Arith.all
  apply Scalar.le _ (Scalar.of_nat (hb.pull Simple.id.fst.fst))
  apply Scalar.sum Simple.id.snd.fn
  exact (Scalar.comp h
    (((Simple.id.fst.fst.fst.pair Simple.id.snd).pair Simple.id.fst.fst.snd).fn)).abs

end Language

end TopologyByExample.Forcing.CaptureSmall
