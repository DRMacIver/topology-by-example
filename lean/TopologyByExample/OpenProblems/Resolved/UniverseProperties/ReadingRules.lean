/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.ContinuumReadings
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.CardinalRules
import TopologyByExample.Axioms.Independence.CH

/-!
# Random readings and the size of separable compacta

For a continuum of size `ℵ₂` with small power, random readings at `ℵ₁`
supply the parameter required by the general theorem on continuum readings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open Forcing UniverseProperty UniversePrinciple

/-- The cardinal hypotheses allow `ℵ₁` to serve as the parameter in continuum readings. -/
theorem RR_and_C2_and_not_X_imp_CR (h : RandomReadingsIn (Set.univ : Set ZFSet.{0}))
    (hc : C2) (hx : ¬X) : ContinuumReadingsIn (Set.univ : Set ZFSet.{0}) :=
  h.continuumReadingsIn (continuumEqAleph2In_univ_iff.mpr hc)
    (powerAleph1EqContinuumIn_univ_iff.mpr (power_eq_of_not_X hx))

/-- The resulting size bound for separable sequentially compact compacta. -/
theorem RR_and_C2_and_not_X_imp_V (h : RandomReadingsIn (Set.univ : Set ZFSet.{0}))
    (hc : C2) (hx : ¬X) : V :=
  (RR_and_C2_and_not_X_imp_CR h hc hx).separableSeqCompactCardinality

end TopologyByExample.UniverseRules
