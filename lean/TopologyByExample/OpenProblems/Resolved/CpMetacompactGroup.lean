/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.CpOmegaOnePlusOne.Metacompact
import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotLindelof
import TopologyByExample.Theorems.CpTransfers
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.CpExtraDensity

/-!
# A metacompact topological group that is not paracompact

For the closed ordinal interval, the pointwise topology makes continuous real functions a
metacompact group. The countable chain condition would turn paracompactness into Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions

/-- The real pointwise function space of the closed ordinal interval witnesses TBE-OP-10268. -/
public theorem cpOrdinal_op10268 : FrontierMined.Curated100Frontier10268 := by
  refine ⟨PointwiseFunctionSpace (OnePoint OmegaOne) ℝ, inferInstance,
    PointwiseFunctionSpace.admitsGroup PolishSpaces.realLine_admitsTopologicalGroupStructure,
    CpOrdinal.metacompactSpace_pointwiseFunctionSpace, ?_⟩
  intro hp
  apply CpOrdinal.not_lindelofSpace_pointwiseFunctionSpace
  exact lindelofSpace_of_paracompactSpace_of_ccc (PointwiseFunctionSpace.countableChainCondition
    inferInstance inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions
