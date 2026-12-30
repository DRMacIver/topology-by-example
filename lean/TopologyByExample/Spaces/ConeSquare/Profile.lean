/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ConeSquare.Motions
public import TopologyByExample.Theorems.ConeSquare.Local
public import TopologyByExample.Theorems.ContractibleProducts
public import TopologyByExample.Theorems.LeafBundle025
public import TopologyByExample.Theorems.OrderRealizationCW
public import TopologyByExample.Spaces.CWManifoldBase
public import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Local contractibility of the Higman cone

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open scoped unitInterval

namespace TopologyByExample.ConeSquare

open FinitePoset.Pi1Cert.Examples

/-- The interval is a CW complex, hence has a basis of contractible open sets. -/
theorem interval_local : LocalHomotopy.LocalContractible I :=
  have := CWManifolds.unitInterval_cwComplexSpace
  CWComplexes.Local.localContractible

/-- The Hilbert cube has a basis of contractible open sets. -/
theorem cube_local : LocalHomotopy.LocalContractible Q :=
  have := PolishSpaces.unitInterval_contractible
  LocalHomotopy.localContractible_power interval_local

/-- Local contractibility holds at both kinds of points in the cone. -/
theorem Higman.local_basis : LocalHomotopy.LocalContractible Higman.Space := by
  have := acyclic84_pathConnectedSpace.nonempty
  have := Higman.metrizable
  have hc : CompactSpace (FiniteT0.OrderRealization acyclic84Code.Space) :=
    @McCord.compactSpace_realization _ (specializationOrder _) (Fintype.ofFinite _)
  have hw : CWComplexSpace (FiniteT0.OrderRealization acyclic84Code.Space) :=
    @McCord.Realization.cwComplexSpace _ (specializationOrder _) (Fintype.ofFinite _)
  have hk : LocalHomotopy.LocalContractible (FiniteT0.OrderRealization acyclic84Code.Space) :=
    CWComplexes.Local.localContractible
  exact (FiniteModel.presentation acyclic84Code.Space).locallyContractible interval_local
    (hk.prod cube_local)

end TopologyByExample.ConeSquare
