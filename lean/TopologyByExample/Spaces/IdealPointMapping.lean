/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointProfiles
public import TopologyByExample.Theorems.SparseCubePaths
public import TopologyByExample.Theorems.SparseCubeLoops
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.LeafBundle026

/-!
# Path properties of the ranked function groups

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

variable (G : Type) [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G]
    [T1Space G] [FirstCountableTopology G]

omit [AddGroup G] [IsTopologicalAddGroup G] [T1Space G] [FirstCountableTopology G] in
theorem has_path [Nontrivial G] [PathConnectedSpace G] : ¬ TotallyPathDisconnectedSpace G := by
  intro h
  have hs : Subsingleton G := TotallyPathDisconnectedSpace.subsingleton
  exact not_nontrivial_iff_subsingleton.mpr hs inferInstance

theorem path [PathConnectedSpace G] : PathPreconnectedSpace (Cp G) :=
  ⟨(family.functionModel G).path_connected.joined⟩

theorem local_path [PathConnectedSpace G] [LocallyPathConnectedSpace G] :
    LocallyPathConnectedSpace (Cp G) :=
  (family.functionModel G).locally_path_connected

theorem not_semi [PathConnectedSpace G] (h : ¬SimplyConnectedSpace G) :
    ¬LocalHomotopy.SemiSimple (Cp G) := by
  have := domain_uncountable
  exact fun hs ↦ h ((family.functionModel G).simple_factor hs)

omit [AddGroup G] [IsTopologicalAddGroup G] [T1Space G] [FirstCountableTopology G] in
theorem vector_path [RealVectorTopologySpace G] : PathConnectedSpace G := by
  have : ContractibleSpace G := contractible_of_vector
  infer_instance

omit [AddGroup G] [IsTopologicalAddGroup G] [T1Space G] [FirstCountableTopology G] in
theorem vector_local [RealVectorTopologySpace G] : LocallyPathConnectedSpace G := by
  have : LocallyInjectivelyPathConnectedSpace G := RealVectorTopologySpace.local_arc
  infer_instance

end Ranked

end TopologyByExample.IdealPoint
