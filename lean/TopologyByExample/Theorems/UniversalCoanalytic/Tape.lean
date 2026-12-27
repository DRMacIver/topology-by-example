/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniversalCoanalytic.Games

/-!
# A coanalytic test on streams of bit pairs

Pairs starting with a true bit supply data. The other pairs are discarded.
On streams where only discarded pairs occur after some point and their second
bits are eventually constant, prescribe that eventual bit as the answer.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.UniversalCoanalytic

open DescriptiveSetTheory MeasureTheory

/-- Number of data bits in a finite prefix. -/
def count (z : Tape) : ℕ → ℕ
  | 0 => 0
  | n + 1 => count z n + if (z n).1 then 1 else 0

theorem continuous_count (n : ℕ) : Continuous (fun z ↦ count z n) := by
  induction n with
  | zero => exact continuous_const
  | succ n ih =>
    let weight : Bool → ℕ := fun b ↦ if b then 1 else 0
    exact ih.add ((continuous_of_discreteTopology (f := weight)).comp (continuous_apply n).fst)

/-- Tapes whose data bit of index `n` is present and true. -/
def bit (n : ℕ) : Set Tape := {z | ∃ i, z i = (true, true) ∧ count z i = n}

theorem measurableSet_bit (n : ℕ) : MeasurableSet (bit n) := by
  simp only [bit, ofPred_exists, ofPred_and]
  exact MeasurableSet.iUnion fun i ↦
    (isClosed_eq (continuous_apply i) continuous_const).measurableSet.inter
      (isClosed_eq (continuous_count i) continuous_const).measurableSet

/-- Extract the data, filling any unassigned bits with false. -/
def decode (z : Tape) : Cantor := fun n ↦ (bit n).boolIndicator z

theorem measurable_decode : Measurable decode := by
  refine Measurable.of_eval fun n ↦ measurable_to_bool ?_
  change MeasurableSet ((bit n).boolIndicator ⁻¹' {true})
  rw [Set.preimage_boolIndicator_true]
  exact measurableSet_bit n

/-- Eventually the tape supplies only discarded pairs with second bit `b`. -/
def silent (b : Bool) : Set Tape := {z | ∀ᶠ i in atTop, z i = (false, b)}

theorem measurableSet_silent (b : Bool) : MeasurableSet (silent b) := by
  simp only [silent, eventually_atTop, ofPred_exists, ofPred_forall]
  exact MeasurableSet.iUnion fun _ ↦ MeasurableSet.iInter fun i ↦
    MeasurableSet.iInter fun _ ↦ (isClosed_eq (continuous_apply i) continuous_const).measurableSet

/-- Test the decoded sequence, with a prescribed answer on eventually silent inputs. -/
def padded (W : Set Cantor) : Set Tape :=
  (silent false)ᶜ ∩ (silent true ∪ decode ⁻¹' W)

theorem coanalytic_padded {W : Set Cantor} (hW : AnalyticSet Wᶜ) :
    AnalyticSet (padded W)ᶜ := by
  have : PolishSpace Cantor := {}
  have : PolishSpace Tape := {}
  exact coanalytic_inter (coanalytic_of_measurableSet (measurableSet_silent false).compl)
    (coanalytic_union (coanalytic_of_measurableSet (measurableSet_silent true))
      (coanalytic_preimage_of_measurable measurable_decode hW))

theorem padded_of_silent {b : Bool} {z : Tape} (hz : z ∈ silent b) (W : Set Cantor) :
    z ∈ padded W ↔ b = true := by
  cases b with
  | false => exact iff_of_false (fun h ↦ h.1 hz) Bool.false_ne_true
  | true =>
    refine iff_of_true ⟨?_, Or.inl hz⟩ rfl
    intro h
    obtain ⟨i, hi, hi'⟩ := Filter.Eventually.exists
      ((show ∀ᶠ i in atTop, z i = (false, false) from h).and hz)
    exact Bool.false_ne_true (congrArg Prod.snd (hi.symm.trans hi'))

end TopologyByExample.UniversalCoanalytic
