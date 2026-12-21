/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import all TopologyByExample.Theorems.CountableActionsRigidProduct
import TopologyByExample.Theorems.MarkerTreeQuasi
import TopologyByExample.Theorems.MarkerTreeDimension
import TopologyByExample.Theorems.MarkerSpaceDim
import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.PolishSpacesOperators2

/-!
# A rigid punctiform sum and product

The marked railway tree is totally disconnected. Its one-point extension is connected
and punctiform. In the sum these factors are invariant, and in the product the fibres
over the tree are exactly the connected components.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace
open TopologyByExample.MarkerSpace TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Resolved.RigidRailwayProductAndSum

private abbrev A := H ℕ
private abbrev B := W ℕ

local instance : IsCompletelyMetrizableSpace B := (isGδ_W ℕ).isCompletelyMetrizableSpace
local instance : RigidSpace A := rigidSpace_H ℕ
local instance : RigidSpace B := rigidSpace_W ℕ
local instance : PunctiformSpace A := biconnected_t2_punctiform
local instance : PunctiformSpace B := totallyDisconnected_punctiform

private theorem not_td : ¬TotallyDisconnectedSpace A := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne A
  exact hxy (isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y))

private theorem nowhere : NowhereLocallyCompactSpace A := by
  by_contra h
  exact not_subsingleton A (connected_t2_punctiform_not_nowhereLocallyCompact_subsingleton h)

private theorem rigid_product : RigidSpace (A × B) := by
  constructor
  intro e
  have hc : ∀ {f : A → B}, Continuous f → ∀ x y, f x = f y :=
    fun hf x y ↦ (isPreconnected_range hf).subsingleton (mem_range_self x) (mem_range_self y)
  obtain ⟨g, rfl⟩ := HomeoGroups.ProductAction.onlySecond hc e
  rw [RigidSpace.out g]
  rfl

/-- TBE-OP-11607. The connected fibres cannot all meet a countable set. -/
public theorem punctiform_product : FrontierMined.PolishObstructionRowMUA11607 := by
  have : BaireSpace B := inferInstance
  have h : ¬ HasIsolatedPoint B :=
    fun _ ↦ hasIsolatedPoint_not_nowhereLocallyCompact (nowhereLocallyCompact_W ℕ)
  exact ⟨A × B, inferInstance, inferInstance, inferInstance, prod_punctiform,
    prod_not_hasCountableDispersionSet_of_not_td_baire_noIsolatedPoint not_td h, rigid_product⟩

/-- TBE-OP-11631. The connected summand is distinguished by its nontrivial component. -/
public theorem punctiform_sum : FrontierMined.PolishObstructionRowMUA11631 := by
  have hb : DimAtMostOneSpace B := (dimAtMostOneSpace_W_iff ℕ).mpr
    zeroDimensional_lindelof_dimAtMostOne
  exact ⟨A ⊕ B, inferInstance, inferInstance, inferInstance, not_preconnectedSpace_sum,
    fun h ↦ not_td (totallyDisconnectedSpace_sum_iff.mp h).1,
    sum_punctiform_iff.mpr ⟨inferInstance, inferInstance⟩,
    sum_nowhereLocallyCompact_iff.mpr ⟨nowhere, nowhereLocallyCompact_W ℕ⟩,
    sum_rigid_iff_of_connected_nontrivial_totallyDisconnected.mpr ⟨inferInstance, inferInstance⟩,
    sum_dimAtMostOne_iff.mpr ⟨dimAtMostOneSpace_H ℕ, hb⟩⟩

end TopologyByExample.OpenProblems.Resolved.RigidRailwayProductAndSum
