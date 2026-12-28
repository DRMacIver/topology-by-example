/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Patterns
public import Mathlib.SetTheory.Cardinal.Finite

/-!
# Indexing the targets by finite alephs

Under CH take one successor for every requested strict inequality,
starting with the first uncountable cardinal. Without CH only the first
such step needs to account for the size of the ground continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal Order Set

namespace TopologyByExample.Forcing.Thinning

theorem GCH.ch (gch : GCH.{u}) : (𝔠 : Cardinal.{u}) = ℵ₁ := by
  rw [← two_power_aleph0, gch _ le_rfl, succ_aleph0]

namespace Pattern

variable {n : ℕ}

/-- One plus the number of strict gaps up to this entry. -/
def index (e : Pattern n) : ℕ → ℕ
  | 0 => 1
  | k + 1 =>
    if h : k < 2 * n + 1 then
      if e ⟨k, h⟩ then index e k + 1 else index e k
    else index e k

theorem value_eq_aleph (ch : (𝔠 : Cardinal.{u}) = ℵ₁) (e : Pattern n) (k : ℕ) :
    value.{u} e k = ℵ_ (index e k : Ordinal.{u}) := by
  induction k with
  | zero => rw [value, index, Nat.cast_one]
  | succ k ih =>
    have hle : (𝔠 : Cardinal.{u}) ≤ value.{u} e k := by
      rw [ch]
      exact monotone e (Nat.zero_le _)
    rw [value, index]
    split
    · split
      · rw [max_eq_left hle, ih, succ_aleph, Nat.cast_succ]
      · exact ih
    · exact ih

theorem admissible_iff_ne_bot (h : (𝔠 : Cardinal.{u}) ≠ ℵ₁) (e : Pattern n) :
    Admissible.{u} e ↔ e ≠ ⊥ := by
  rw [Admissible, or_iff_left h]
  refine ⟨?_, fun he => ?_⟩
  · rintro ⟨i, hi⟩ rfl
    contradiction
  contrapose! he
  funext i
  exact Bool.eq_false_iff.mpr (he i)

/-- With CH there are 512 admissible requests. -/
theorem card_ch (ch : (𝔠 : Cardinal.{u}) = ℵ₁) :
    Nat.card {e : Pattern 4 // Admissible.{u} e} = 512 := by
  classical
  let f : {e : Pattern 4 // Admissible.{u} e} ≃ Pattern 4 :=
    Equiv.subtypeUnivEquiv fun _ => Or.inr ch
  rw [Nat.card_congr f, Nat.card_eq_fintype_card, card_four]

/-- Otherwise there are exactly 511. -/
theorem card_not_ch (h : (𝔠 : Cardinal.{u}) ≠ ℵ₁) :
    Nat.card {e : Pattern 4 // Admissible.{u} e} = 511 := by
  classical
  let f : {e : Pattern 4 // Admissible.{u} e} ≃ {e : Pattern 4 // ¬ e = ⊥} :=
    Equiv.subtypeEquivRight fun e => admissible_iff_ne_bot h e
  have hc : Fintype.card {e : Pattern 4 // e = ⊥} = 1 :=
    Fintype.card_eq_one_iff.mpr ⟨⟨⊥, rfl⟩, fun x => Subtype.ext x.property⟩
  rw [Nat.card_congr f, Nat.card_eq_fintype_card,
    Fintype.card_subtype_compl (fun e : Pattern 4 => e = ⊥), hc, card_four]

end Pattern

end TopologyByExample.Forcing.Thinning
