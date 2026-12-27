/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoHomotopy
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.LeafBundle026

/-!
# Path connectedness and contractibility in Toronto spaces

Infinite path connected Toronto spaces are hyperconnected and locally
path connected, including the two orientations of a well-order. At
cardinality ℵ₁ they are contractible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.TorontoSpace

variable {X : Type*} [TopologicalSpace X] [TorontoSpace X]

/-- A nonconstant path suffices for path connectedness in any infinite
Toronto space. -/
theorem pathPreconnected_of_not_totally (hi : ¬Finite X)
    (h : ¬TotallyPathDisconnectedSpace X) : PathPreconnectedSpace X := by
  have := not_finite_iff_infinite.mp hi
  have := (pathConnected_or_totallyPathDisconnected (X := X)).resolve_right h
  infer_instance

/-- An infinite Toronto space failing T₁ is contractible. -/
theorem contractible_of_infinite_not_t1 (hi : ¬Finite X) (h : ¬T1Space X) :
    ContractibleSpace X := by
  have := not_finite_iff_infinite.mp hi
  exact contractible_of_not_t1 h

/-- Toronto spaces of cardinality ℵ₁ are semilocally simply connected. -/
theorem semiSimple_of_aleph_one (h : #X = ℵ₁) : LocalHomotopy.SemiSimple X :=
  semiSimple_of_le_aleph_one h.le

variable [PathPreconnectedSpace X]

/-- Every infinite path connected Toronto space is hyperconnected. -/
theorem hyperconnected_of_pathPreconnected (hi : ¬Finite X) : PreirreducibleSpace X := by
  have := not_finite_iff_infinite.mp hi
  have := PathPreconnectedSpace.pathConnectedSpace (X := X)
  by_cases ht : T1Space X
  · exact preirreducible_of_pathConnected
  have := hereditarilyConnected_of_not_t1 ht hi
  infer_instance

/-- Every path connected Toronto space is locally path connected. -/
theorem locallyPathConnected_of_pathPreconnected :
    LocallyPathConnectedSpace X := by
  rcases finite_or_infinite X with hf | hi
  · exact LocalHomotopy.local_of_one (LocalHomotopy.one_of_simple
      (LocalHomotopy.simple_of_local LocalHomotopy.local_of_alexandrov))
  have := PathPreconnectedSpace.pathConnectedSpace (X := X)
  by_cases ht : T1Space X
  · exact locallyPathConnected_of_pathConnected
  have := hereditarilyConnected_of_not_t1 ht (not_finite_iff_infinite.mpr hi)
  infer_instance

/-- In a path connected Toronto space, semilocal simple connectivity
implies local simple connectivity. -/
theorem localSimple_of_pathPreconnected_semiSimple
    (h : LocalHomotopy.SemiSimple X) : LocalHomotopy.LocalSimple X := by
  rcases finite_or_infinite X with hf | hi
  · exact LocalHomotopy.simple_of_local LocalHomotopy.local_of_alexandrov
  have := PathPreconnectedSpace.pathConnectedSpace (X := X)
  exact localSimple_of_semiSimple h

/-- Every path connected Toronto space of cardinality ℵ₁ contracts. -/
theorem contractible_of_aleph_one (h : #X = ℵ₁) : ContractibleSpace X := by
  have : Infinite X := aleph0_le_mk_iff.mp (aleph0_lt_aleph_one.le.trans h.ge)
  have := PathPreconnectedSpace.pathConnectedSpace (X := X)
  exact contractible_of_small h.le

end TopologyByExample.TorontoSpace
