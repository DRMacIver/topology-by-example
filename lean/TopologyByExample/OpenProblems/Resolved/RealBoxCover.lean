/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.Theorems.MengerNotHurewicz
import TopologyByExample.OpenProblems.Resolved.RealBoxScale
import TopologyByExample.Theorems.Metacompactness

/-!
# Countable metacompactness of the real box product

Under 𝔡 = ℵ₁ the proof for TBE-OP-4943 gives locally finite open refinements
of countable open covers. These are point finite, as required by TBE-OP-4881.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

/-- The countable box power of the real line is countably metacompact if 𝔡 = ℵ₁. -/
public theorem realBoxProductCountablyMetacompact_of_dominatingNumber
    (h : CardinalCharacteristics.dominatingNumber = ℵ₁) :
    RealBoxProductCountablyMetacompact := by
  have : CountablyParacompactSpace BoxRealPower.Space := RealBoxScale.countablyParacompact h
  exact countablyMetacompactSpace_of_countablyParacompactSpace

end TopologyByExample.OpenProblems.Resolved
