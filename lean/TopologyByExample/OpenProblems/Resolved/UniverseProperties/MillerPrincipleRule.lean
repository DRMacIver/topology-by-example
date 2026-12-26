/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
public import TopologyByExample.Theorems.UltrafilterTower.Tower
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.MengerAlphaRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.NontrivialRemainders
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.PrincipleRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.UltrafilterTower.Miller

/-!
# Topological properties of universes: Miller reaping and ultrafilters with a tower

The rule `MR, Me => PT` and its consequences for autohomeomorphisms of `ℕ*`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- Rule `MR, Me => PT`. -/
theorem MR_and_Me_imp_PT (h : MR) (hm : Me) : SetTheory.UltrafilterTower :=
  SelectionPrinciples.MillerReaping.ultrafilterTower h (Me_iff.mp hm)

/-- Rule `MR, Me => ~Tr`. -/
theorem MR_and_Me_imp_not_Tr (h : MR) (hm : Me) : ¬Tr := (MR_and_Me_imp_PT h hm).not_tr

/-- Rule `C2, Mp => ~Tr`. -/
theorem C2_and_Mp_imp_not_Tr (hc : C2) (h : Mp) : ¬Tr :=
  MR_and_Me_imp_not_Tr (C2_and_Mp_imp_MR hc h) (not_not.mp fun hm ↦ not_Me_imp_not_Mp hm h)

end TopologyByExample.UniversePrinciple
