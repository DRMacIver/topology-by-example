/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerCriterion
public import TopologyByExample.Spaces.GammaTowerFranklin

/-!
# The continuum consequence of uncountable Q-sets

Maps testing memberships of ordinal labels also encode arbitrary
sets of countable ordinals by single sets of integers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Cardinal Filter


theorem equal_powers_of_largeQ (h : LargeQ) : 2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠 := by
  obtain ⟨r, hr⟩ := decodable h
  choose f hf using hr
  have hi : Function.Injective f := by
    intro A B he
    ext i
    obtain ⟨n, hn, hm⟩ := ((hf A i).and (hf B i)).exists
    rw [he] at hn
    exact hn.symm.trans hm
  refine le_antisymm ?_ ?_
  · have hu := (mk_le_of_injective hi).trans_eq mk_set_nat
    rwa [mk_set, OmegaOne, mk_toType, Ordinal.card_omega] at hu
  rw [← two_power_aleph0]
  exact power_le_power_left (by simp) aleph0_lt_aleph_one.le

theorem no_largeQ_of_ch (h : continuum.{0} = ℵ₁) : ¬LargeQ :=
  fun he ↦ (cantor ℵ₁).ne' ((equal_powers_of_largeQ he).trans h)

theorem initial_without_q (h : ¬LargeQ) : ¬CompletelyNormalSpace FranklinRajagopalanInitial :=
  fun hn ↦ h (initial_largeQ hn)

theorem whole_without_q (h : ¬LargeQ) : ¬CompletelyNormalSpace FranklinRajagopalan :=
  fun hn ↦ h (whole_largeQ hn)

theorem sum_without_q (h : ¬LargeQ) :
    ¬CompletelyNormalSpace (FranklinRajagopalanInitial ⊕ ℕ) :=
  fun hn ↦ h (sum_largeQ hn)

end TopologyByExample.GammaTowers
