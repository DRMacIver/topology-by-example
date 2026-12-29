/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Slots.Ground
public import TopologyByExample.Forcing.PointKept.Cover

/-!
# A binary point recording the forbidden digits

A record chooses a digit at each place. Put its binary expansion, least significant bit
first, into the block between the previous length and the current length, padding the
rest of the block with zeros. This gives a point uniformly arithmetical in the record.
Testing its initial segments will allow us to use only point tests in the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MeasuredModel.Slots

open RandomGuess TransitiveModel CreatureQSet MeasuredQSet PartitionTight PointKept

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ι r δ : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}
  {A : Set ℕ} {q i d : ℕ}

/-- A bit of the point coding the reported digits. -/
def DigitBit (A : Set ℕ) (i : ℕ) : Prop :=
  ∃ q d, Num.prev q ≤ i ∧ i < Num.k q ∧ Reports (row A 3) q d ∧ d.testBit (i - Num.prev q)

/-- The concatenation of all the reported digits, padded to the prescribed lengths. -/
def digitPoint (A : Set ℕ) : ℕ → Bool := pt {i | DigitBit A i}

/-- The family of tests of the points coding the ground slaloms. -/
def pointSystems (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) :
    Set TestSystem.{u} := {T | ∃ δ ∈ aleph1In V, T = pointSystem (digitPoint (U δ))}

theorem primrec_prev : Primrec Num.prev := Primrec.nat_casesOn₁ 0 Num.primrec_k'

/-- The bits are uniformly arithmetical in the real coding the stage. -/
theorem uar_digitBit : UAr V fun _ A i ↦ DigitBit A i := by
  simp only [DigitBit, Reports, row, Set.mem_ofPred_eq, Nat.testBit_eq_decide_div_mod_eq,
    decide_eq_true_iff]
  uarith [Primrec₂.natPair, primrec_radix, primrec_prev, Num.primrec_k', Num.primrec_pow,
    Primrec.nat_div, Primrec.nat_mod, Primrec.nat_sub]

/-- The point of each stage belongs to the ground model. -/
theorem Ground.digitPoint_mem (h : Ground V ι r U) (hδ : δ ∈ aleph1In V) :
    {i | digitPoint (U δ) i = true} ∈ reals V := by
  have hu := (h.real δ hδ).1
  have hd := uar_digitBit.specialize hu hu
  unfold Ar at hd
  simpa [digitPoint, pt] using hd

private theorem k_le_prev {p : ℕ} (hp : p < q) : Num.k p ≤ Num.prev q := by
  cases q with
  | zero => omega
  | succ q =>
    exact (Nat.pow_le_pow_iff_right one_lt_two).mp (Num.P_mono (Nat.le_of_lt_succ hp))

/-- A string has digit `d` at place `q` if it has the prescribed length and ends
with the padded binary expansion of `d`. -/
def EndsWithDigit (q : ℕ) (s : Str) (d : ℕ) : Prop :=
  s.length = Num.k q ∧ d < radix q ∧ ∀ i, Num.prev q ≤ i → i < Num.k q →
    (s[i]? = some true ↔ d.testBit (i - Num.prev q) = true)

/-- Every initial segment at a prescribed length ends with the correct digit. -/
theorem endsWithDigit_seg (hr : Reports (row A 3) q d) :
    EndsWithDigit q (seg (digitPoint A) (Num.k q)) d := by
  refine ⟨length_seg .., hr.1, fun i hi hi' ↦ ?_⟩
  have he : (seg (digitPoint A) (Num.k q))[i]? = some (digitPoint A i) := by
    simp [seg, hi']
  rw [he, Option.some.injEq]
  have he' : digitPoint A i = true ↔ DigitBit A i := by simp [digitPoint, pt]
  rw [he']
  refine ⟨?_, fun h ↦ ⟨q, d, hi, hi', hr, h⟩⟩
  rintro ⟨p, d', hp, hp', hd, ht⟩
  obtain rfl : p = q := by
    rcases lt_trichotomy p q with h | h | h
    · exact (hp'.not_ge ((k_le_prev h).trans hi)).elim
    · exact h
    · exact (hi'.not_ge ((k_le_prev h).trans hp)).elim
  rwa [hr.unique hd]

end TopologyByExample.Forcing.MeasuredModel.Slots
