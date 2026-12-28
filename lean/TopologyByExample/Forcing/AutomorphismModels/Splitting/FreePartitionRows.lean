/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Splitting.OneSidedCodes
public import TopologyByExample.Forcing.GradedFull.SmallSpec
public import TopologyByExample.Forcing.PartitionQSet.Partition
public import TopologyByExample.Forcing.UnseparatedSteps.FillerRows
public import TopologyByExample.Forcing.UnseparatedSteps.StepFamily
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.OneSidedCoding.WideRows
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.UnseparatedSteps.FreeCodingRow

/-!
# Free sequences with an uncountable `Q`-set and a partition of Cantor space

We iterate the forcings with one-sided codes, the posets which add free sequences, the small poset
which destroys Souslin trees and a further iterand. All of them keep the rows of codes for pairs and
the lines of a partition of Cantor space into `ℵ₁` closed sets.

* `partitionStages`, `partitionStages_last_model`: the iteration with an arbitrary further iterand,
  and its last model.
* `exists_qSet_partition_points`: models with an uncountable `Q`-set and without Souslin
  trees, in which `𝔡 = ℵ₁`, `𝔠 = 2^ℵ₁ = ℵ₂`, Cantor space is a union of `ℵ₁` disjoint nonempty
  closed sets, every splitting relation of being far has a free sequence of length `ω₁`, the
  principle on sequentially compact families holds, and every increasing `ω₁`-tower has two
  classes of steps which no set separates. Both values of `non(ℳ)` are possible.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open ProperPreservation OneSidedCoding PartitionTight CompactPoints
open FarRelationRows hiding withTree
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees
open RowHitting (RowPreserving RowPreservingFor)

variable {M : CTM.{u}}

section Iteration

variable (F : FarRelationRows.Book M) (D : BoundedQSet.Ground M.carrier) {b : ZFSet.{u}}
  (hb : b ∈ M.carrier)

/-- The iteration with one-sided codes, free sequences and the small poset which destroys Souslin
trees. The iterands of `R` are used at the free stages with the value `∅`. -/
@[expose] def partitionStages (R : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  withOneSidedCodes D hb (scheduled F hb R (smallTreeSpec M))

variable {F D hb} {R : CSIterSpec M (aleph2In M.carrier)}

/-- The iterands beside the codes can be used if this holds for the iterands of `R`. -/
theorem isBackdrop_partitionStages (hR : IsBackdrop R) :
    IsBackdrop (scheduled F hb R (smallTreeSpec M)) :=
  isBackdrop_mix (available_mem hb) hR (isFiller_reserved isFiller_smallTree).isBackdrop

/-- Beside the codes a property of totally proper posets holds if it holds for the iterands of
`R`. -/
theorem supplies_partitionStages {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ N Q, RowHitting.TotallyProper N.carrier Q → Φ N Q) (hR : Supplies R Φ) :
    Supplies (scheduled F hb R (smallTreeSpec M)) Φ :=
  supplies_mix (available_mem hb) hR ((isFiller_reserved isFiller_smallTree).total.mono h)

/-- What the iterands of `R` have occurs at arbitrarily late stages. -/
theorem cofinally_partitionStages (hB : IsPointBook M b)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies R Φ) :
    Cofinally (partitionStages F D hb R) Φ :=
  hB.cofinally hb F (PartitionQSet.codes_mem hb) hB.isClearBook.notMem_codes (.inl h)

