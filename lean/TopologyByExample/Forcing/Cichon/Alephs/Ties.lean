/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import TopologyByExample.Forcing.Cichon.Alephs.Indices

/-!
# Counting patterns with an initial segment of ties

Deleting an initial segment of ties gives an arbitrary shorter word.
This lets us count fibres of the projection without enumerating a
large function space in the kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

open Thinning

namespace Five

/-- Patterns tied to the first cardinal up through position `k`. -/
def tied (k : ℕ) : Set (Pattern 4) := {e | Pattern.index e k = 1}

theorem mem_tied_iff {k : ℕ} (hk : k ≤ 9) {e : Pattern 4} :
    e ∈ tied k ↔ ∀ i : Fin 9, i.val < k → e i = false := by
  change Pattern.index e k = 1 ↔ _
  induction k with
  | zero => simp [Pattern.index]
  | succ k ih =>
    have hk' : k < 2 * 4 + 1 := hk
    rw [Pattern.index, dite_eq_left hk']
    have hl : 1 ≤ Pattern.index e k := Indices.index_mono e (Nat.zero_le _)
    constructor
    · intro h i hi
      split at h
      · omega
      next he =>
        rcases (Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi)) with lt | eq
        · exact (ih (by omega)).mp h i lt
        · have hi : i = ⟨k, hk'⟩ := Fin.ext eq
          exact hi ▸ Bool.eq_false_iff.mpr he
    · intro h
      rw [h ⟨k, hk'⟩ (Nat.lt_succ_self _), ite_eq_right Bool.false_ne_true]
      exact (ih (by omega)).mpr fun i hi => h i (Nat.lt_succ_of_lt hi)

theorem tied_anti : Antitone tied := by
  intro k l h e he
  have hl : Pattern.index e l = 1 := he
  exact le_antisymm ((Indices.index_mono e h).trans hl.le)
    (Indices.index_mono e (Nat.zero_le k))

/-- Retain just the suffix after deleting the first `k` gaps. -/
def suffix (k : ℕ) (hk : k ≤ 9) : tied k ≃ (Fin (9 - k) → Bool) where
  toFun e i := e.val ⟨k + i.val, by omega⟩
  invFun f := ⟨fun i => if h : i.val < k then false else f ⟨i.val - k, by omega⟩,
    (mem_tied_iff hk).mpr fun i hi => dite_eq_left hi⟩
  left_inv e := by
    apply Subtype.ext
    funext i
    dsimp
    split
    next h => exact ((mem_tied_iff hk).mp e.property i h).symm
    next h =>
      apply congrArg e.val
      apply Fin.ext
      exact Nat.add_sub_of_le (le_of_not_gt h)
  right_inv f := by
    funext i
    dsimp
    split
    · omega
    · congr 1
      exact Fin.ext (Nat.add_sub_cancel_left _ _)

theorem ncard_tied {k : ℕ} (h : k ≤ 9) : (tied k).ncard = 2 ^ (9 - k) := by
  change Nat.card (tied k) = _
  rw [Nat.card_congr (suffix k h), Nat.card_eq_fintype_card, Fintype.card_fun,
    Fintype.card_bool, Fintype.card_fin]

theorem ncard_band {k l : ℕ} (hkl : k ≤ l) (hl : l ≤ 9) :
    (tied k \ tied l).ncard = 2 ^ (9 - k) - 2 ^ (9 - l) := by
  rw [Set.ncard_sdiff (tied_anti hkl), ncard_tied (hkl.trans hl), ncard_tied hl]

end Five

end TopologyByExample.Forcing.Cichon
