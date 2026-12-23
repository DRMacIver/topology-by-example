/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.SequentialBRules
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.SouslinResolution.Tree

/-!
# Topological properties of universes: sequential compactness and Souslin trees

The rule `BN, ~O => ~SA`: under the continuum hypothesis a Souslin tree gives a compact Hausdorff
space of countable tightness which is not sequentially compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open UniverseProperty UniversePrinciple

/-- Rule `BN, ~O => ~SA`: under the continuum hypothesis a Souslin tree gives a compact Hausdorff
space of countable tightness which is not sequentially compact. -/
theorem BN_and_not_O_imp_not_SA (h : BN) (hO : ¬O) : ¬SA := fun hA ↦ by
  obtain ⟨X, _, hc, h2, ht, hn⟩ := exists_compact_countablyTight_not_seqCompact_of_ch
    (not_not.mp (mt O_iff.mpr hO)) (BN_iff.mp h)
  exact hn (hA X hc h2 ht)

assert_standard_axioms BN_and_not_O_imp_not_SA

end TopologyByExample.UniverseRules
