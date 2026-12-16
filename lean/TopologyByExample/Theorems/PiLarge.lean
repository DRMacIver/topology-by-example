/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
public import Mathlib.Topology.DiscreteSubset

/-!
# Discrete and indiscrete spaces of cardinality at least continuum

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Cardinal Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Take the other factor in the indiscrete product theorem to be a singleton. -/
theorem locallyInjectivelyPathConnectedSpace_of_large_indiscrete [IndiscreteTopology X]
    (h : ¬ #X < 𝔠) :
    LocallyInjectivelyPathConnectedSpace X :=
  (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (Homeomorph.prodUnique X Unit)).mp
    (locallyInjectivelyPathConnectedSpace_indiscrete_prod_of_not_small h)

/-- The whole space witnesses the required size. -/
theorem closedDiscreteContinuum_of_large_discrete [DiscreteTopology X] (h : ¬ #X < 𝔠) :
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  ⟨Set.univ, isClosed_univ, isDiscrete_univ_iff.mpr inferInstance, by
    rw [mk_univ]
    exact le_of_not_gt h⟩

end TopologyByExample
