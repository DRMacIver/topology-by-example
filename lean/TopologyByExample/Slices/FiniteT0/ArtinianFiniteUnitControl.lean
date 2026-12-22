/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitCycle
public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitLeaves
import Mathlib.Tactic.TypeStar

/-!
# Prescribing symmetry, semiregularity and cut points

From a connected rigid model, choose between a rigid one, one admitting
just a reflection, and one with noncommuting symmetries. Each can be
taken with a point whose stabilizer is trivial. The same argument adds
noncommuting symmetries to an abelian model, preserving the signs of
the homeomorphism fixed point property and the stabilizers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open FastCap

variable {r : Slices.Row 32} {s cut : Bool}

/-- In a decorated model, prescribe semiregularity and cut points. -/
theorem Realises.choose_decorated {g a semi f : Bool}
    (hr : Realises (decoratedRow r g a semi f) cut s) (hc : r 13 = true)
    (t c : Bool) : Realises (decoratedRow r g a t f) c s := by
  have h := hr.choose rfl rfl hc t c
  rw [decorate_twice] at h
  exact h

/-- Add a reflection or two noncommuting symmetries, preserving stabilizers.
Setting both group bits to true leaves the original group unchanged. -/
theorem Realises.control (hr : Realises r cut s) (hn : r 8 = false)
    (he : r 11 = false) (hc : r 13 = true) (ha : r 7 = true)
    {g a : Bool} (hg : g = true → r 6 = true ∧ a = true) (semi c : Bool) :
    Realises (decoratedRow r g a semi (r 20)) c s := by
  cases g with
  | true =>
    obtain ⟨hg', rfl⟩ := hg rfl
    simpa only [hg', ha] using hr.choose hn he hc semi c
  | false =>
    have h := hr.supported hn he hc false
    cases a with
    | true =>
      rw [← ha]
      exact (paired_product_decorated h hc).choose_decorated hc semi c
    | false =>
      have h' := Markers.cycle_product h rfl rfl hc
      rw [decorate_twice] at h'
      exact h'.choose_decorated hc semi c

/-- A connected rigid witness can be decorated to give any permitted
choice of rigidity and commutativity, retaining a trivial stabilizer. -/
theorem fromRigid (hr : r ∈ realisedRows) (hn : r 8 = false) (he : r 11 = false)
    (hc : r 13 = true) (hg : r 6 = true) (ha : r 7 = true) (hf : r 20 = true)
    {g a : Bool} (hga : g = true → a = true) (semi c : Bool) :
    Realises (decoratedRow r g a semi true) c false := by
  obtain ⟨_, h, _⟩ := rigid hr hn hg
  rw [← hf]
  exact h.control hn he hc ha (fun h' ↦ ⟨hg, hga h'⟩) semi c

/-- Set the three symmetry bits and the semiregularity bit of a decorated word. -/
def controlWord (w : ℕ) (g a semi hf : Bool) : ℕ :=
  (if g then 64 else 0) ||| (if a then 128 else 0) ||| (if semi then 1024 else 0) |||
  (if hf then 1048576 else 0) ||| (4293406720 &&& w)

/-- The arithmetic formula records precisely the chosen signs. -/
theorem controlWord_eq (w : ℕ) (g a semi hf : Bool) :
    decoratedRow (wordRow32 w) g a semi hf = wordRow32 (controlWord w g a semi hf) := by
  funext i
  unfold controlWord wordRow32
  simp only [Nat.testBit_or, Nat.testBit_and]
  cases g <;> cases a <;> cases semi <;> cases hf <;> fin_cases i <;> rfl

/-- Packed recipe for a rigid input. The target bits specify the group and
semiregularity, and the cut sign is free. -/
theorem controlRigidWord {w v : ℕ} {c : Bool} (hr : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 13 = true ∧
      w.testBit 6 = true ∧ w.testBit 7 = true ∧ w.testBit 20 = true ∧
      (v.testBit 6 = true → v.testBit 7 = true) ∧
      controlWord w (v.testBit 6) (v.testBit 7) (v.testBit 10) true = v) :
    Realises (wordRow32 v) c false := by
  obtain ⟨hn, he, h13, hg, ha, hf, hga, ht⟩ := hc
  have h := fromRigid hr hn he h13 hg ha hf hga (v.testBit 10) c
  rwa [controlWord_eq, ht] at h

end TopologyByExample.FinitePoset.Extended
