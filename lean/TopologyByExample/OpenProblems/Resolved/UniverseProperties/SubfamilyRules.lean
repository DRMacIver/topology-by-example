/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.Forcing.AlphaModels.HittingSubfamilies
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.MengerAlphaRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.AlphaHitting
import TopologyByExample.Theorems.UniverseProperties.AlphaSplittingNumber

/-!
# Topological properties of universes: small hitting subfamilies

Small hitting subfamilies bound the splitting number and the covering number of the null ideal.
If the bounding number exceeds `ℵ₁`, the same selection argument gives the implication
from `α₂` to `α₁`. At continuum `ℵ₂` the converse also holds.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics UniverseProperty

/-- Rule `HS ⇒ D`. -/
theorem HS_imp_D (h : HS) : D := D_iff.mpr (Alpha.SmallHittingSubfamilies.splittingNumber_eq h)

/-- If null covering equals the continuum, small hitting subfamilies imply CH. -/
theorem HS_and_NE_imp_BN (h : HS) (hn : NE) : BN :=
  BN_iff.mpr (hn.symm.trans (Alpha.SmallHittingSubfamilies.nullCoveringNumber_eq h))

/-- When the bounding number exceeds ℵ₁, the small subfamilies are smaller than it. -/
theorem HS_and_Hu_imp_HB (h : HS) (hb : Hu) : Alpha.HittingBelowBounding :=
  Alpha.SmallHittingSubfamilies.hittingBelowBounding h (Hu_iff.mp hb)

/-- It suffices to have hitting subfamilies smaller than the bounding number. -/
theorem HB_imp_Al (h : Alpha.HittingBelowBounding) : Al :=
  fun _ _ ↦ Alpha.one_of_two_of_hittingBelowBounding h

/-- Rule `HS, Hu ⇒ Al`. -/
theorem HS_and_Hu_imp_Al (h : HS) (hb : Hu) : Al :=
  HB_imp_Al (HS_and_Hu_imp_HB h hb)

/-- Rule `SH => HS`. -/
theorem SH_imp_HS (h : SH) : HS := Alpha.SmallHitting.smallHittingSubfamilies h

/-- Rule `C2, ~HS => ~Al`. -/
theorem C2_and_not_HS_imp_not_Al (hc : C2) (h : ¬HS) : ¬Al := fun hAl ↦ by
  have hb : ℵ₁ < boundingNumber := Hu_iff.mp (not_not.mp fun hh ↦ not_Hu_imp_not_Al hh hAl)
  obtain ⟨X, _, -, h2, h1⟩ := Alpha.exists_two_not_one_of_not_smallHittingSubfamilies hc hb h
  exact h1 (hAl X h2)

/-- Rule `Al, C2 => HS`. -/
theorem Al_and_C2_imp_HS (h : Al) (hc : C2) : HS :=
  not_not.mp fun hh ↦ C2_and_not_HS_imp_not_Al hc hh h

end TopologyByExample.UniversePrinciple
