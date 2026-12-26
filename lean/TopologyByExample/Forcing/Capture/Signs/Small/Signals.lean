/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Program
public import TopologyByExample.Forcing.Capture.Signs.Small.MakeArray
public import TopologyByExample.Forcing.Capture.Signs.Small.Readout
public import TopologyByExample.Forcing.Capture.Signs.Small.Evaluation

/-!
# Coding coefficients and signs

A signal has two sections. The first gives the lower cuts of the
coefficients of a series. The second supplies the signs on the list of
variables used by that series.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Program

open Language TreePoset CaptureFormula Walsh

open Classical in
/-- One bit as a natural number, with zero for an affirmative answer. -/
def bit (p : Prop) : ZFSet.{u} := if p then ∅ else insert ∅ ∅

@[simp] theorem bit_iff (p : Prop) : bit.{u} p = zfNat 0 ↔ p := by
  have h : (insert ∅ ∅ : ZFSet.{u}) ≠ ∅ := fun h ↦
    ZFSet.notMem_empty ∅ ((congrArg (fun s ↦ ∅ ∈ s) h).mp (ZFSet.mem_insert _ _))
  change bit.{u} p = ∅ ↔ p
  by_cases hp : p <;> simp only [bit, hp, ite_false, ite_true, h]

/-- Taking a bit gives an object of the arithmetic language. -/
theorem bit_total (m : Language.{u}) (p : Prop) : bit.{u} p ∈ m.objects := by
  unfold bit
  split
  · exact m.domain.empty
  exact m.domain.nat (zfNat_mem_omega 1)

/-- The two signals use a common input token. -/
def input (e x v t Z : ZFSet.{u}) :=
  ZFSet.pair (ZFSet.pair e x) (ZFSet.pair (ZFSet.pair v t) Z)

/-- Reading the membership of a variable in the sign set. -/
def positive (Z v t i : ZFSet.{u}) := Germ.atLetter v t i ∈ Z

open Classical in
/-- The sign sequence on a specified list. -/
def signs (Z v t : ZFSet.{u}) (i : ℕ) : Bool := decide (positive Z v t (zfNat i))

@[simp] theorem signs_true (Z v t : ZFSet.{u}) (i : ℕ) :
    signs Z v t i = true ↔ Germ.seq v t i ∈ Z := by
  classical
  exact decide_eq_true_iff

/-- The two sections of a signal. -/
def signal (a i : ZFSet.{u}) : Prop :=
  let c := (unpack a).1
  let z := (unpack a).2
  let d := (unpack z).1
  ((unpack i).1 = ∅ ∧ row (unpack c).1 (unpack c).2 (unpack i).2) ∨
    ((unpack i).1 = insert ∅ ∅ ∧ positive (unpack z).2 (unpack d).1 (unpack d).2 (unpack i).2)

/-- The oracle given by a signal. -/
def oracle (a : ZFSet.{u}) : Oracle.{u} := fun i ↦ bit (signal a i)

/-- An oracle is available at every input token. -/
theorem total (m : Language.{u}) (a : ZFSet.{u}) : m.Total (oracle a) :=
  fun _ _ ↦ bit_total _ _

/-- Signal lookup has one formula in all transitive models. -/
theorem lookup : Routine.{u} fun z x y ↦ oracle z x = y := by
  have hs : Uniform.{u} fun _ _ ρ ↦ signal (ρ 0) (ρ 1) := by
    simp only [signal, positive, Germ.atLetter, row]
    uform [left, right, CaptureFormula.Term.value]
  have h : Uniform.{u} fun _ _ ρ ↦
      (signal (ρ 0) (ρ 1) ∧ ρ 2 = ∅) ∨ (¬ signal (ρ 0) (ρ 1) ∧ ρ 2 = insert ∅ ∅) := by
    uform [hs]
  exact h.of_iff fun _ _ ρ _ ↦ by unfold oracle bit; beta_reduce; split <;> grind

/-- The finite object used to index a coefficient comparison. -/
def argument (s : Finset ℕ) (q : Fraction) :=
  ZFSet.pair (pack zfNat.{u} s) (ZFSet.pair (zfNat q.1)
    (ZFSet.pair (zfNat q.2.1) (zfNat q.2.2)))

/-- Read the coefficients of one series from a test. -/
def series (e x : ZFSet.{u}) : Series ℕ :=
  fun s ↦ amount fun q ↦ row e x (argument s q)

theorem coeff (m : Language.{u}) (e x v t Z : ZFSet.{u}) (s : Finset ℕ) :
    m.realAt (oracle (input e x v t Z)) 0 s = series e x s := by
  unfold realAt series
  congr 1
  funext q
  have hn : (∅ : ZFSet.{u}) ≠ insert ∅ ∅ := fun h ↦
    ZFSet.notMem_empty ∅ ((congrArg (fun s ↦ ∅ ∈ s) h).mpr (ZFSet.mem_insert _ _))
  change (bit (signal (input e x v t Z) (ZFSet.pair ∅ (argument s q))) =
    zfNat 0) = _
  simp only [bit_iff, signal, input, unpack_pair, hn, false_and, true_and, or_false]

theorem vote (m : Language.{u}) (e x v t Z : ZFSet.{u}) (i : ℕ) :
    oracle (input e x v t Z) (m.write ((1 : ℕ), i)) = m.write (0 : ℕ) ↔
      signs Z v t i = true := by
  have hn : (insert ∅ ∅ : ZFSet.{u}) ≠ ∅ := fun h ↦
    ZFSet.notMem_empty ∅ ((congrArg (fun s ↦ ∅ ∈ s) h).mp (ZFSet.mem_insert _ _))
  change bit (signal (input e x v t Z) (ZFSet.pair (insert ∅ ∅) (zfNat i))) =
    zfNat 0 ↔ _
  simp only [bit_iff, signal, input, unpack_pair, hn, false_and, true_and, false_or,
    signs_true, positive, Germ.seq]

end Program

end TopologyByExample.Forcing.CaptureSmall
