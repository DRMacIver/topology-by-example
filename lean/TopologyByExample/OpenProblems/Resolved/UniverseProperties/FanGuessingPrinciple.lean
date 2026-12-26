/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.SplittingDiamondRules
public import TopologyByExample.Theorems.FanGuessing.Guessing
import TopologyByExample.Forcing.FanGuessing.SplittingDiamond
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.FanGuessingRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.FanGuessing.Diamond
import TopologyByExample.Theorems.FanGuessing.Splitting

/-!
# Topological properties of universes: the fan guessing principle

The rules `diamond => FG`, `FG => DP`, `FG => ~A`, `FG => ~B` and `FG => D` for the fan guessing
principle `FG`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

/-- `FG`: the fan guessing principle. -/
@[expose] def UniversePrinciple.FG : Prop := Capturing.FanGuessing

open UniversePrinciple UniverseProperty

namespace UniverseRules

/-- Rule `diamond => FG`. -/
theorem Dia_imp_FG (h : OrdinalCombinatorics.Diamond) : FG := h.fanGuessing

/-- Rule `FG => DP`. -/
theorem FG_imp_DP (h : FG) : DP := Capturing.FanGuessing.splittingDiamond h

/-- Rule `FG => ~A`: some compact Hausdorff space of countable tightness is not sequential. -/
theorem FG_imp_not_A (h : FG) : ¬A := fun hA ↦
  A_iff_catalogue.mp hA (OpenProblems.FanGuessing.op1340_of_fanGuessing h)

/-- Rule `FG => ~B`: some completely normal compact Hausdorff space is not sequentially compact. -/
theorem FG_imp_not_B (h : FG) : ¬B := fun hB ↦
  B_iff_catalogue.mp hB (OpenProblems.FanGuessing.op1343_of_fanGuessing h)

/-- Rule `FG => D`: the fan guessing principle implies `𝔰 = ℵ₁`. -/
theorem FG_imp_D (h : FG) : D := D_iff.mpr h.capturingPrinciple.splittingNumber_eq

end UniverseRules

end TopologyByExample
