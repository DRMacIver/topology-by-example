/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchResults
public import TopologyByExample.Spaces.ThinBranchExtremes
public import TopologyByExample.Spaces.ThinBranchOrdinals

/-!
# Values distinguished by thinness and the size of the alphabet

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open Cardinals RankedP CoverGames

variable {I : Type} [Uncountable I] {B : Set (ℕ → I)}

theorem not_tight : ¬ CountablyTightSpace (Space B) :=
  fun h ↦ aleph0_lt_aleph_one.ne ((tightness_eq_aleph0_iff.mpr h).symm.trans tightness_eq)

theorem no_isolated : ¬ HasIsolatedPoint (Space B) := by
  rintro ⟨x, hx⟩
  exact no_gdelta x hx.isGδ

theorem not_gdelta_points : ¬∀ x : Space B, IsGδ ({x} : Set (Space B)) :=
  fun h ↦ no_gdelta 1 (h _)

theorem not_lindelof (h : ¬Thin B) : ¬ LindelofSpace (Space B) :=
  fun hg ↦ h (lindelof_iff.mp hg)

theorem not_weak (h : ¬Thin B) : ¬ WeaklyLindelofSpace (Space B) :=
  fun hg ↦ h (weak_iff.mp hg)

theorem not_strategic (h : ¬Listed B) : ¬ Wins .point .fin .history (Space B) :=
  fun hw ↦ h (listed_of_win hw)

theorem first_size (hi : #I = ℵ₁) (hb : Thin B) : #(Space B) = ℵ₁ :=
  (size B).trans ((max_eq_left (thin_size_first hi hb)).trans hi)

theorem full_size (hi : #I = ℵ₁) (hb : B = Set.univ) : #(Space B) = 𝔠 := by
  rw [size, hb, all_size I (hi.trans_le aleph_one_le_continuum)]
  exact max_eq_right (hi.trans_le aleph_one_le_continuum)

theorem large_size (hi : #I = 2 ^ 𝔠) : #(Space B) = 2 ^ 𝔠 := by
  have h : #B ≤ #I := by
    apply (mk_set_le _).trans
    rw [mk_arrow, lift_id, lift_id, mk_nat, hi, ← power_mul, continuum_mul_aleph0]
  exact (size B).trans ((max_eq_left h).trans hi)

theorem first_weight (hi : #I = ℵ₁) : WeightAtMostContinuum (Space B) :=
  weight_small (hi.trans_le aleph_one_le_continuum)

theorem large_density (hi : #I = 2 ^ 𝔠) : ¬ density (Space B) ≤ 𝔠 :=
  ((cantor 𝔠).trans_le (hi.symm.trans_le ((le_max_left _ _).trans_eq
    (density_eq B).symm))).not_ge

theorem large_weight (hi : #I = 2 ^ 𝔠) : ¬ WeightAtMostContinuum (Space B) :=
  fun h ↦ large_density hi ((density_le_weight _).trans (weight_le_continuum_iff.mpr h))

theorem large_not_complete (hi : #I = 2 ^ 𝔠) : ¬ CompletelyNormalSpace (Space B) :=
  not_complete (aleph_one_le_continuum.trans_lt ((cantor 𝔠).trans_eq hi.symm))

end TopologyByExample.ThinBranch
