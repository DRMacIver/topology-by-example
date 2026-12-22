/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Theorems.SecondCountableDispersion

/-!
# Countable dispersion in separable metrizable spaces under CH

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions

open TopologicalSpace

/-- The positive direction of TBE-OP-4858 follows from second countability under CH. -/
public theorem separableBiconnectedCH (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.SharpnessSeparableBiconnectedCountableDispersionSet := by
  intro X t hs hm hb
  let := pseudoMetrizableSpaceUniformity X
  have := pseudoMetrizableSpaceUniformity_countably_generated X
  have := UniformSpace.secondCountable_of_separable X
  exact hasCountableDispersionSet_of_secondCountable_biconnected_ch hCH

end TopologyByExample.OpenProblems.Solutions
