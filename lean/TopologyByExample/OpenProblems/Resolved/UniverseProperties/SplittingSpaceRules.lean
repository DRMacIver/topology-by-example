/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.SplittingDiamondRules
public import TopologyByExample.Forcing.EfimovTree.Principle
import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondSpace
import TopologyByExample.OpenProblems.Resolved.SubOstaszewski.Catalogue
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.SupportedSplitting.Branch

/-!
# Topological properties of universes: further rules from sub-Ostaszewski spaces

The splitting diamond and the tree splitting principle each give a countably compact
sub-Ostaszewski space. Such a space is perfectly normal and not compact, and its one-point
compactification is hereditarily separable and not perfectly normal. This gives the rule
`DP => ~K`, and the tree splitting principle refutes `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open UniverseProperty

/-- Rule `DP => ~K`: some hereditarily separable compact Hausdorff space is not perfectly normal. -/
theorem UniversePrinciple.DP_imp_not_K (h : DP) : ¬K := fun hK ↦ by
  obtain ⟨X, _, _, hX, _⟩ := SplittingDiamond.existsCountablyCompactSubOstaszewskiSpace h
  obtain ⟨Y, _, _, _, _, hn⟩ := ExistsSubOstaszewskiSpace.exists_compact ⟨X, _, _, hX⟩
  exact hn (hK Y)

/-- The tree splitting principle refutes `N`: some perfectly normal countably compact space is not
compact. -/
theorem UniverseRules.treeSplitting_imp_not_N (h : EfimovTree.TreeSplitting) : ¬N := fun hN ↦
  N_iff_catalogue.mp hN (OpenProblems.SubOstaszewski.op4864_of_exists
    h.existsCountablyCompactSubOstaszewskiSpace)

end TopologyByExample
