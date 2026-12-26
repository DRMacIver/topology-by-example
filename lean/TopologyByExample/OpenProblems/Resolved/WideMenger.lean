/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Spaces.WideMenger
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationMore

/-!
# TBE-OP-11345. A Menger Gδ space of large weight under CH

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

open Cardinal TopologicalSpace

/-- The wide matrix with finite variations gives a Menger space. As a regular
hereditarily Lindelöf space it is also perfectly normal. -/
public theorem wideMenger (ch : continuum.{0} = ℵ₁) : FrontierMined.RankedTriple0412 := by
  obtain ⟨m, h⟩ := WideLindelof.exists_matrix_with_variations ch
  have : HereditarilyLindelofSpace m.space := m.hereditary
  have : PerfectlyNormalSpace m.space :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  exact ⟨m.space, inferInstance, GDeltaSpace.of_perfectlyNormal, h.menger, m.weight ch⟩

end TopologyByExample.OpenProblems.Resolved
