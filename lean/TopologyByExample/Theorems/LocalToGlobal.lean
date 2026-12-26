/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LocalKNetworks
public import TopologyByExample.Cardinals.TinyBundle004
import Mathlib.Tactic.TypeStar

/-!
# From local countability to global countability

The countable cases of the local degree inequalities. Density and cellularity
use only a dense union. The other properties require a subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open Cardinals

variable {X : Type*} [TopologicalSpace X]

/-- A weakly Lindelöf locally separable space is separable. -/
theorem LocallySeparableSpace.separable [LocallySeparableSpace X] [WeaklyLindelofSpace X] :
    SeparableSpace X :=
  density_eq_aleph0_iff.mp (le_antisymm ((density_le_weakLindelofDegree X).trans_eq
    (weakLindelofDegree_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_density X))

/-- In weakly Lindelöf spaces the countable chain condition is local. -/
theorem LocallyCCCSpace.ccc [LocallyCCCSpace X] [WeaklyLindelofSpace X] :
    HasCountableChainCondition X :=
  cellularity_eq_aleph0_iff.mp (le_antisymm ((cellularity_le_weakLindelofDegree X).trans_eq
    (weakLindelofDegree_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_cellularity X))

/-- In Lindelöf spaces second countability is local. -/
theorem LocallySecondCountableSpace.secondCountable [LocallySecondCountableSpace X]
    [LindelofSpace X] : SecondCountableTopology X :=
  weight_eq_aleph0_iff.mp (le_antisymm ((weight_le_of_locallySecondCountable X).trans_eq
    (lindelofDegree_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_weight X))

/-- Countable networks on countably many neighbourhoods give a countable network. -/
theorem LocallyCountableNetwork.countableNetwork [LocallyCountableNetwork X]
    [LindelofSpace X] : CountableNetwork X :=
  networkWeight_eq_aleph0_iff.mp (le_antisymm
    ((networkWeight_le_of_locallyCountableNetwork X).trans_eq
      (lindelofDegree_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_networkWeight X))

/-- Countable k-networks patch together in regular Lindelöf spaces. -/
theorem LocallyCountableKNetwork.of_regular [LocallyCountableKNetwork X]
    [LindelofSpace X] [RegularSpace X] : CountableKNetwork X :=
  kNetworkWeight_eq_aleph0_iff.mp (le_antisymm
    ((kNetworkWeight_le_of_locallyCountableKNetwork X).trans_eq
      (lindelofDegree_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_kNetworkWeight X))

/-- A Lindelöf space with Hausdorff compact subspaces also admits this patching. -/
theorem LocallyCountableKNetwork.of_k1 [LocallyCountableKNetwork X]
    [LindelofSpace X] [CompactTests.KOneHausdorff X] : CountableKNetwork X :=
  kNetworkWeight_eq_aleph0_iff.mp (le_antisymm
    ((kNetworkWeight_le_of_k1_locallyCountableKNetwork X).trans_eq
      (lindelofDegree_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_kNetworkWeight X))

/-- Countable k-networks patch together in Hausdorff Lindelöf spaces. -/
theorem LocallyCountableKNetwork.of_t2 [LocallyCountableKNetwork X]
    [LindelofSpace X] [T2Space X] : CountableKNetwork X :=
  kNetworkWeight_eq_aleph0_iff.mp (le_antisymm
    ((kNetworkWeight_le_of_t2_locallyCountableKNetwork X).trans_eq
      (lindelofDegree_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_kNetworkWeight X))

/-- Lindelöf spaces with σ-compact neighbourhoods are σ-compact. -/
theorem LocallySigmaCompactSpace.sigmaCompact [LocallySigmaCompactSpace X]
    [LindelofSpace X] : SigmaCompactSpace X :=
  compactCoveringNumber_eq_aleph0_iff.mp (le_antisymm
    ((compactCoveringNumber_le_of_locallySigmaCompact X).trans_eq
      (lindelofDegree_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_compactCoveringNumber X))

end TopologyByExample
