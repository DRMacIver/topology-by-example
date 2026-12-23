/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamond
import TopologyByExample.OpenProblems.Resolved.SubOstaszewski.Catalogue
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondSpace

/-!
# Topological properties of universes: the splitting diamond

The rules `DP => ~A`, `DP => ~N` and `DP => D` for the principle `DP`, the splitting diamond.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

/-- `DP`: the splitting diamond. -/
@[expose] def UniversePrinciple.DP : Prop := SplittingDiamond

open UniversePrinciple UniverseProperty

namespace UniverseRules

/-- Rule `DP => ~A`: some compact Hausdorff space of countable tightness is not sequential. -/
theorem DP_imp_not_A (h : DP) : ¬A := by
  obtain ⟨X, _, hc, h2, _, hn⟩ :=
    (SplittingDiamond.existsCountablyCompactSubOstaszewskiSpace h).exists_compact_not_sequential
  exact fun hA ↦ A_iff_catalogue.mp hA
    ⟨X, _, hc, h2, hn, CompactHausdorff.hereditarilySeparable_countablyTight⟩

/-- Rule `DP => ~N`: some perfectly normal countably compact space is not compact. -/
theorem DP_imp_not_N (h : DP) : ¬N := fun hN ↦ N_iff_catalogue.mp hN
  (OpenProblems.SubOstaszewski.op4864_of_exists
    (SplittingDiamond.existsCountablyCompactSubOstaszewskiSpace h))

/-- Rule `DP => D`: the splitting diamond implies `𝔰 = ℵ₁`. -/
theorem DP_imp_D (h : DP) : D := D_iff.mpr (SplittingDiamond.splittingNumber_eq h)

end UniverseRules

end TopologyByExample
