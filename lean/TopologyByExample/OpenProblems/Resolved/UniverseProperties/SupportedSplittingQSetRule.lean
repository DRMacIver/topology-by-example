/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.UniverseProperties.SupportedSplittingQSet

/-!
# Supported splitting and uncountable Q-sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- When `Hu` holds, supported splitting precludes an uncountable Q-set. -/
theorem LS_and_Hu_imp_E (h : LS) (hb : Hu) : E := by
  apply E_iff.mpr
  rintro ⟨Q, hQ, hq⟩
  exact hQ (SplittingCompacta.SupportedSplitting.countable_of_isQSubset h (Hu_iff.mp hb) hq)

end TopologyByExample.UniversePrinciple
