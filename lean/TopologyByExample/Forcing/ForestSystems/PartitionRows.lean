/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.ForestModel
public import TopologyByExample.Forcing.ForestSystems.PartitionDefinable
public import TopologyByExample.Forcing.ForestSystems.PartitionFusing
public import TopologyByExample.Forcing.ForestSystems.ForestIterand
public import TopologyByExample.Forcing.PartitionQSet.Partition
public import TopologyByExample.Forcing.PartitionTight.TotallyProper
public import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.ProperIteration.Guarded

/-!
# A compact L-space with ladder uniformisation and a closed partition

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p q h E F a b x y : ZFSet.{u}} {j : ℕ}

open ProperIteration ProperPreservation RowHitting UniverseProfile LadderPoset
  PartitionForcing PartitionForcing.Different PartitionPromise Approximation

variable {M : CTM.{u}} {L : ZFSet.{u}} {F : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}}

/-- The order on the forest has fusion if the forest is nonempty.
For the empty forest the forcing has only one condition. -/
theorem forest_preservesLines (N : CTM.{u}) (C Ω B X : ZFSet.{u}) :
    PartitionTight.PreservesLines N.carrier (forestPoset N.carrier) C Ω B X := by
  by_cases hn : ∃ x, x ∈ forestNodes N.carrier
  · have ht := isThinTree_forest (V := N.carrier)
    obtain ⟨K, I, h⟩ := exists_fusing_sysPoset ht hn (partitionFusionOrder_mem ht.mem ht.rel_mem)
      (mem_partitionFusionOrder ht.mem ht.rel_mem)
    exact PartitionTight.preservesLines_of_fusing_orders h fun θ U A hP hl _ ↦
      partitionFusionOrder_forest_mem_model A.model hP hl
  · exact PartitionTight.preservesLines_of_totallyProper
      (totallyProper_of_subsingleton (Q := forestPoset N.carrier) fun p hp q hq ↦
        (forest_single hn p hp).trans (forest_single hn q hq).symm)

/-- At the limit stages wide trees take the place of promises. A single family
of lines from the ground model then witnesses a partition in the final model. -/
theorem forestMix_partition
    (D : System M.carrier E L) (hCH : CHIn M.carrier) (hf : SuppliesForest F)
    (ha : CHStages (forestMix D (wideAt M) (wideAt M) F))
    (hg : IsGeneric (csIterPoset M (forestMix D (wideAt M) (wideAt M) F)
      (ZFSet.mem_insert _ _)) G) :
    ClosedPartitionIn (M.extend _ hg).carrier := by
  obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨Y, hY, hYJ⟩ := h.withParam (nodeCode_mem M)
  let Φ (N : CTM.{u}) (Q : ForcingPoset N.carrier) :=
    PartitionTight.PreservesLines N.carrier Q C (PartitionTight.Index M.carrier) B Y
  have hw : Supplies (wideAt M) Φ := PartitionTight.supplies_wide_preservesLines M _ _ hYJ
  refine hY.closedPartitionIn ha.proper (fun γ hγ K hK ↦ ?_) hg
  refine alternate_stage (Φ := fun N Q ↦ aleph1In N.carrier = aleph1In M.carrier → Φ N Q)
    ((supplies_limitMix hw hw).mono fun _ _ h _ ↦ h)
    (supplies_limitSuccMix ((D.supplies_totallyProper _ _).mono fun _ _ h _ ↦
      PartitionTight.preservesLines_of_totallyProper h)
      (hf.mono fun N Q h h1 ↦ ?_)) hγ hK (iter_aleph1 ha.proper (ZFSet.mem_insert_of_mem _ hγ) hK)
  rw [h.2 h1]
  exact forest_preservesLines N _ _ _ _

assert_standard_axioms forestMix_partition

end TopologyByExample.Forcing.CompactLSpaces

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel TopologyByExample.Forcing.CompactLSpaces PartitionPromise Approximation
  PartitionForcing.Different RowHitting

/-- At both sizes of the power of the first uncountable cardinal, there is a model
without Souslin trees, with a partition of Cantor space into `ℵ₁` nonempty closed sets,
ladder uniformisation and a compact L-space. -/
theorem realised_partition_uniformity_noTree_compactLSpace (power : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power false true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      CompactLSpaceIn N.carrier := by
  obtain ⟨M, hM, S, h, hs, -⟩ := exists_powerBase_groundNodes.{u}
  have hf := ForestIterand.supplies_forestPoset (M := M) aleph2In_mem isOrdinal_aleph2In
  exact exists_forestMix_model hM.isGround h hs hf
    (supplies_wide_isPicIn M _ _)
    ((supplies_wide_makesMeagre M _ _).mono fun _ _ ↦ addsReal_of_makesMeagre)
    (supplies_wide_givesBounding M _ _) (supplies_wide_keepsTight _ _) true
    (fun D ha _ hg ↦ iff_of_true rfl (forestMix_partition D hM.isGround.ch hf ha hg)) power

assert_standard_axioms realised_partition_uniformity_noTree_compactLSpace

end TopologyByExample.Forcing.UniverseProfile
