/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidPunctured
public import TopologyByExample.Spaces.RigidCountableBouquet
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Spaces.RigidLocal
import all TopologyByExample.Theorems.RigidRetraction
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.GoodManifoldPairs
import TopologyByExample.Theorems.CWMonotoneNormal
import Mathlib.Tactic.TypeStar

/-!
# Contractible neighbourhoods after attaching finite chains

The inverse image of each subset under collapse is homotopy equivalent
to that subset. This lifts an open contractible neighbourhood basis at
the original points. At the nodes the upward tails contract to their
least elements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace RigidRetraction

open Space

variable {X : Type*} [TopologicalSpace X] [Nonempty X] [SeparableSpace X]

private noncomputable def preimageEquiv (S : Set X) :
    ContinuousMap.HomotopyEquiv ↥(retract ⁻¹' S) S where
  toFun := ⟨fun z ↦ ⟨retract z.val, z.property⟩,
    (continuous_retract.comp continuous_subtypeVal).subtype_mk _⟩
  invFun := ⟨fun x ↦ ⟨includeBase x.val, x.property⟩,
    (continuous_includeBase.comp continuous_subtypeVal).subtype_mk _⟩
  left_inv := .symm <| SpecializationContractions.homotopic_of_specializes fun z ↦
    (subtype_specializes_iff _ _).mpr (specializes_retract z.val)
  right_inv := .refl _

/-- The extension by finite chains preserves a basis of open contractible sets. -/
theorem localContractible (h : LocalHomotopy.LocalContractible X) :
    LocalHomotopy.LocalContractible (Space X) := by
  intro z U hu
  obtain ⟨V, hvu, hv, hz⟩ := mem_nhds_iff.mp hu
  cases z with
  | base x =>
    obtain ⟨S, hs, ho, hsv, hc⟩ := h x _ (hv.1.mem_nhds hz)
    refine ⟨retract ⁻¹' S, continuous_retract.continuousAt.preimage_mem_nhds hs,
      ho.preimage continuous_retract, ?_, (preimageEquiv S).contractibleSpace_iff.mpr hc⟩
    exact fun a ha ↦ hvu ((specializes_retract a).mem_open hv (hsv ha))
  | node n i =>
    have hi : node n i ∈ (node n : Fin (n + 1) → Space X) '' Ici i :=
      ⟨i, mem_Ici.mpr le_rfl, rfl⟩
    refine ⟨_, (open_tail n i).mem_nhds hi, open_tail n i,
      fun _ h ↦ hvu ((specializes_node.mpr h).mem_open hv hz), ?_⟩
    exact SpecializationContractions.contractible_of_extremum ⟨_, hi⟩
      (.inl fun y ↦ (subtype_specializes_iff _ _).mpr (specializes_node.mpr y.property))

end RigidRetraction

/-- Contractible coordinate neighbourhoods of the punctured plane lift to its rigid extension. -/
theorem RigidPunctured.localContractible :
    LocalHomotopy.LocalContractible RigidPunctured.Space := by
  have h := LocalModels.dimension IntegerPuncturedPlane.manifold
  exact RigidRetraction.localContractible
    (LocalModels.localContractible_of_half (LocalModels.half_fixed_of_fixed h).variable)

/-- The CW structure of the bouquet gives a contractible open neighbourhood basis
in its rigid extension. -/
theorem RigidCountableBouquet.localContractible :
    LocalHomotopy.LocalContractible RigidCountableBouquet.Space := by
  have := CountableBouquet.cwComplexSpace
  exact RigidRetraction.localContractible CWOpenContraction.locallyContractible

end TopologyByExample
