/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Forcing.ConvergenceModels.SouslinCompactum

/-!
# Topological properties of universes: the continuum hypothesis with a Souslin tree

The rule `BN, ~O => ~A`: under the continuum hypothesis a Souslin tree gives a compact Hausdorff
space of countable tightness which is not sequential.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open UniverseProperty

/-- Rule `BN, ~O => ~A`: under the continuum hypothesis a Souslin tree gives a compact Hausdorff
space of countable tightness which is not sequential. -/
theorem BN_and_not_O_imp_not_A (h : BN) (hO : ¬O) : ¬A := fun hA ↦ by
  obtain ⟨X, _, hc, h2, ht, hn⟩ := exists_compact_countablyTight_not_sequential_of_ch
    (not_not.mp (mt O_iff.mpr hO)) (BN_iff.mp h)
  exact hn (hA X hc h2 ht)

end TopologyByExample.UniverseRules
