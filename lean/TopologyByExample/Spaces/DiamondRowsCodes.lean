/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsGuess
public import TopologyByExample.Spaces.DiamondRowsSchedule

/-!
# Reading tuples below a correct guess

Closing the stage under bounds on codes ensures that no tuple of the
initial segment is missed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Order

namespace TopologyByExample.DiamondRows

open Tsaban

/-- Finite subsets of a nonzero limit stage are bounded strictly below it. -/
theorem finite_below {a : Ω} (h0 : ⊥ < a) (hl : ∀ b < a, succ b < a)
    {S : Set Ω} (hs : S.Finite) (ha : S ⊆ Iio a) :
    ∃ b < a, S ⊆ Iio b := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨⊥, h0, empty_subset _⟩
  | @insert i S _ _ ih =>
    obtain ⟨b, hb, h⟩ := ih ((subset_insert i S).trans ha)
    refine ⟨max (succ i) b, max_lt (hl i (ha (mem_insert _ _))) hb, ?_⟩
    rintro j (hj | hm)
    · rw [hj]
      exact lt_of_lt_of_le (lt_succ i) (le_max_left _ _)
    exact lt_of_lt_of_le (show j < b from h hm) (le_max_right _ _)

/-- The fixed-length tuples below a given label form a countable set. -/
theorem countable_below (m : ℕ) (b : Ω) : {s : Fin m → Ω | TupleBelow b s}.Countable := by
  have : Countable (Iio b) := (OmegaOne.countable_Iio b).to_subtype
  refine (countable_range (fun t : Fin m → Iio b ↦ fun i ↦ (t i).val)).mono ?_
  exact fun s hs ↦ ⟨fun i ↦ ⟨s i, hs i⟩, rfl⟩

namespace Oracle

/-- A countable ordinal suffices to name a finite tuple. -/
theorem can_code (m : ℕ) : Nonempty ((Fin m → Ω) ↪ Ω) := by
  change #(Fin m → Ω) ≤ #Ω
  rw [mk_arrow, mk_fin, lift_id, lift_id, card_Omega]
  exact power_nat_le aleph0_lt_aleph_one.le

/-- Code a tuple by one countable ordinal. -/
def encode (m : ℕ) : (Fin m → Ω) ↪ Ω := Classical.choice (can_code m)

/-- A diamond guess controls all later rows, without exemptions. -/
def schedule (D : Oracle) : Schedule :=
  ⟨D.guess, D.support_guess, fun _ ↦ ∅⟩

end Oracle

/-- Ignore codes of tuples having an entry outside the current initial segment. -/
def Schedule.tuples (D : Schedule) (a : Ω) (m : ℕ) : Set (Fin m → Ω) :=
  {s | TupleBelow a s ∧ Oracle.encode m s ∈ (D.guess a).2}

namespace Oracle

/-- Every family is guessed correctly below a limit stage closed under a
prescribed function. -/
theorem predict_family (D : Oracle) {m : ℕ} (F : Set (Fin m → Ω)) (f : Ω → Ω) :
    ∃ a, ⊥ < a ∧ (∀ b < a, succ b < a) ∧ (∀ b < a, f b < a) ∧
      (D.guess a).1 = m ∧ D.schedule.tuples a m = {s ∈ F | TupleBelow a s} := by
  choose r hr using fun b ↦ OmegaOne.bddAbove_of_countable
    ((countable_below m b).image (encode m))
  obtain ⟨a, ha, hc, he⟩ := D.predict m (encode m '' F) fun b ↦ max (f b) (max (succ b) (r b))
  have h (b) (hb : b < a) := max_lt_iff.mp (hc b hb)
  have hl (b) (hb : b < a) := (max_lt_iff.mp (h b hb).2).1
  refine ⟨a, ha, hl, fun b hb ↦ (h b hb).1, congrArg Prod.fst he, ?_⟩
  ext s
  simp only [Schedule.tuples, schedule, he, mem_ofPred_eq, mem_inter_iff,
    (encode m).injective.mem_set_image, mem_Iio]
  refine ⟨fun hs ↦ ⟨hs.2.1, hs.1⟩, fun hs ↦ ⟨hs.2, hs.1, ?_⟩⟩
  obtain ⟨b, hb, hsub⟩ :=
    finite_below ha hl (finite_range s) (range_subset_iff.mpr hs.2)
  exact (hr b (mem_image_of_mem (encode m) (show TupleBelow b s from
    range_subset_iff.mp hsub))).trans_lt (max_lt_iff.mp (h b hb).2).2

end Oracle

end TopologyByExample.DiamondRows
