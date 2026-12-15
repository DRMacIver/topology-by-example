/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.RankSums
public import TopologyByExample.Cardinals.LargePowerRecipes
public import TopologyByExample.Forcing.Examples.LargeContinuumPower
public import TopologyByExample.Forcing.Examples.LargePowerCertificate

/-!
# Simultaneous realisations with two gaps in the power function

Cardinals between the continuum and its power set provide 319 profiles
that meet the CH rule but fail the GCH rule. The two gaps together
provide another 207 profiles outside the CH list.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologyByExample.Forcing

namespace TopologyByExample.Cardinals.Coverage

/-- Arithmetic needed by the simultaneous constructions. -/
abbrev TwoGaps : Prop := aleph.{0} 6 < (𝔠 : Cardinal.{0}) ∧ LargePower.Hyp

/-- The model with continuum ℵ₇ and at least ℵ_ω subsets of the reals suffices. -/
theorem twoGaps_of_model (h : (𝔠 : Cardinal.{0}) = aleph 7 ∧
    aleph.{0} Ordinal.omega0 ≤ 2 ^ (𝔠 : Cardinal.{0})) : TwoGaps := by
  refine ⟨by rw [h.1]; exact aleph_lt_aleph.mpr (by exact_mod_cast (by decide : (6 : ℕ) < 7)),
    lt_of_lt_of_le ?_ h.2⟩
  rw [h.1]
  have he (n : ℕ) : (Order.succ^[n]) (aleph.{0} 7) = aleph (7 + n : ℕ) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, Cardinal.succ_aleph]
      simp [add_assoc]
  rw [he]
  exact aleph_lt_aleph.mpr (Ordinal.natCast_lt_omega0 _)

theorem mixed (h : TwoGaps) : LargePower.MixedHyp :=
  ⟨lt_trans (aleph_lt_aleph.mpr (by exact_mod_cast (by decide : (3 : ℕ) < 6))) h.1, h.2⟩

private theorem power_nodup : (zfc ++ largePowerRanks).Nodup := by
  refine List.nodup_append.mpr ⟨zfc_nodup, largePowerRanks_nodup, ?_⟩
  intro x hx y hy e
  subst y
  exact Bool.noConfusion ((zfc_isGchRule hx).symm.trans (largePowerRanks_rules hy).2)

private theorem power_realised (h : LargePower.Hyp) {r : Rank8}
    (hr : r ∈ zfc ++ largePowerRanks) : Realised r :=
  (List.mem_append.mp hr).elim zfc_realised (largePowerRanks_realised h)

/-- A large second power alone suffices for 617 orders from the CH list. -/
theorem large_power_lower (h : LargePower.Hyp) : 617 ≤ realisedRows.ncard := by
  have hl : (zfc ++ largePowerRanks).length = 617 := by
    rw [List.length_append, zfc_length, largePowerRanks_length]
  rw [← hl]
  exact length_le_realisedRows_ncard _ power_nodup (fun _ hr ↦ power_realised h hr)

/-- Count profiles under a common hypothesis on both powers. -/
theorem two_gaps_lower (h : TwoGaps) : 1836 ≤ realisedRows.ncard := by
  let l := (zfc ++ largePowerRanks) ++ (mixedPowerRanks ++ gapRanks)
  have hl : l.length = 1836 := by
    simp only [l, List.length_append, zfc_length, largePowerRanks_length,
      mixedPowerRanks_length, gapRanks_length]
  have hd : l.Nodup := by
    refine List.nodup_append.mpr ⟨power_nodup, mixed_append_gapRanks_nodup, ?_⟩
    intro x hx y hy e
    subst y
    have ht := (List.mem_append.mp hx).elim zfc_isChRule (fun hp ↦ (largePowerRanks_rules hp).1)
    have hf := (List.mem_append.mp hy).elim mixedPowerRanks_not_ch gapRanks_not_ch
    exact Bool.noConfusion (ht.symm.trans hf)
  rw [← hl]
  refine length_le_realisedRows_ncard _ hd fun r hr ↦ ?_
  rcases List.mem_append.mp hr with hr | hr
  · exact power_realised h.2 hr
  exact (List.mem_append.mp hr).elim (mixedPowerRanks_realised (mixed h)) (gapRanks_realised h.1)

/-- The power gap witnesses already occur under a certified hypothesis extending CH. -/
def largePowerRank_split {r : Rank8} (hr : r ∈ largePowerRanks) :
    SplitByConsistentHypotheses (Realised r) where
  pos := (𝔠 : Cardinal.{0}) = aleph 1 ∧ aleph.{0} Ordinal.omega0 ≤ 2 ^ (𝔠 : Cardinal.{0})
  neg := GCH.{0}
  posConsistent := chAndLargeContinuumPowerConsistentWithZFC
  negConsistent := gchConsistentWithZFC
  of_pos h := largePowerRanks_realised (LargePower.of_ch_and_large_power h) hr
  not_of_neg h := by
    rintro ⟨X, t, hi, ht, he⟩
    exact (strict_independence_largePowerRanks hr).2 h X he

/-- The constructions with both gaps also have certified opposing hypotheses. -/
def mixedPowerRank_split {r : Rank8} (hr : r ∈ mixedPowerRanks) :
    SplitByConsistentHypotheses (Realised r) where
  pos := (𝔠 : Cardinal.{0}) = aleph 7 ∧ aleph.{0} Ordinal.omega0 ≤ 2 ^ (𝔠 : Cardinal.{0})
  neg := (𝔠 : Cardinal.{0}) = aleph 1
  posConsistent := twoGapsConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos h := mixedPowerRanks_realised (mixed (twoGaps_of_model h)) hr
  not_of_neg h := by
    rintro ⟨X, t, hi, ht, he⟩
    exact (strict_independence_mixedPowerRanks hr).2 h X he

assert_standard_axioms large_power_lower
assert_standard_axioms two_gaps_lower
assert_standard_axioms twoGaps_of_model
assert_standard_axioms largePowerRank_split
assert_standard_axioms mixedPowerRank_split

end TopologyByExample.Cardinals.Coverage
