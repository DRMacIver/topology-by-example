/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorFan
public import TopologyByExample.Theorems.CylinderFixedPoints
import TopologyByExample.Theorems.SparseTwin007

/-!
# The cone over an arbitrary Cantor cube

Giving the cone its mapping cylinder presentation reduces the
fixed point property and contractibility to the one point space.
For an infinite cube the pole is the only point with a connected
neighbourhood basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CantorFan

variable (J : Type)

/-- Interval first, followed by the label of the generating segment. -/
noncomputable def coneMap (p : I × (J → Bool)) : Space J false :=
  join J false (p.2, p.1)

/-- The cone is a mapping cylinder, with only the bottom collapsed. -/
theorem isMappingCylinder : IsMappingCylinder (coneMap J) := by
  refine ⟨(quotient J false).comp (Homeomorph.prodComm I (J → Bool)).isQuotientMap, ?_⟩
  rintro ⟨t, s⟩ ⟨u, r⟩ ht he
  have hu : t = u := congrArg (height J false) he
  subst u
  have hw : width false t ≠ 0 := by simpa [width_zero] using ht
  exact Prod.ext rfl (slice_injective J false hw he)

/-- The base is the pole at zero. -/
theorem cylinderBase_coneMap : cylinderBase (coneMap J) = {axis J false 0} := by
  ext x
  constructor
  · rintro ⟨s, rfl⟩
    exact collapse J false s (fun _ ↦ false) ((width_zero _ _).mpr (Or.inl rfl))
  · rintro (rfl : x = _)
    exact ⟨fun _ ↦ false, rfl⟩

/-- The cone is contractible at every weight. -/
theorem cone_contractibleSpace : ContractibleSpace (Space J false) := by
  rw [(isMappingCylinder J).contractibleSpace_iff, cylinderBase_coneMap]
  infer_instance

/-- Every continuous self-map of the cone has a fixed point. -/
theorem cone_fixedPointProperty : FixedPointProperty (Space J false) := by
  rw [(isMappingCylinder J).fixedPointProperty_iff, cylinderBase_coneMap]
  exact ⟨fun _ _ ↦ ⟨⟨_, rfl⟩, Subsingleton.elim _ _⟩⟩

/-- For infinitely many coordinates local connectedness holds
exactly at the pole. -/
theorem cone_hasConnectedBasisAt_iff [Infinite J] (x : Space J false) :
    HasConnectedBasisAt x ↔ x = axis J false 0 := by
  have : PerfectSpace (J → Bool) := perfectSpace_pi_of_infinite
  have : LocallyConnectedSpace (cylinderBase (coneMap J)) := by
    rw [cylinderBase_coneMap]
    infer_instance
  rw [(isMappingCylinder J).hasConnectedBasisAt_iff, cylinderBase_coneMap, mem_singleton_iff]

end TopologyByExample.CantorFan
