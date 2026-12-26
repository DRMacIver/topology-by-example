/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.HittingIn
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.AlphaModels.StringSplitting
import all TopologyByExample.Forcing.JointProfiles.SouslinFree
import all TopologyByExample.Forcing.PowerCollapse.Sequences
import all TopologyByExample.Forcing.AlphaModels.SummableModels

/-!
# Models without Souslin trees and without small hitting subfamilies

A countable support iteration of length `ω₂` which alternates the poset of strings with the poset
destroying Souslin trees gives models of Souslin's hypothesis with `𝔠 = ℵ₂`, `𝔰 = ℵ₁`,
`𝔟 = cov(ℳ) = non(ℳ) = ℵ₂` and an `ω`-hitting family without a hitting subfamily of size `ℵ₁`. Both
values of `2^ℵ₁ > 𝔠` occur.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel SummableLaver UniverseProfile ProperIteration

/-- The last step of the construction keeps the property that `ℵ₁` thin sets of strings can be
escaped. -/
private theorem escapesIn_of_lastStep {W N : CTM.{u}} (h : LastStep W N)
    (hW : EscapesIn W.carrier) : EscapesIn N.carrier := by
  cases h with
  | refl => exact hW
  | souslinTree hS hT hG => exact escapesIn_of_treeStep (.souslinTree hS hT hG) hW
  | collapse hG =>
    have h := collapseAleph2_noNewAleph1Sequences W (powersetIn_mem aleph1In_mem) hG
    intro D hD hDω hD1
    rw [h.powersetIn_omega_eq] at hDω
    obtain ⟨hDW, hD1'⟩ := h.small_mem hD (powersetIn_mem omega_mem) hDω hD1
    obtain ⟨A, hA, hAi, hAD⟩ := hW D hDW hDω hD1'
    exact ⟨A, h.subset hA, hAi, hAD⟩

/-- **Souslin's hypothesis with `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`, with the profile**, with `𝔠 = ℵ₂` and
without small hitting subfamilies. -/
theorem UniverseProfile.realised_noSouslin_hechler_not_hitting (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ SmallHittingSubfamiliesIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, hh⟩ := exists_noTree stringSpec
    (fun M ↦ summablePoset.supplies_isPicIn M _ _)
    (fun M ↦ (summablePoset.supplies_isRealCopy M _ _).mono fun _ _ ⟨_, _, he, h⟩ ↦
      (addsCohen_of_copy he h).addsReal) (fun M hCH hAll G hG ↦ by
      have hS := summablePoset.supplies_isRealCopy M aleph2In_mem isOrdinal_aleph2In
      have hcov := hAll.not_meagreCovering hCH hG (Supplies.cofinally_left
        (hS.mono fun _ _ ⟨_, _, he, h⟩ ↦ addsCohen_of_copy he h))
      have hb := hAll.not_bounding hCH hG (Supplies.cofinally_left
        (hS.mono fun _ _ ⟨_, _, he, h⟩ ↦ addsDominating_of_copy he h))
      exact .of_large (iff_of_true rfl (string_treePoset_splittingNumberEqAleph1In hCH hG))
        (iff_of_true rfl hb) (iff_of_true rfl hcov)
        (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))
        (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
        (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)) power
  refine ⟨N, hh, hN.continuumEqAleph2In hc,
    (escapesIn_of_lastStep hN ?_).not_smallHittingSubfamiliesIn⟩
  exact escapesIn_of_cofinally (allPic_souslinFree (summablePoset.supplies_isPicIn M _ _)) hM.ch hG
    (Supplies.cofinally_left ((summablePoset.supplies_isRealCopy M _ _).mono
      fun _ _ ⟨_, _, he, h⟩ ↦ addsEscaping_of_copy he h))

assert_standard_axioms UniverseProfile.realised_noSouslin_hechler_not_hitting

end TopologyByExample.Forcing
