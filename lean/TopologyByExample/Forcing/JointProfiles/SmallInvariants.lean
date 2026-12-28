/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.BoundedLocalization.Internal
public import TopologyByExample.Forcing.LindelofCones.SlalomIn
public import TopologyByExample.Forcing.ProperIteration.Frame
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.JointProfiles.NoPartition
import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.JointProfiles.SouslinFree

/-!
# Slaloms in the models with small invariants

In the models with `𝔡 = non(ℳ) = ℵ₁`, all functions from `ω` to `ω` are captured by slaloms of the
ground model, which satisfies the continuum hypothesis. So the slalom property and bounded
localisation by `ℵ₁` slaloms hold in these models. The last step, which forces with a Souslin tree
or collapses the power set of `ω₁`, preserves both. We realise each profile together with
`𝔠 = ℵ₂` and both statements, with and without partitions of the Cantor space into `ℵ₁` closed
sets and with and without uncountable `Q`-sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration PartitionForcing PartitionForcing.Different PartitionPromise

/-- If a proper iteration over a model of the continuum hypothesis has the slalom property over it,
then the slalom property and bounded localisation hold in the extension. -/
theorem ProperIteration.AllPic.principles_of_slalom {M : CTM.{u}}
    {S : CSIterSpec M (aleph2In M.carrier)} (hS : AllPic S) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (h : Slalom M.carrier (M.extend _ hG).carrier) :
    SlalomPropertyIn (M.extend _ hG).carrier ∧ BoundedLocalizationIn (M.extend _ hG).carrier :=
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 := ProperIteration.iter_aleph1 hS.proper (ZFSet.mem_insert _ _) hG
  ⟨h.slalomPropertyIn hsub hCH h1, h.boundedLocalizationIn hsub hCH h1⟩

namespace UniverseProfile

/-- The slalom property and bounded localisation with small invariants, a Souslin tree and no
partition of the Cantor space into `ℵ₁` closed sets. -/
theorem exists_noPartition_tree_slalom (power : Bool) : ∃ N : CTM.{u},
    (withTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hs, hc, hN, h⟩ := exists_noPartition_tree.{u} power
  obtain ⟨hSP, hBL⟩ := AllPic.principles_of_slalom
    (supplies_promise_isPicIn M aleph2In_mem isOrdinal_aleph2In).stage hM.ch hG hs
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.slalomPropertyIn hSP, hN.boundedLocalizationIn hBL⟩

/-- The slalom property and bounded localisation with small invariants, no Souslin trees and no
partition of the Cantor space into `ℵ₁` closed sets. -/
theorem exists_noPartition_noTree_slalom (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hs, hc, hN, h⟩ := exists_noPartition_noTree.{u} power
  obtain ⟨hSP, hBL⟩ := AllPic.principles_of_slalom
    (allPic_souslinFree (supplies_promise_isPicIn M _ _)) hM.ch hG hs
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.slalomPropertyIn hSP, hN.boundedLocalizationIn hBL⟩

/-- The slalom property and bounded localisation with small invariants, an uncountable `Q`-set and
no partition of the Cantor space into `ℵ₁` closed sets. The argument says whether there are no
Souslin trees. -/
theorem exists_qSet_noPartition_slalom (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false false false false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier := by
  obtain ⟨M, D, b, hb, T, G, hG, hM, -, hT, -, hs, hc, h⟩ := exists_qSet_noPartition.{u} sh
  exact ⟨_, h, hc, (hT.allPic D hb).principles_of_slalom hM.ch hG hs⟩

/-- The slalom property and bounded localisation with small invariants, an uncountable `Q`-set and
a partition of the Cantor space into `ℵ₁` closed sets. The argument says whether there are no
Souslin trees. -/
theorem exists_qSet_partition_slalom (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false false false false false true sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier := by
  obtain ⟨M, D, b, hb, T, G, hG, hM, -, hT, -, hs, hc, h⟩ := exists_qSet_partition.{u} sh
  exact ⟨_, h, hc, (PartitionQSet.allPic_withCodes D hb hT).principles_of_slalom hM.ch hG hs⟩

/-- The profile `realised_noPartition` with the slalom property and bounded localisation. -/
theorem realised_noPartition_slalom : ∃ N : CTM.{u},
    (withTree false true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier :=
  exists_noPartition_tree_slalom false

/-- The profile `realised_noPartition_power` with the slalom property and bounded localisation. -/
theorem realised_noPartition_power_slalom : ∃ N : CTM.{u},
    (withTree true true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier :=
  exists_noPartition_tree_slalom true

/-- The profile `realised_noPartition_noTree` with the slalom property and bounded localisation. -/
theorem realised_noPartition_noTree_slalom : ∃ N : CTM.{u},
    (withoutTree false true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier :=
  exists_noPartition_noTree_slalom false

/-- The profile `realised_noPartition_noTree_power` with the slalom property and bounded
localisation. -/
theorem realised_noPartition_noTree_power_slalom : ∃ N : CTM.{u},
    (withoutTree true true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier :=
  exists_noPartition_noTree_slalom true

/-- The profile `realised_qSet_noPartition` with the slalom property and bounded
localisation. -/
theorem realised_qSet_noPartition_slalom : ∃ N : CTM.{u},
    (withQSet true false false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier :=
  exists_qSet_noPartition_slalom false

/-- The profile `realised_qSet_noPartition_noSouslin` with the slalom property and bounded
localisation. -/
theorem realised_qSet_noPartition_noSouslin_slalom : ∃ N : CTM.{u},
    (withQSet true false false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier :=
  exists_qSet_noPartition_slalom true

/-- The profile `realised_qSet_partition` with the slalom property and bounded
localisation. -/
theorem realised_qSet_partition_slalom : ∃ N : CTM.{u},
    (withQSet true false false false false false true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier :=
  exists_qSet_partition_slalom false

/-- The profile `realised_qSet_partition_noSouslin` with the slalom property and bounded
localisation. -/
theorem realised_qSet_partition_noSouslin_slalom : ∃ N : CTM.{u},
    (withQSet true false false false false false true true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier :=
  exists_qSet_partition_slalom true

assert_standard_axioms realised_noPartition_slalom
assert_standard_axioms realised_noPartition_power_slalom
assert_standard_axioms realised_noPartition_noTree_slalom
assert_standard_axioms realised_noPartition_noTree_power_slalom
assert_standard_axioms realised_qSet_noPartition_slalom
assert_standard_axioms realised_qSet_noPartition_noSouslin_slalom
assert_standard_axioms realised_qSet_partition_slalom
assert_standard_axioms realised_qSet_partition_noSouslin_slalom

end UniverseProfile

end TopologyByExample.Forcing
