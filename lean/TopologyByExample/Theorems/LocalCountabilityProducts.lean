/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableNetworkProducts
public import TopologyByExample.Theorems.LocalCountabilityMaps
public import TopologyByExample.Cardinals.MixedCoverProducts
public import TopologyByExample.Operators.SeparableProduct
import Mathlib.Tactic.TypeStar

/-!
# Local bases, networks and covers of products

Take products of the chosen neighbourhoods. For reflection use the
open projections, or the coordinate sections in the case of k-networks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open Cardinals CompactTests

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The product of a Lindelöf and a σ-compact space is Lindelöf. -/
theorem lindelofSpace_prod_sigmaCompact [LindelofSpace X] [SigmaCompactSpace Y] :
    LindelofSpace (X × Y) := by
  apply lindelofDegree_eq_aleph0_iff.mp
  refine le_antisymm ((lindelofDegree_prod_le_compactCoveringNumber X Y).trans
    (max_le ?_ ?_)) (aleph0_le_lindelofDegree _)
  · exact (lindelofDegree_eq_aleph0_iff.mpr inferInstance).le
  · exact (compactCoveringNumber_eq_aleph0_iff.mpr inferInstance).le

/-- Products preserve local second countability. -/
theorem LocallySecondCountableSpace.prod
    [h : LocallySecondCountableSpace X] [k : LocallySecondCountableSpace Y] :
    LocallySecondCountableSpace (X × Y) :=
  HasNeighbourhoods.prod h k fun S T _ _ ↦
    (Homeomorph.secondCountableTopology_iff (Homeomorph.Set.prod S T)).mpr inferInstance

/-- A nonempty second factor gives reflection of local second countability. -/
theorem LocallySecondCountableSpace.of_prod_left [Nonempty Y]
    [LocallySecondCountableSpace (X × Y)] : LocallySecondCountableSpace X :=
  image (f := (Prod.fst : X × Y → X)) continuous_fst isOpenMap_fst Prod.fst_surjective

/-- Products of regular spaces preserve local countable k-networks. -/
theorem LocallyCountableKNetwork.prod [RegularSpace X] [RegularSpace Y]
    [h : LocallyCountableKNetwork X] [k : LocallyCountableKNetwork Y] :
    LocallyCountableKNetwork (X × Y) :=
  HasNeighbourhoods.prod h k fun S T _ _ ↦
    (CountableKNetwork.invariant (Homeomorph.Set.prod S T)).mpr CountableKNetwork.prod

/-- A nonempty second factor gives reflection of local countable k-networks. -/
theorem LocallyCountableKNetwork.of_prod_left [Nonempty Y]
    [LocallyCountableKNetwork (X × Y)] : LocallyCountableKNetwork X :=
  of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y))

/-- Products preserve local countable networks. -/
theorem LocallyCountableNetwork.prod
    [h : LocallyCountableNetwork X] [k : LocallyCountableNetwork Y] :
    LocallyCountableNetwork (X × Y) :=
  HasNeighbourhoods.prod h k fun S T _ _ ↦
    (CountableNetwork.invariant (Homeomorph.Set.prod S T)).mpr CountableNetwork.prod

/-- A nonempty second factor gives reflection of local countable networks. -/
theorem LocallyCountableNetwork.of_prod_left [Nonempty Y]
    [LocallyCountableNetwork (X × Y)] : LocallyCountableNetwork X :=
  image (f := (Prod.fst : X × Y → X)) continuous_fst isOpenMap_fst Prod.fst_surjective

/-- Products preserve local separability. -/
theorem LocallySeparableSpace.prod
    [h : LocallySeparableSpace X] [k : LocallySeparableSpace Y] :
    LocallySeparableSpace (X × Y) :=
  HasNeighbourhoods.prod h k fun S T _ _ ↦
    (Homeomorph.separableSpace_iff (Homeomorph.Set.prod S T)).mpr inferInstance

