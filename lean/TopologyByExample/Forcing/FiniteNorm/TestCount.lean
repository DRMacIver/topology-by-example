/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.System
import Mathlib.Data.Fintype.BigOperators
import TopologyByExample.Forcing.FiniteNorm.Numbers
import TopologyByExample.Forcing.MeasuredModel.Bounded
import TopologyByExample.Forcing.PointKept.Cuts

/-!
# Counting all narrow tests of a fixed length

Lists of distinct binary strings of length `k` have length at most `2 ^ k`. Counting all
lists of each smaller length gives a uniform bound, independent of the rate of the test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.FiniteNorm

open CreatureQSet PartitionTight PointKept Encodable

private theorem tests_le {p : ℕ} (hp : 2 ≤ p) : (p + 1) * p ^ p ≤ tower 3 p := by
  calc
    _ ≤ (p + 1) * (p + 1) ^ p := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) _)
    _ = (p + 1) ^ (p + 1) := (pow_succ' _ _).symm
    _ ≤ _ := pow_le_tower_three (by nlinarith)

/-- There are at most `tower 3 (Num.P m)` tests over all rates at place `m`. -/
theorem encard_tests (m : ℕ) :
    {a | ∃ e, IsTest Num.k e m a}.encard ≤ (tower 3 (Num.P m) : ℕ) := by
  let X := {s : Str | s.length = Num.k m}
  have hX : X.encard = (Num.P m : ℕ) := by
    change ENat.card (List.Vector Bool (Num.k m)) = _
    rw [ENat.card_eq_coe_fintype_card, card_vector, Fintype.card_bool]
    rfl
  let Y (i : ℕ) := {t : List Str | t.length = i ∧ ∀ s ∈ t, s ∈ X}
  have hY (i) (hi : i < Num.P m + 1) : (Y i).encard ≤ (Num.P m ^ Num.P m : ℕ) := by
    refine (Set.encard_le_encard ?_).trans ((encard_lists_le (S := fun _ ↦ X) (n := i)
      (m := Num.P m) fun _ _ ↦ hX.le).trans ?_)
    · exact fun t ht ↦ ⟨ht.1, fun j b hb ↦ ht.2 b (List.mem_of_getElem? hb)⟩
    · exact_mod_cast Nat.pow_le_pow_right (Nat.two_pow_pos _) (Nat.le_of_lt_succ hi)
  refine (Set.encard_le_encard (t := encode '' {t | ∃ i < Num.P m + 1, t ∈ Y i}) ?_).trans
    ((Set.encard_image_le _ _).trans ((MeasuredModel.encard_values_le (s := Y) _ hY).trans ?_))
  · rintro _ ⟨e, t, rfl, -, ht, hw⟩
    have h : t.length ≤ Num.P m :=
      (le_maxWidth hw).trans (by
        unfold maxWidth Num.P
        exact Nat.pow_le_pow_right two_pos (Nat.findGreatest_le _))
    exact ⟨t, ⟨t.length, Nat.lt_succ_of_le h, rfl, ht⟩, rfl⟩
  · have hp : 2 ≤ Num.P m := by
      have := Num.k_pos m
      have : Num.k m < 2 ^ Num.k m := Nat.lt_two_pow_self
      unfold Num.P
      omega
    exact_mod_cast tests_le hp

end TopologyByExample.Forcing.FiniteNorm
