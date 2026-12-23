/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.HittingRules
public import TopologyByExample.Forcing.AlphaModels.HittingSubfamilies

/-!
# Topological properties of universes: small hitting subfamilies

The rules `SH => HS`, `C2, ~HS => ~Al` and `Al, C2 => HS`, for the lists in
`notes/forcing/universe-principles.yaml`. Here `HS` says that every `ω`-hitting family of sets of
naturals has a hitting subfamily of size at most `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics UniverseProperty

/-- Every `ω`-hitting family has a hitting subfamily of size at most `ℵ₁`. -/
@[expose] def HS : Prop := Alpha.SmallHittingSubfamilies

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