/-- A nonempty second factor gives reflection of local separability. -/
theorem LocallySeparableSpace.of_prod_left [Nonempty Y]
    [LocallySeparableSpace (X × Y)] : LocallySeparableSpace X :=
  image (f := (Prod.fst : X × Y → X)) continuous_fst isOpenMap_fst Prod.fst_surjective

/-- Multiply a neighbourhood satisfying the countable chain condition by a separable one. -/
theorem LocallyCCCSpace.prod
    [h : LocallyCCCSpace X] [k : LocallySeparableSpace Y] :
    LocallyCCCSpace (X × Y) :=
  HasNeighbourhoods.prod h k fun S T hc _ ↦
    (Homeomorph.countableChainCondition_iff (Homeomorph.Set.prod S T)).mpr
      (ccc_prod_of_separable_right hc)

/-- A nonempty second factor gives reflection of the local countable chain condition. -/
theorem LocallyCCCSpace.of_prod_left [Nonempty Y]
    [LocallyCCCSpace (X × Y)] : LocallyCCCSpace X :=
  image (f := (Prod.fst : X × Y → X)) continuous_fst isOpenMap_fst Prod.fst_surjective

/-- A Lindelöf neighbourhood times a σ-compact one is Lindelöf. -/
theorem LocallyLindelofSpace.prod
    [h : LocallyLindelofSpace X] [k : LocallySigmaCompactSpace Y] :
    LocallyLindelofSpace (X × Y) :=
  HasNeighbourhoods.prod h k fun S T hl hs ↦ by
    have := isLindelof_iff_lindelofSpace.mp hl
    have := isSigmaCompact_iff_sigmaCompactSpace.mp hs
    exact isLindelof_iff_lindelofSpace.mpr
      ((Homeomorph.lindelofSpace_iff (Homeomorph.Set.prod S T)).mpr lindelofSpace_prod_sigmaCompact)

/-- A nonempty second factor gives reflection of local Lindelöfness. -/
theorem LocallyLindelofSpace.of_prod_left [Nonempty Y]
    [LocallyLindelofSpace (X × Y)] : LocallyLindelofSpace X :=
  image (f := (Prod.fst : X × Y → X)) continuous_fst isOpenMap_fst Prod.fst_surjective

/-- Products preserve local σ-compactness. -/
theorem LocallySigmaCompactSpace.prod
    [h : LocallySigmaCompactSpace X] [k : LocallySigmaCompactSpace Y] :
    LocallySigmaCompactSpace (X × Y) :=
  HasNeighbourhoods.prod h k fun S T ha hb ↦ by
    have := isSigmaCompact_iff_sigmaCompactSpace.mp ha
    have := isSigmaCompact_iff_sigmaCompactSpace.mp hb
    exact isSigmaCompact_iff_sigmaCompactSpace.mpr
      ((Homeomorph.sigmaCompactSpace_iff (Homeomorph.Set.prod S T)).mpr inferInstance)

/-- A nonempty second factor gives reflection of local σ-compactness. -/
theorem LocallySigmaCompactSpace.of_prod_left [Nonempty Y]
    [LocallySigmaCompactSpace (X × Y)] : LocallySigmaCompactSpace X :=
  image (f := (Prod.fst : X × Y → X)) continuous_fst isOpenMap_fst Prod.fst_surjective

/-- Products of k₁-Hausdorff spaces preserve local countable k-networks. -/
theorem LocallyCountableKNetwork.prod_of_k1 [KOneHausdorff X] [KOneHausdorff Y]
    [h : LocallyCountableKNetwork X] [k : LocallyCountableKNetwork Y] :
    LocallyCountableKNetwork (X × Y) :=
  HasNeighbourhoods.prod h k fun S T _ _ ↦ by
    have := KOneHausdorff.of_embedding (f := (Subtype.val : S → X)) IsEmbedding.subtypeVal
    have := KOneHausdorff.of_embedding (f := (Subtype.val : T → Y)) IsEmbedding.subtypeVal
    exact (CountableKNetwork.invariant (Homeomorph.Set.prod S T)).mpr CountableKNetwork.prod_of_k1

end TopologyByExample
