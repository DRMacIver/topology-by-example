/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Recursion

/-!
# Each record denotes a set at the required constructible stage

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Forcing Record Order

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L}

/-- Every member of a stage appears at the successor of an earlier ordinal. -/
theorem in_successor {o : Ordinal.{0}} {x : ZFSet.{0}} (hx : x ∈ lStage o) :
    ∃ p < o, x ∈ lStage (succ p) := by
  by_cases h : ∃ p, o = succ p
  · obtain ⟨p, rfl⟩ := h
    exact ⟨p, lt_succ _, hx⟩
  have h0 : o ≠ 0 := by
    rintro rfl
    simp [lStage_zero] at hx
  obtain ⟨p, hp, he⟩ := (mem_lStage_limit h0 (not_exists.mp h)).mp hx
  exact ⟨p, hp, lStage_mono (le_succ _) he⟩

theorem prior_successor {a : L} {x : ZFSet.{0}} (hx : x ∈ lStage (number a)) :
    ∃ b < a, x ∈ lStage (succ (number b)) := by
  obtain ⟨p, hp, he⟩ := in_successor hx
  obtain ⟨b, rfl⟩ := Ordinal.typein_surj (α := L) (· < ·)
    (hp.trans (Ordinal.typein_lt_type (α := L) (· < ·) a))
  exact ⟨b, number_lt.mp hp, he⟩

theorem Complete.bounded (hf : Complete f) (a : L) :
    ∀ k l (h : Inside (Iio a) l), (f (make a k l h)).value ∈ lStage (succ (number a)) := by
  induction a using (wellFounded_lt (α := L)).induction with
  | h a ih =>
    intro k l hl
    rw [hf.row]
    change meaning f a k l ∈ _
    by_cases hk : k = firstTag
    · simpa [meaning, hk] using toZFSet_mem_lStage_succ (number a)
    by_cases hw : ∃ w, Chosen (prior f a) k l w
    · obtain ⟨w, hw⟩ := hw
      rw [meaning_of_chosen hk hw, lStage_succ]
      apply subsetBy_mem
      intro y hy
      obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
      have hs := hw.1.2.1 x hx
      have hb : x < mark a := hw.1.2.2.1 x hx
      induction x using cases_record with
      | hb => exact (not_staged_base hs).elim
      | hm b k l hl =>
        have hba : b < a := WithBot.coe_lt_coe.mp (lt_mark_iff.mp hb)
        exact lStage_mono (succ_le_of_lt (number_lt.mpr hba)) (ih b hba k l hl)
    rw [meaning_none hk hw]
    exact empty_mem_lStage_succ _

theorem Complete.earlier (hf : Complete f) {a : L} {x : Record L}
    (hx : x < mark a) (hs : Staged x) : (f x).value ∈ lStage (number a) := by
  induction x using cases_record with
  | hb => exact (not_staged_base hs).elim
  | hm b k l hl =>
    have h : b < a := WithBot.coe_lt_coe.mp (lt_mark_iff.mp hx)
    exact lStage_mono (succ_le_of_lt (number_lt.mpr h)) (hf.bounded b k l hl)

end TopologyByExample.Approachability
