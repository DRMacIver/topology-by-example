/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.RetainArithmetic
public import TopologyByExample.Forcing.Capture.Signs.Small.Grading

/-!
# An oracle for changing a basis

One channel supplies the coefficients of the exam. The other
compares any two labels of the basis. This suffices to delete
all repetitions from a projected list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program

open TransitiveModel Capture.Trace Language Walsh Germ TreePoset

/-- The two channels for changing the basis. -/
def pairSignal (a i : ZFSet.{u}) : Prop :=
  let c := (unpack a).1
  let d := (unpack (unpack a).2).1
  let l := (unpack (unpack i).2).1
  let r := (unpack (unpack i).2).2
  ((unpack i).1 = ∅ ∧ row (unpack c).1 (unpack c).2 (unpack i).2) ∨
    ((unpack i).1 = insert ∅ ∅ ∧
      atLetter (unpack d).1 (unpack d).2 l = atLetter (unpack d).1 (unpack d).2 r)

/-- Read the two channels as a single oracle. -/
def pairOracle (a : ZFSet.{u}) : Oracle.{u} := fun i ↦ bit (pairSignal a i)

theorem pair_total (m : Language.{u}) (a : ZFSet.{u}) : m.Total (pairOracle a) :=
  fun _ _ ↦ bit_total _ _

/-- A single formula reads the oracle in any transitive model. -/
theorem pair_lookup : Routine.{u} fun z x y ↦ pairOracle z x = y := by
  have hs : Uniform.{u} fun _ _ ρ ↦ pairSignal (ρ 0) (ρ 1) := by
    simp only [pairSignal, atLetter, row]
    uform [left, right, CaptureFormula.Term.value]
  have h : Uniform.{u} fun _ _ ρ ↦
      (pairSignal (ρ 0) (ρ 1) ∧ ρ 2 = ∅) ∨ (¬ pairSignal (ρ 0) (ρ 1) ∧ ρ 2 = insert ∅ ∅) := by
    uform [hs]
  exact h.of_iff fun _ _ ρ _ ↦ by unfold pairOracle bit; beta_reduce; split <;> grind

theorem pair_exam (m : Language.{u}) (v e t : ZFSet.{u}) :
    m.realAt (pairOracle (input e t v t ∅)) 0 = exam e t := by
  funext i
  unfold realAt exam
  congr 1
  funext q
  have hn : (∅ : ZFSet.{u}) ≠ insert ∅ ∅ := fun h ↦
    ZFSet.notMem_empty ∅ ((congrArg (fun s ↦ ∅ ∈ s) h).mpr (ZFSet.mem_insert _ _))
  change (bit (pairSignal (input e t v t ∅) (ZFSet.pair ∅ (entry i q))) = zfNat 0) = _
  simp only [bit_iff, pairSignal, input, unpack_pair, hn, false_and, true_and, or_false]

/-- Use the second channel to enumerate first occurrences. -/
def uniquePos (m : Language.{u}) (f : Oracle.{u}) :=
  Nat.nth fun n : ℕ ↦ ∀ i < n, ¬ f (m.write ((1 : ℕ), i, n)) = m.write (0 : ℕ)

theorem uniquePos_iff (m : Language.{u}) (v e t : ZFSet.{u}) :
    uniquePos m (pairOracle (input e t v t ∅)) = retain (seq v t) := by
  have hn : (insert ∅ ∅ : ZFSet.{u}) ≠ ∅ := fun h ↦
    ZFSet.notMem_empty ∅ ((congrArg (fun s ↦ ∅ ∈ s) h).mp (ZFSet.mem_insert _ _))
  have he (i n : ℕ) :
      pairOracle (input e t v t ∅) (m.write ((1 : ℕ), i, n)) = m.write (0 : ℕ) ↔
        seq v t i = seq v t n := by
    change bit (pairSignal _ (ZFSet.pair (insert ∅ ∅) (ZFSet.pair (zfNat i) (zfNat n)))) =
      zfNat 0 ↔ _
    simp only [bit_iff, pairSignal, input, unpack_pair, hn, false_and, true_and, false_or, seq]
  unfold uniquePos retain
  simp_rw [he]

theorem arithmetic_uniquePos (m : Language.{u}) [Numerical m] :
    m.Fn fun _ f (p : ℕ × ℕ) ↦ uniquePos m f p.2 := by
  apply Fn.noEarlier (E := fun _ f i n ↦ f (m.write ((1 : ℕ), i, n)) = m.write (0 : ℕ))
  aform

end TopologyByExample.Forcing.CaptureSmall.Program
