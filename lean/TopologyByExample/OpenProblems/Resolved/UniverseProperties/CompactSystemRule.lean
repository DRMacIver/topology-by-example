/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.OstaszewskiTrees.CompactBridge
import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondSpace
import TopologyByExample.OpenProblems.Resolved.SubOstaszewski.Catalogue
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Topological properties of universes: countably compact dense systems

The rules `CD => ~A`, `CD => ~K` and `CD => ~N` for the principle `CD`: there is a dense system of
neighbourhoods on `ω₁` in which every sequence has a cluster point. The system gives a hereditarily
separable, locally compact, countably compact space which is not compact. Its one-point
compactification has countable tightness, and the space is sequentially closed in it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

/-- `CD`: there is a countably compact dense system of neighbourhoods on `ω₁`. -/
@[expose] def UniversePrinciple.CD : Prop := ExistsCompactDenseSystem

open UniversePrinciple UniverseProperty

namespace UniverseRules

/-- Rule `CD => ~A`: some compact Hausdorff space of countable tightness is not sequential. -/
theorem CD_imp_not_A (h : CD) : ¬A := by
  obtain ⟨X, _, hc, h2, _, hn⟩ :=
    (ExistsCompactDenseSystem.existsCountablyCompactSubOstaszewskiSpace
      h).exists_compact_not_sequential
  exact fun hA ↦ hn (hA X hc h2 CompactHausdorff.hereditarilySeparable_countablyTight)

/-- Rule `CD => ~K`: some hereditarily separable compact Hausdorff space is not perfectly normal. -/
theorem CD_imp_not_K (h : CD) : ¬K := fun hK ↦ by
  obtain ⟨X, _, _, _, _, hn⟩ :=
    (ExistsCompactDenseSystem.existsDenseSystem h).existsSubOstaszewskiSpace.exists_compact
  exact hn (hK X)

/-- Rule `CD => ~N`: some perfectly normal countably compact space is not compact. -/
theorem CD_imp_not_N (h : CD) : ¬N := fun hN ↦ N_iff_catalogue.mp hN
  (OpenProblems.SubOstaszewski.op4864_of_exists
    (ExistsCompactDenseSystem.existsCountablyCompactSubOstaszewskiSpace h))

/-- The internal form of `CD` in the universe of all sets gives `~A`. -/
theorem not_A_of_existsCompactDenseSystemIn
    (h : Forcing.SubOstaszewski.ExistsCompactDenseSystemIn (Set.univ : Set ZFSet.{0})) : ¬A :=
  CD_imp_not_A (Forcing.SubOstaszewski.existsCompactDenseSystemIn_univ_iff.mp h)

end UniverseRules

end TopologyByExample
