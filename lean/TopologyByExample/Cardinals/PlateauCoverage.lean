/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.PowerCoverage
public import TopologyByExample.Cardinals.LargePowerPeak
public import TopologyByExample.Cardinals.LargePowerPlateauRecipes
public import TopologyByExample.Forcing.Examples.LargePowerPlateauCertificate

/-!
# Simultaneous witnesses when the power set of ℵ₁ is large

There are 303 unconditional profiles. Of the additional 2456 profiles,
345 pass the CH test, while 2111 have at least one strictly intermediate
cardinal between ℵ₀ and the continuum. Each of these 2456 profiles is
impossible under GCH.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologyByExample.Forcing

namespace TopologyByExample.Cardinals.Coverage

/-- Enough intermediate cardinals follow from the two values in the model. -/
theorem plateau_of_model (h : (𝔠 : Cardinal.{0}) = aleph 7 ∧
    aleph.{0} Ordinal.omega0 ≤ 2 ^ (ℵ₁ : Cardinal.{0})) : Plateau.Hyp := by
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

theorem twoGaps_of_plateau (h : Plateau.Hyp) : TwoGaps :=
  ⟨h.1, h.2.trans_le (power_le_power_left two_ne_zero aleph_one_le_continuum)⟩

/-- The two collections of examples exploiting the power set of ℵ₁. -/
def additional := peakRanks ++ plateauRanks

theorem additional_realised (h : Plateau.Hyp) {r : Rank8} (hr : r ∈ additional) :
    Realised r :=
  (List.mem_append.mp hr).elim (peakRanks_realised h) (plateauRanks_realised h)

/-- All additional orders have a hypothesis realising them and an opposing GCH model. -/
def plateauRankSplit {r : Rank8} (hr : r ∈ additional) :
    SplitByConsistentHypotheses (Realised r) where
  pos := (𝔠 : Cardinal.{0}) = aleph 7 ∧ aleph.{0} Ordinal.omega0 ≤ 2 ^ (ℵ₁ : Cardinal.{0})
  neg := GCH.{0}
  posConsistent := twoGapsAtAlephOneConsistentWithZFC
  negConsistent := gchConsistentWithZFC
  of_pos h := additional_realised (plateau_of_model h) hr
  not_of_neg h := by
    rintro ⟨X, t, hi, ht, he⟩
    have hf := (List.mem_append.mp hr).elim peakRanks_not_gch plateauRanks_not_gch
    exact nonGchProfile_not_realised_of_gch h hf X he

private theorem no_middle_nodup :
    (peakChRanks ++ (plateauChRanks ++ largePowerRanks)).Nodup := by
  apply List.Nodup.of_map Rank8.key
  rw [show peakChRanks ++ (plateauChRanks ++ largePowerRanks) =
    [peakChRanks, plateauChRanks, largePowerRanks].flatten by simp, List.map_flatten]
  apply (mergeLists_perm 345 _).nodup
  apply nodup_of_isStrictlySorted
  decide +kernel

set_option maxHeartbeats 1600000 in
-- The kernel merges and compares 2111 keys across ten sorted lists.
private theorem with_middle_nodup :
    (peakGapRanks ++ (plateauGapRanks ++ (mixedPowerRanks ++ gapRanks))).Nodup := by
  apply List.Nodup.of_map Rank8.key
  rw [gapRanks, ← List.flatten_cons, ← List.flatten_cons, ← List.flatten_cons, List.map_flatten]
  apply (mergeLists_perm 2111 _).nodup
  apply nodup_of_isStrictlySorted
  decide +kernel

/-- All orders witnessed under the common hypothesis. -/
def plateauList := (zfc ++ (peakChRanks ++ (plateauChRanks ++ largePowerRanks))) ++
  (peakGapRanks ++ (plateauGapRanks ++ (mixedPowerRanks ++ gapRanks)))

theorem plateauList_nodup : plateauList.Nodup := by
  have hn :
      (zfc ++ (peakChRanks ++ (plateauChRanks ++ largePowerRanks))).Nodup := by
    refine List.nodup_append.mpr ⟨zfc_nodup, no_middle_nodup, ?_⟩
    rintro r hz _ hr rfl
    have hf := (List.mem_append.mp hr).elim (fun h ↦ (peakChRanks_rules h).2) (fun h ↦
      (List.mem_append.mp h).elim (fun h ↦ (plateauChRanks_rules h).2)
        (fun h ↦ (largePowerRanks_rules h).2))
    exact Bool.noConfusion ((zfc_isGchRule hz).symm.trans hf)
  refine List.nodup_append.mpr ⟨hn, with_middle_nodup, ?_⟩
  rintro r ha _ hb rfl
  have ht := (List.mem_append.mp ha).elim zfc_isChRule (fun h ↦
    (List.mem_append.mp h).elim (fun h ↦ (peakChRanks_rules h).1) (fun h ↦
      (List.mem_append.mp h).elim (fun h ↦ (plateauChRanks_rules h).1)
        (fun h ↦ (largePowerRanks_rules h).1)))
  have hf := (List.mem_append.mp hb).elim peakGapRanks_not_ch (fun h ↦
    (List.mem_append.mp h).elim plateauGapRanks_not_ch (fun h ↦
      (List.mem_append.mp h).elim mixedPowerRanks_not_ch gapRanks_not_ch))
  exact Bool.noConfusion (ht.symm.trans hf)

theorem plateauList_length : plateauList.length = 2759 := by
  simp only [plateauList, List.length_append, zfc_length, peakChRanks_length,
    peakGapRanks_length, plateauChRanks_length,
    largePowerRanks_length, plateauGapRanks_length, mixedPowerRanks_length, gapRanks_length]

theorem plateauList_realised (h : Plateau.Hyp) {r : Rank8} (hr : r ∈ plateauList) :
    Realised r := by
  have hg := twoGaps_of_plateau h
  simp only [plateauList, List.mem_append] at hr
  rcases hr with (hr | hr | hr | hr) | hr | hr | hr | hr
  · exact zfc_realised hr
  · exact peakRanks_realised h (List.mem_append_left _ hr)
  · exact plateauRanks_realised h (List.mem_append_left _ hr)
  · exact largePowerRanks_realised hg.2 hr
  · exact peakRanks_realised h (List.mem_append_right _ hr)
  · exact plateauRanks_realised h (List.mem_append_right _ hr)
  · exact mixedPowerRanks_realised (mixed hg) hr
  · exact gapRanks_realised h.1 hr

/-- A common arithmetic hypothesis suffices for all 2759 orders. -/
theorem plateau_lower (h : Plateau.Hyp) : 2759 ≤ realisedRows.ncard := by
  rw [← plateauList_length]
  exact length_le_realisedRows_ncard _ plateauList_nodup (fun _ hr ↦ plateauList_realised h hr)

assert_standard_axioms plateauRankSplit
assert_standard_axioms plateau_lower

end TopologyByExample.Cardinals.Coverage