/-- **The last model.** Let the iterands of `R` satisfy the isomorphism condition, give bounding
extensions, and keep the lines of a partition and the rows of codes for pairs. Then in the last
model there are an uncountable `Q`-set, a partition of Cantor space into `ℵ₁` closed sets, free
sequences for all splitting relations of being far, and two classes of steps which no set separates
for all increasing `ω₁`-towers. There are no Souslin trees, `𝔡 = ℵ₁` and `𝔠 = ℵ₂`. -/
theorem partitionStages_last_model (hGCH : GCHIn M.carrier) (hB : IsPointBook M b)
    {C X p : ZFSet.{u}} (L : PartitionQSet.Lines M.carrier C D.B D.A D.e X) (hpM : p ∈ M.carrier)
    (hp : IsCoding p) (hR : IsBackdrop R)
    (hRL : Supplies R fun N Q ↦ PreservesLines N.carrier Q C (Index M.carrier) D.B X)
    (hRr : Supplies R fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (partitionStages F D hb R) (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      DominatingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ClosedPartitionIn (M.extend _ hG).carrier ∧
      ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier ∧
      SplittingFarHasFreeSequenceIn (M.extend _ hG).carrier ∧
      SeqCompactPointsFullIn (M.extend _ hG).carrier ∧
      UnseparatedStepsIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hBk := hB.isClearBook.isBookkeeping
  have hT := isBackdrop_partitionStages (F := F) (hb := hb) hR
  have hAll : AllPic (partitionStages F D hb R) := allPic_withOneSidedCodes D hb hT
  have hprop := hAll.proper
  have hPs := small_withOneSidedCodes D hb hT hCH
  have hQ : ExistsQSetIn (M.extend _ hG).carrier := existsQSetIn_of_codesOccur D hb L.setting
    (fun β hβ K hK _ hf ↦ (bounding_withOneSidedCodes D hb hT hβ hK).dominated hf) hprop
    (hAll.aleph2CC hCH) hPs hBk.1 (codesOccur_withOneSidedCodes D hb hBk.1 hBk.2) hG
  obtain ⟨hfree, hpnts⟩ := (usesPoints_scheduled F hb (PartitionQSet.codes_mem hb)
    (fun _ ↦ hB.isFree_of_mem_codes) isFiller_smallTree).last hAll hGCH hPs hG
  refine ⟨hQ, ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
      aleph1In_mem (powerAleph1EqContinuumIn_implies_not_chIn hQ.powerAleph1EqContinuumIn),
        hAll.continuum_le hCH hG⟩,
    (bounding_withOneSidedCodes D hb hT (ZFSet.mem_insert _ _) hG).dominatingNumberEqAleph1In
      (subset_genericExtension _ hG.one_mem) hCH
        (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG),
    L.closedPartitionIn hprop (fun _ hγ _ hK ↦ withOneSidedCodes_preservesLines D hb L.params
      (isFunction_of_isFunc hBk.1) (supplies_partitionStages
        (fun _ _ ↦ preservesLines_of_totallyProper) hRL) hγ hK) hG,
    not_existsBinarySouslinTreeIn_of_smallTree hAll hCH (fun _ h ↦
      hB.cofinally hb F (PartitionQSet.codes_mem hb) hB.isClearBook.notMem_codes (.inr h)) hG,
    hfree, hpnts,
    unseparatedStepsIn_finalModel hAll hCH hpM hp (fun γ hγ K hK ↦
      withOneSidedCodes_stage (Φ := fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p)) D hb
        ((supplies_task_rowPreserving D hb).mono fun _ _ h ↦ h _)
        (supplies_partitionStages (fun _ _ h ↦ RowHitting.TotallyProper.rowPreserving h _) hRr)
        hγ hK) hG⟩

end Iteration

/-- **Free sequences with an uncountable `Q`-set and a partition of Cantor space.** There is a model
with an uncountable `Q`-set and without Souslin trees, in which `𝔡 = ℵ₁`, `𝔠 = 2^ℵ₁ = ℵ₂`, Cantor
space has a partition into `ℵ₁` nonempty closed sets, every splitting relation of being far has a
free sequence of length `ω₁`, and every increasing `ω₁`-tower has two classes of steps which no set
separates. The argument says whether `non(ℳ) > ℵ₁`. -/
theorem exists_qSet_partition_points (n : Bool) :
    ∃ N : CTM.{u}, (withQSet true false false false n false true true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
      SeqCompactPointsFullIn N.carrier ∧ UnseparatedStepsIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨F⟩, hb, hB⟩ := exists_pointGround.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (nodeCode_mem M)
  obtain ⟨p, hpM, hp⟩ := exists_isCoding M.carrier
  let D : BoundedQSet.Ground M.carrier :=
    ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  let R := if n then wideSpec M aleph2In_mem isOrdinal_aleph2In else smallTreeSpec M
  have hR : IsBackdrop R := by
    cases n
    exacts [isBackdrop_smallTree M, isBackdrop_wide M]
  have hRL : Supplies R fun N Q ↦ PreservesLines N.carrier Q C (Index M.carrier) B X := by
    cases n
    exacts [isFiller_smallTree.preservesLines _ _ _ _,
      supplies_wide_preservesLines M (C := C) (Ω := Index M.carrier) (B := B)
        aleph2In_mem isOrdinal_aleph2In hX]
  have hRr : Supplies R fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p) := by
    cases n
    exacts [isFiller_smallTree.rows p, supplies_wide_rowPreservingFor M aleph2In_mem
      isOrdinal_aleph2In (rowsOfTwo_pairRows hp)]
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (partitionStages F D hb R)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hc, hd, hP, htree, hfree, hpoints, hsteps⟩ :=
    partitionStages_last_model hGCH hB L hpM hp hR hRL hRr hG
  have hAll : AllPic (partitionStages F D hb R) :=
    allPic_withOneSidedCodes D hb (isBackdrop_partitionStages hR)
  have hn : n ↔ ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
    cases n
    · exact iff_of_false Bool.false_ne_true (not_not_intro (csIter_meagreUniformityEqAleph1In hCH
        isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦ withOneSidedCodes_rowPreserving D hb
          (supplies_partitionStages (fun _ _ ↦ RowHitting.TotallyProper.rowPreserving)
            ((supplies_smallTree_totallyProper M).mono fun _ _ ↦
              RowHitting.TotallyProper.rowPreserving)) hγ hK) (ZFSet.mem_insert _ _) hG))
    · exact iff_of_true rfl (hAll.not_meagreUniformity hCH hG
        (cofinally_partitionStages hB (supplies_wide_makesMeagre M _ _)))
  exact ⟨M.extend _ hG, holds_of_dominating _ hc hQ hd hn (iff_of_true rfl hP)
    (iff_of_true rfl htree), hc, hfree, hpoints, hsteps⟩

assert_standard_axioms exists_qSet_partition_points

/-- Free sequences and inseparable steps with a partition of Cantor space. -/
theorem exists_qSet_partition_freeSequences (n : Bool) :
    ∃ N : CTM.{u}, (withQSet true false false false n false true true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
      UnseparatedStepsIn N.carrier :=
  let ⟨N, h, hc, hf, _, hu⟩ := exists_qSet_partition_points.{u} n
  ⟨N, h, hc, hf, hu⟩

/-- Free sequences with an uncountable `Q`-set and a partition of Cantor space. -/
theorem exists_qSet_partition_free (n : Bool) :
    ∃ N : CTM.{u}, (withQSet true false false false n false true true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier :=
  let ⟨N, h, hc, hf, _⟩ := exists_qSet_partition_freeSequences.{u} n
  ⟨N, h, hc, hf⟩

end TopologyByExample.Forcing.FarQSetRows
