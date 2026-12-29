/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.Forcing.MillerModels.NullHitting
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.MengerAlphaRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations

/-!
# Topological properties of universes: small hitting and the covering number of the null ideal

The rules `C2, NE => ~SH`, `BE, NE => ~Al` and `C2, NE => ~Al`, for the lists in
`notes/forcing/universe-principles.yaml`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics UniverseProperty

/-- Rule `C2, NE => ~SH`. -/
theorem C2_and_NE_imp_not_SH (hc : C2) (h : NE) : ¬SH := fun hs ↦ by
  have h1 : (ℵ_ 2 : Cardinal.{0}) = ℵ₁ :=
    hc.symm.trans (Eq.symm h |>.trans (Alpha.SmallHitting.nullCoveringNumber_eq hs))
  exact (aleph_lt_aleph.mpr one_lt_two).ne' h1

/-- Rule `BE, NE => ~Al`. -/
theorem BE_and_NE_imp_not_Al (hb : BE) (h : NE) : ¬Al := fun hAl ↦ by
  have hn : nullUniformityNumber ≤ dominatingNumber := by
    refine le_trans ?_ (hb.ge.trans boundingNumber_le_dominatingNumber)
    exact nullUniformityNumber_le_continuum
  obtain ⟨X, _, -, h2, h1⟩ := Alpha.exists_two_not_one_of_boundingNumber_le_nullCoveringNumber
    (hb.trans h.symm).le hn
  exact h1 (hAl X h2)

/-- Rule `C2, NE => ~Al`. -/
theorem C2_and_NE_imp_not_Al (hc : C2) (h : NE) : ¬Al := fun hAl ↦ by
  have hb : ℵ₁ < boundingNumber := Hu_iff.mp (not_not.mp fun hh ↦ not_Hu_imp_not_Al hh hAl)
  exact BE_and_NE_imp_not_Al (boundingNumber_le_continuum.antisymm
    (hc.le.trans (aleph_two_le hb))) h hAl

end TopologyByExample.UniversePrinciple
