/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Interleave
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.FreePoints.SmallPromise
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionTight.Chains
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.UnseparatedSteps.Iterate

/-!
# Compact points for bounding forcings

Forcing with promises prevents a partition of Cantor space into ℵ₁
closed sets. Interleaving wide trees makes the old reals meagre. With
wide trees alone there is such a partition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect ProperPreservation
open PartitionForcing PartitionForcing.Different PartitionPromise UniverseProfile

variable {M : CTM.{u}} {b d : ZFSet.{u}} {B : FarRelationRows.Book M}
  {hb : b ∈ M.carrier} {R : CSIterSpec M (aleph2In M.carrier)}

private theorem promise_rows :
    Supplies (fewSpec M) fun N Q ↦ IndexedRows.RowPreserving N.carrier Q :=
  supplies_fewSpec ((supplies_promise_finitelyDecisive M _ _).mono fun _ _ h ↦
    IndexedRows.rowPreserving_of_meetsTraces (meetsTraces_of_finitelyDecisive h))

private theorem promise_chains : PreservesChains d (fewSpec M) :=
  ⟨supplies_fewSpec (supplies_promise_isPicIn M _ _), smallNames_fewSpec M,
    promise_rows.mono fun _ _ h ↦ h.chains⟩

private theorem wide_chains : PreservesChains (ZFSet.pair PartitionTight.primSet (nodeCode M))
    (wideSpec M aleph2In_mem isOrdinal_aleph2In) :=
  ⟨supplies_wide_isPicIn M _ _, .of_forall (BoundedQSet.isBackdrop_wide M).small,
    PartitionTight.supplies_wide_chainPreserving M _ _⟩

/-- With promises at task stages and any bounding extra iterand,
`𝔡 = ℵ₁` and no partition into `ℵ₁` closed pieces exists. -/
private theorem promise_values (hB : IsPointBook M b) (hCH : CHIn M.carrier)
    (hAll : AllPic (interleave B hb (fewSpec M) R)) (hR : Supplies R GivesBounding)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (interleave B hb (fewSpec M) R)) G) {n : Bool}
    (hn : n ↔ ¬ MeagreUniformityEqAleph1In (finalModel hG).carrier) :
    InvariantValues (finalModel hG).carrier true false false false n false false := by
  have hbound := supplies_interleave (B := B) (hb := hb)
    (supplies_fewSpec (supplies_promise_givesBounding M _ _)) hR
    (fun _ _ ↦ givesBounding_of_totallyProper)
  have hE : PromiseStages (interleave B hb (fewSpec M) R) (BoundedQSet.tasks M b) :=
    .of_eq (supplies_fewSpec (supplies_promise M _ _)) (BoundedQSet.tasks_mem hb)
      hB.cofinal_tasks fun _ h ↦ .mix_left _ h
  have hdom := bounding_iteration hAll.proper hbound.stage _ (ZFSet.mem_insert _ _) G hG
  exact .of_dominating
    (hdom.dominatingNumberEqAleph1In (subset_genericExtension _ hG.one_mem) hCH
        (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG))
    hn (iff_of_false Bool.false_ne_true
      (BoundedQSet.not_closedPartitionIn_of_avoiding (hE.avoiding hCH hAll hG)))

