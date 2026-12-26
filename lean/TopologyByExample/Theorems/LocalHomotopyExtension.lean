/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopySum
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.TypeStar

/-!
# Contractible open bases in open extensions

The new point has only the whole space as a neighbourhood. At each old
point we may work inside the original open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.OpenExtension

open LocalHomotopy

/-- The open extension has a basis of contractible open sets iff the original space does. -/
theorem localContractible_iff {X : Type*} [TopologicalSpace X] :
    LocalContractible (OpenExtension X) ↔ LocalContractible X := by
  have old := basisAt_iff_of_isOpenEmbedding (isOpenEmbedding_some (X := X))
    (p := fun s ↦ ContractibleSpace s) (q := fun s ↦ ContractibleSpace s)
    (fun s ↦ (isEmbedding_some.homeomorphImage s).contractibleSpace_iff)
  constructor
  · exact fun h x ↦ (old x).mp (h (some x))
  · intro h z
    cases z with
    | coe x => exact (old x).mpr (h x)
    | point =>
      intro u hu
      rw [mem_nhds_point.mp hu]
      have : HasFocalPoint (OpenExtension X) := hasFocalPoint
      have : ContractibleSpace (OpenExtension X) := HasFocalPoint.contractible
      exact ⟨univ, Filter.univ_mem, isOpen_univ, subset_rfl,
        (Homeomorph.Set.univ _).contractibleSpace⟩

end TopologyByExample.OpenExtension
