/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
import TopologyByExample.Spaces.TopologistsSineCurveChain
import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Dimension and connectivity of the chain of topologist's sine curves

Remove the joints and a countable dispersion set from every block. Any connected set
that remains lies in the interior of one block and hence has at most one point. Local
compactness and second countability give σ-compactness, so the existence of this
dispersion set bounds the covering dimension by one.

The foot of the first sine curve is approached by an open graph branch lying in a different
path component. This distinguishes their homeomorphism orbits.

The negative path-connectedness result is due to the existing chain construction.
This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions
open Spaces.TopologistsSineCurveChain

/-- The chain admits a countable dispersion set. -/
public theorem TbeOp5774.proved :
    FrontierMined.PartialMatchTopologistsSineCurveChainHasHasCountableDispersionSet :=
  hasCountableDispersionSet

/-- The chain has covering dimension at most one. -/
public theorem TbeOp5772.proved :
    FrontierMined.PartialMatchTopologistsSineCurveChainHasDimAtMostOne := by
  have : HasCountableDispersionSet Space := hasCountableDispersionSet
  exact PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne

/-- The dimension bound implies finite dimensionality. -/
public theorem TbeOp5773.proved :
    FrontierMined.PartialMatchTopologistsSineCurveChainHasFiniteDimensional :=
  ⟨1, TbeOp5772.proved.out⟩

/-- Projection to a single block obstructs path connectedness. -/
public theorem TbeOp5776.disproved :
    ¬ FrontierMined.PartialMatchTopologistsSineCurveChainHasPathConnected :=
  not_pathPreconnectedSpace

/-- No contraction can join the two path components of a block under projection. -/
public theorem TbeOp5771.disproved :
    ¬ FrontierMined.PartialMatchTopologistsSineCurveChainHasContractible := by
  intro h
  have : ContractibleSpace Space := h
  exact not_pathPreconnectedSpace PolishSpaces.contractible_pathPreconnected

private theorem chain_not_openOrbits :
    ¬OpenOrbitsSpace Spaces.TopologistsSineCurveChain.Space := by
  obtain ⟨p, hp⟩ := Spaces.TopologistsSineCurveChain.exists_nonopen_orbit
  exact fun h ↦ hp (h.out p)

/-- The chain has a nonopen orbit, so it is not homogeneous. -/
public theorem TbeOp5775.disproved :
    ¬FrontierMined.PartialMatchTopologistsSineCurveChainHasHomogeneous := by
  intro h
  have : HomogeneousSpace Spaces.TopologistsSineCurveChain.Space := h
  exact chain_not_openOrbits HomeoGroups.homogeneous_openOrbits

/-- Bihomogeneity would imply homogeneity of the chain. -/
public theorem TbeOp5770.disproved :
    ¬FrontierMined.PartialMatchTopologistsSineCurveChainHasBihomogeneous := by
  intro h
  have : BihomogeneousSpace Spaces.TopologistsSineCurveChain.Space := h
  exact TbeOp5775.disproved PolishSpaces.bihomogeneous_homogeneous

/-- Strong local homogeneity would make every orbit open. -/
public theorem TbeOp5777.disproved :
    ¬FrontierMined.PartialMatchTopologistsSineCurveChainHasStronglyLocallyHomogeneous := by
  intro h
  have : StronglyLocallyHomogeneousSpace Spaces.TopologistsSineCurveChain.Space := h
  exact chain_not_openOrbits HomeoGroups.slh_openOrbits

end TopologyByExample.OpenProblems.Solutions
