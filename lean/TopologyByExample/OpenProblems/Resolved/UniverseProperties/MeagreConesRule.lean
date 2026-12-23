/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.PrincipleRulesMore
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.OpenProblems.Resolved.LindelofCones.ListTowerSpace

/-!
# Topological properties of universes: small nonmeagre sets and Lindelöf cones

If `M` fails, that is, if there is a nonmeagre set of reals of size `ℵ₁`, then there are Lindelöf
cones, and `L` fails.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics UniverseProperty

/-- Rule `~M => LC`. -/
theorem LC_of_not_M (h : ¬M) : LC := by
  rw [M_iff, not_lt] at h
  exact (ConeSpaces.closedLists_of_nonmeagre
    (h.antisymm aleph_one_le_meagreUniformityNumber)).lindelofCones

/-- Rule `L => M`. -/
theorem L_imp_M (h : L) : M := by_contra fun hm ↦ LC_imp_not_L (LC_of_not_M hm) h

end TopologyByExample.UniversePrinciple
