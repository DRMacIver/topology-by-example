/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.CompactSystemRule
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.PrincipleRulesLast
import TopologyByExample.Theorems.SupportedSplitting.Construct

/-!
# Splitting reals with countable supports: rules for principles

The rule `LS => CD`, and with it `LS => ~N` and `LS => ~K`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open UniverseProperty

namespace UniversePrinciple

/-- Rule `LS => CD`. -/
theorem LS_imp_CD (h : LS) : CD :=
  SplittingCompacta.SupportedSplitting.existsCompactDenseSystem h

/-- Rule `LS => ~N`: some perfectly normal countably compact space is not compact. -/
theorem LS_imp_not_N (h : LS) : ¬N := UniverseRules.CD_imp_not_N (LS_imp_CD h)

/-- Rule `LS => ~K`: some hereditarily separable compact Hausdorff space is not perfectly normal. -/
theorem LS_imp_not_K (h : LS) : ¬K := UniverseRules.CD_imp_not_K (LS_imp_CD h)

end UniversePrinciple

end TopologyByExample
