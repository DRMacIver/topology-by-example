/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Simultaneous
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.PerfectNormalityRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations

/-!
# Topological properties of universes: small nonmeagre sets and Lindelöf cones

If `M` fails, that is, if there is a nonmeagre set of reals of size `ℵ₁`, then there are Lindelöf
cones with finite selections. Thus `L` fails and, if an uncountable Q-set exists, `Hp` fails.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics UniverseProperty

/-- Rule `~M => LP`. One list of clopens handles a countable sequence of covers. -/
theorem LP_of_not_M (h : ¬M) : ConeSpaces.StrongLindelofCones := by
  rw [M_iff, not_lt] at h
  exact ConeSpaces.strongLindelofCones_of_nonmeagre (h.antisymm aleph_one_le_meagreUniformityNumber)

/-- Rule `~M => LC`. -/
theorem LC_of_not_M (h : ¬M) : LC := (LP_of_not_M h).lindelofCones

/-- Under hereditary paracompactness for completely normal Corson compacta, a small
nonmeagre set rules out uncountable Q-sets. -/
theorem Hp_and_not_M_imp_E (hp : Hp) (hm : ¬M) : E :=
  E_iff.mpr fun hQ ↦ Hp_iff_catalogue.mp hp ((LP_of_not_M hm).exists_corsonCompactum hQ)

/-- Rule `L => M`. -/
theorem L_imp_M (h : L) : M := by_contra fun hm ↦ LC_imp_not_L (LC_of_not_M hm) h

end TopologyByExample.UniversePrinciple
