/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpectrumLists
public import TopologyByExample.Forcing.Examples.LargePowerSingularModel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A common hypothesis for the 2822 orders passing the countable power test

The large power at ℵ₁, the strict increase at the continuum and the branch
family hold together in the forcing construction. All orders compatible with
the countable power bound have witnesses under this one hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologyByExample.Forcing
open scoped Ordinal

namespace TopologyByExample.Cardinals.Coverage

/-- The joint hypothesis certified by the three forcing steps. -/
abbrev SpectrumHyp : Prop :=
  (𝔠 : Cardinal.{0}) = aleph 7 ∧ Order.succ (Order.succ (aleph.{0} ω)) ≤ 2 ^ (ℵ₁ : Cardinal.{0}) ∧
    (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠 ∧ Nonempty (SingularTests.Family (aleph ω))

theorem of_spectrum (h : SpectrumHyp) :
    Plateau.Hyp ∧ PeakApex.Hyp ∧ ScaleCone.Hyp ∧
      aleph 6 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} ω := by
  have hlo : aleph.{0} ω ≤ 2 ^ (ℵ₁ : Cardinal.{0}) :=
    (Order.le_succ _).trans ((Order.le_succ _).trans h.2.1)
  have hp := plateau_of_model ⟨h.1, hlo⟩
  have hlt : (𝔠 : Cardinal.{0}) < aleph ω := by
    rw [h.1]
    exact aleph_lt_aleph.mpr (by exact_mod_cast Ordinal.natCast_lt_omega0 7)
  have h₂ : aleph.{0} 2 < 𝔠 := by
    rw [h.1]
    exact aleph_lt_aleph.mpr (by exact_mod_cast (by decide : (2 : ℕ) < 7))
  exact ⟨hp, ⟨h₂, hlt.trans_le hlo, h.2.2.1⟩,
    ⟨hlt, (h.2.1.trans_lt h.2.2.1).trans_le (power_le_power_left two_ne_zero hlt.le)⟩,
    hp.1, hlt⟩

theorem further_realised (h : SpectrumHyp) {r : Rank8} (hr : r ∈ further) : Realised r := by
  obtain ⟨_, ha, hc, hs⟩ := of_spectrum h
  simp only [further, List.mem_append] at hr
  rcases hr with (hr | hr) | hr
  · exact peakApexRanks_realised ha hr
  · exact peakConeRanks_realised hc hr
  · exact singularGaps_realised h.2.2.2.some hs hr

theorem spectrum_realised (h : SpectrumHyp) {r : Rank8} (hr : r ∈ spectrum) : Realised r := by
  rcases List.mem_append.mp hr with hr | hr
  · exact plateauList_realised (of_spectrum h).1 hr
  rcases List.mem_cons.mp hr with rfl | hr
  · exact smallDegree_of_singular h.2.2.2.some (of_spectrum h).2.2.2
  · exact further_realised h hr

/-- Positive and negative hypotheses with separate model certificates. -/
def furtherSplit {r : Rank8} (hr : r ∈ further) :
    SplitByConsistentHypotheses (Realised r) where
  pos := SpectrumHyp
  neg := GCH.{0}
  posConsistent := Singular.singularFamilyPeakConsistentWithZFC
  negConsistent := gchConsistentWithZFC
  of_pos h := further_realised h hr
  not_of_neg h := by
    rintro ⟨X, t, hi, ht, he⟩
    have hf := (List.mem_append.mp hr).elim (fun h ↦
      (List.mem_append.mp h).elim peakApexRanks_not_gch (fun h ↦ (peakConeRanks_rules h).2))
      singularGaps_not_gch
    exact nonGchProfile_not_realised_of_gch h hf X he

/-- Every candidate passing the countable power test occurs. -/
theorem spectrum_complete (h : SpectrumHyp) {r : Rank8} (hr : r ∈ schCandidates) : Realised r := by
  have hsub : spectrum ⊆ schCandidates := by
    intro v hv
    refine List.mem_filter.mpr ⟨?_, List.all_eq_true.mp spectrum_test v hv⟩
    obtain ⟨X, t, hi, ht, rfl⟩ := spectrum_realised h hv
    exact denseRank8_mem_zfcCandidates X
  have he := (List.subperm_of_subset spectrum_nodup hsub).perm_of_length_le
    (by rw [spectrum_length, schCandidates_length])
  exact spectrum_realised h (he.mem_iff.mpr hr)

theorem spectrum_lower (h : SpectrumHyp) : 2822 ≤ realisedRows.ncard := by
  rw [← spectrum_length]
  exact length_le_realisedRows_ncard _ spectrum_nodup (fun _ hr ↦ spectrum_realised h hr)

/-- With the countable power bound as well, the list is exact. -/
theorem spectrum_exact (h : SpectrumHyp) (hb : CountablePowerBound.{0}) :
    realisedRows.ncard = 2822 ∧ ∀ r : Rank8, Realised r ↔ r ∈ schCandidates := by
  refine ⟨le_antisymm ?_ (spectrum_lower h), fun r ↦ ⟨?_, spectrum_complete h⟩⟩
  · calc
      realisedRows.ncard ≤ ((schCandidates.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
        Set.ncard_le_ncard
          (realisedRows_subset_list schCandidates fun X ↦ denseRank8_mem_schCandidates hb X)
          (Finset.finite_toSet _)
      _ = (schCandidates.map Rank8.row).toFinset.card := Set.ncard_coe_finset _
      _ ≤ (schCandidates.map Rank8.row).length := List.toFinset_card_le _
      _ = 2822 := by rw [List.length_map, schCandidates_length]
  · rintro ⟨X, t, hi, ht, rfl⟩
    exact denseRank8_mem_schCandidates hb X

assert_standard_axioms furtherSplit
assert_standard_axioms spectrum_exact

end TopologyByExample.Cardinals.Coverage
