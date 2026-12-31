/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.UniverseProperties.HittingChains

/-!
# Hitting subfamilies and the number of subsets of the first uncountable cardinal

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- A large tower family and small hitting subfamilies imply `X`. -/
theorem TF_and_HS_imp_X (ht : TF) (h : HS) : X :=
  X_iff.mpr (LargeTowerFamily.lt_two_pow_aleph_one ht h)

end TopologyByExample.UniversePrinciple