/-- Forcing with promises and `𝔡 = non(ℳ) = ℵ₁`. -/
theorem exists_promise_points : ∃ N : CTM.{u},
    (withoutTree false true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧
        SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
          UnseparatedStepsIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨B⟩, hb, hB⟩ := exists_pointGround.{u}
  let S := interleave B hb (fewSpec M) (fewSpec M)
  obtain ⟨G, hG, _⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have hCH := gchIn_implies_chIn hGCH
  have hA := promise_chains (M := M) (d := ∅)
  have hAll : AllPic S := (hA.interleave hA).pic.stage
  have hrow : Supplies S fun N Q ↦ RowHitting.RowPreserving N.carrier Q :=
    (supplies_interleave promise_rows promise_rows
      (fun _ _ ↦ IndexedRows.rowPreserving_of_totallyProper)).mono
        fun _ _ ↦ RowHitting.RowPreserving.of_indexed
  have hn := csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
    hrow.stage (ZFSet.mem_insert _ _) hG
  obtain ⟨hp, hc, hpp, hf, hsq⟩ := interleave_profile hB hGCH (empty_mem _) hA hA
    (supplies_fewSpec (supplies_promise_addsReal M _ _)) hG (promise_values hB hCH hAll
      (supplies_fewSpec (supplies_promise_givesBounding M _ _)) hG
      (n := false) (iff_of_false Bool.false_ne_true (not_not_intro hn)))
  obtain ⟨p, hpM, hp'⟩ := FarQSetRows.exists_isCoding M.carrier
  exact ⟨_, hp, hc, hpp, hf, hsq, FarQSetRows.unseparatedStepsIn_finalModel hAll hCH hpM hp'
    (fun γ hγ K hK ↦ hrow.stage γ hγ K hK _) hG⟩

/-- Forcing with promises and wide trees, with `𝔡 = ℵ₁ < non(ℳ)`. -/
theorem exists_promise_wide_points : ∃ N : CTM.{u},
    (withoutTree false true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧
        SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨B⟩, hb, hB⟩ := exists_pointGround.{u}
  let S := interleave B hb (fewSpec M) (wideSpec M aleph2In_mem isOrdinal_aleph2In)
  obtain ⟨G, hG, _⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have hCH := gchIn_implies_chIn hGCH
  have hAll : AllPic S := (promise_chains.interleave wide_chains).pic.stage
  have hm := supplies_wide_makesMeagre M aleph2In_mem isOrdinal_aleph2In
  have hn := hAll.not_meagreUniformity hCH hG (hB.cofinally_available hb hm)
  exact ⟨_, interleave_profile hB hGCH (pair_mem PartitionTight.primSet_mem (nodeCode_mem M))
    promise_chains wide_chains (hm.mono fun _ _ ↦ addsReal_of_makesMeagre) hG
    (promise_values hB hCH hAll (supplies_wide_givesBounding M _ _) hG (iff_of_true rfl hn))⟩

/-- Wide trees, with `𝔡 = ℵ₁ < non(ℳ)` and a partition into `ℵ₁` closed pieces. -/
theorem exists_wide_points : ∃ N : CTM.{u},
    (withoutTree false true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧
        SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨B⟩, hb, hB⟩ := exists_pointGround.{u}
  let R := wideSpec M aleph2In_mem isOrdinal_aleph2In
  let S := interleave B hb R R
  obtain ⟨G, hG, _⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have hCH := gchIn_implies_chIn hGCH
  have hAll : AllPic S := (wide_chains.interleave wide_chains).pic.stage
  have hm := supplies_wide_makesMeagre M aleph2In_mem isOrdinal_aleph2In
  have hn := hAll.not_meagreUniformity hCH hG (hB.cofinally_available hb hm)
  obtain ⟨C, U, _, _, _, h⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨Y, hY, hJ⟩ := h.withParam (nodeCode_mem M)
  have hl := PartitionTight.supplies_wide_preservesLines (C := C)
    (Ω := PartitionTight.Index M.carrier) (B := U) (X := Y) M aleph2In_mem isOrdinal_aleph2In hJ
  have hP := hY.closedPartitionIn hAll.proper
    (supplies_interleave hl hl (fun _ _ ↦ PartitionTight.preservesLines_of_totallyProper)).stage hG
  exact ⟨_, interleave_profile hB hGCH (pair_mem PartitionTight.primSet_mem (nodeCode_mem M))
    wide_chains wide_chains (hm.mono fun _ _ ↦ addsReal_of_makesMeagre) hG
    (.of_dominating
      (not_not.mp fun hd ↦ not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd hP)
      (iff_of_true rfl hn) (iff_of_true rfl hP))⟩

end TopologyByExample.Forcing.CompactPoints
