/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailProfiles

/-!
# Profiles relative to the size of the continuum

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals

variable {I : Type} [LinearOrder I] [Uncountable I] [WellFoundedLT I]

omit [WellFoundedLT I] in
theorem second_upper (hi : #I = Order.succ ℵ₁) : #(Space I) ≤ 2 ^ 𝔠 :=
  ((size I).trans hi).trans_le
    (Order.succ_le_of_lt (aleph_one_le_continuum.trans_lt (cantor 𝔠)))

omit [WellFoundedLT I] in
theorem second_upper_ch (hi : #I = Order.succ ℵ₁) (hc : continuum.{0} = ℵ₁) :
    ¬#(Space I) ≤ 𝔠 :=
  (hc.trans_lt (first_lt_second.trans_eq ((size I).trans hi).symm)).not_ge

omit [WellFoundedLT I] in
theorem second_upper_not_ch (hi : #I = Order.succ ℵ₁) (hc : continuum.{0} ≠ ℵ₁) :
    #(Space I) ≤ 𝔠 :=
  ((size I).trans hi).trans_le
    (Order.succ_le_of_lt (lt_of_le_of_ne aleph_one_le_continuum hc.symm))

theorem second_density_ch (hi : #I = Order.succ ℵ₁) (hc : continuum.{0} = ℵ₁) :
    ¬density (Space I) ≤ 𝔠 :=
  (hc.trans_lt (first_lt_second.trans_eq ((density_eq I).trans hi).symm)).not_ge

theorem second_density_not_ch (hi : #I = Order.succ ℵ₁) (hc : continuum.{0} ≠ ℵ₁) :
    density (Space I) ≤ 𝔠 :=
  ((density_eq I).trans hi).trans_le
    (Order.succ_le_of_lt (lt_of_le_of_ne aleph_one_le_continuum hc.symm))

theorem second_weight_ch (hi : #I = Order.succ ℵ₁) (hc : continuum.{0} = ℵ₁) :
    ¬WeightAtMostContinuum (Space I) :=
  fun h ↦ second_density_ch hi hc ((density_le_weight _).trans (weight_le_continuum_iff.mpr h))

theorem second_weight_not_ch (hi : #I = Order.succ ℵ₁) (hc : continuum.{0} ≠ ℵ₁) :
    WeightAtMostContinuum (Space I) :=
  small_weight ((size I).symm.trans_le (second_upper_not_ch hi hc))

omit [WellFoundedLT I] in
theorem middle_closed_ch (h : Middle I) (hc : continuum.{0} = ℵ₁) :
    ∃ S : Set (Space I), IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S := by
  obtain ⟨e⟩ := alternating h.1 h.2
  obtain ⟨S, hs, hd, he⟩ := e.closed_discrete
  exact ⟨S, hs, hd, (hc.trans he.symm).le⟩

theorem middle_closed_not_ch (h : Middle I) (hc : continuum.{0} ≠ ℵ₁) :
    ¬∃ S : Set (Space I), IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S := by
  rintro ⟨S, hs, hd, ht⟩
  have hm : #S ≤ extent (Space I) := by
    have hb : BddAbove {κ : Cardinal | ∃ E : Set (Space I),
        IsClosed E ∧ DiscreteTopology E ∧ #E = κ} :=
      ⟨#(Space I), by rintro _ ⟨E, _, _, rfl⟩; exact mk_set_le _⟩
    exact (le_csSup hb ⟨S, hs, isDiscrete_iff_discreteTopology.mp hd, rfl⟩).trans (le_max_right _ _)
  have hl := (degree aleph0_lt_aleph_one.le).mpr (not_long h.2)
  exact hc (le_antisymm (ht.trans (hm.trans ((extent_le_lindelofDegree _).trans hl)))
    aleph_one_le_continuum)

end TopologyByExample.OrdinalTail
