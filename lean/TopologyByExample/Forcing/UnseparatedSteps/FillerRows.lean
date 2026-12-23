/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FiniteNorm.Instance
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.UnseparatedSteps.Fillers
import TopologyByExample.Forcing.HitSystems.SmallTree
import all TopologyByExample.Forcing.CreatureModel.Model
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.FiniteNorm.AlternateModel
import all TopologyByExample.Forcing.JointProfiles.CreatureQSets
import all TopologyByExample.Forcing.JointProfiles.QSets
import all TopologyByExample.Forcing.PartitionQSet.Realised

/-!
# Free sequences with an uncountable `Q`-set and `cov(ℳ) = 𝔟 = ℵ₁`

There are models with an uncountable `Q`-set and without Souslin trees in which every splitting
relation of being far has a free sequence of length `ω₁`, for each of the following values.

* `exists_qSet_splitting_free`: `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`.
* `exists_qSet_unsplit_free`: `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`.
* `exists_qSet_noPartition_free` and `exists_qSet_partition_free`: `𝔡 = ℵ₁`, with either value of
  `non(ℳ)`, without and with a partition of the Cantor space into `ℵ₁` closed sets.

In all of them `𝔠 = 2^ℵ₁ = ℵ₂`. We use the iterations of the library which code the subsets of an
uncountable set of reals. At the stages without a task we use the iterands which add free sequences,
the small poset which destroys Souslin trees, and the iterand which makes the invariants large. The
values `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡` are treated in `UniverseProperties/FreeCodingRow.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation
open FarRelationRows hiding withTree
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees
open CreatureQSet hiding Avoiding
open PartitionTight (Index)

variable {M : CTM.{u}}

/-- The small poset which destroys Souslin trees is a filler. -/
private theorem isFiller_smallTree : IsFiller (smallTreeSpec M) :=
  ⟨(isBackdrop_smallTree M).pic, supplies_smallTree_totallyProper M, smallTree_small M⟩

/-- The ground model, the guesses and the bookkeeping. -/
private theorem exists_ground : ∃ (M : CTM.{u}) (b : ZFSet.{u}), GCHIn M.carrier ∧
    Nonempty (FarRelationRows.Book M) ∧ b ∈ M.carrier ∧ IsClearBook M b := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{u}
  have hGCH := gchIn_of_satisfies_axL hL
  obtain ⟨b, hb, hB⟩ := exists_isClearBook hGCH
  exact ⟨M, b, hGCH, FarRelationRows.exists_book M hD, hb, hB⟩

/-- **Free sequences with an uncountable `Q`-set and `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`.** The model
has no Souslin trees. -/
theorem exists_qSet_splitting_free :
    ∃ N : CTM.{u}, (withQSet true false true false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨F⟩, hb, hB⟩ := exists_ground.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hBk := hB.isBookkeeping
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨E, -, -⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  let T := guessStages F (twoIterands hb (millerIterSpec M) (smallTreeSpec M))
  have hT : E.IsPartner T := isPartner_mix _ (isFiller_inf.isPartner E)
    (isPartner_mix _ ((isFiller_free F).isPartner E) (isPartner_mix (emptyStages_mem hb)
      (isPartner_miller E) (isFiller_smallTree.isPartner E)))
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (E.withSplitting hb T)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic hb
  have hcof {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (h : Supplies (millerIterSpec M) Φ ∨ Supplies (smallTreeSpec M) Φ) :
      Cofinally (E.withSplitting hb T) Φ := hB.cofinally hb F (tasks_mem hb) hB.notMem_tasks h
  have htree := not_existsBinarySouslinTreeIn_of_smallTree hAll hCH (fun _ h ↦ hcof (.inr h)) hG
  have hd := hAll.not_dominating hCH hG (hcof (.inl supplies_miller_addsUnbounded))
  obtain ⟨hQ, hcov, hn, hbd, hs, hc, hp⟩ := hT.last_model hb hGCH hBk.1 hBk.2 hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M.extend _ hG, holds_withQSet ?_ (iff_of_true rfl htree) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd), hc,
    (usesFree_mix F (tasks_mem hb) hB.tasks_free).splittingFarHasFreeSequenceIn hAll hGCH
      (hT.toIsLocalizing.small_conditions hb hCH) hG⟩
  constructor <;> simp [withQSet, withTree, *]

/-- **Free sequences with an uncountable `Q`-set and `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`.** The model has no
Souslin trees. -/
theorem exists_qSet_unsplit_free :
    ∃ N : CTM.{u}, (withQSet false false true false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨F⟩, hb, hB⟩ := exists_ground.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hBk := hB.isBookkeeping
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨E, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨U⟩ : Nonempty (FiniteNorm.UnsplitIteration M E.𝒲 E.𝓑) :=
    h𝒲 ▸ h𝓑 ▸ FiniteNorm.nonempty_unsplitIteration M
  let T := guessStages F (twoIterands hb U.T (smallTreeSpec M))
  have hT : FiniteNorm.IsCompanion E T := isCompanion_mix _ (isFiller_inf.isCompanion E)
    (isCompanion_mix _ ((isFiller_free F).isCompanion E) (isCompanion_mix (emptyStages_mem hb)
      (FiniteNorm.isCompanion_unsplit U) (isFiller_smallTree.isCompanion E)))
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (E.withSplitting hb T)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic hb
  have hcof {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (h : Supplies U.T Φ ∨ Supplies (smallTreeSpec M) Φ) :
      Cofinally (E.withSplitting hb T) Φ := hB.cofinally hb F (tasks_mem hb) hB.notMem_tasks h
  have htree := not_existsBinarySouslinTreeIn_of_smallTree hAll hCH (fun _ h ↦ hcof (.inr h)) hG
  obtain ⟨hQ, hcov, hbd, hs, hc, hp⟩ := hT.last_model hb hGCH hBk.1 hBk.2
    (hcof (.inl (U.supplies.mono fun _ _ h ↦ h.unsplit))) hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M.extend _ hG, holds_withQSet ?_ (iff_of_true rfl htree) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd), hc,
    (usesFree_mix F (tasks_mem hb) hB.tasks_free).splittingFarHasFreeSequenceIn hAll hGCH
      (hT.toIsLocalizing.small_conditions hb hCH) hG⟩
  constructor <;> simp [withQSet, withTree, *]

/-! ### Small dominating number -/

/-- The uniformity of the meagre ideal after an iteration in which all iterands have the slalom
property, or in which the reals of earlier models become meagre at arbitrarily late stages. -/
private theorem uniformity_iff {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S)
    (hCH : CHIn M.carrier) (n : Bool)
    (h : if n then Cofinally S MakesMeagre else
      ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
        (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K) H
        (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        Slalom (M.extend _ hK).carrier ((M.extend _ hK).extend _ hH).carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    n ↔ ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
  cases n
  · have hs := slalom_iteration_of_proper hAll.proper h _ (ZFSet.mem_insert _ _) G hG
    exact iff_of_false Bool.false_ne_true (not_not_intro (hs.meagreUniformityEqAleph1In
      (subset_genericExtension _ hG.one_mem) hCH
      (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)))
  · exact iff_of_true rfl (hAll.not_meagreUniformity hCH hG h)

/-- **Free sequences with an uncountable `Q`-set and `𝔡 = ℵ₁`, without partitions.** The model has
no Souslin trees. The argument says whether `non(ℳ) > ℵ₁`. -/
theorem exists_qSet_noPartition_free (n : Bool) :
    ∃ N : CTM.{u}, (withQSet true false false false n false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨F⟩, hb, hB⟩ := exists_ground.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hBk := hB.isBookkeeping
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  let R := if n then wideSpec M aleph2In_mem isOrdinal_aleph2In else smallTreeSpec M
  have hR : IsBackdrop R := by
    cases n
    exacts [isBackdrop_smallTree M, isBackdrop_wide M]
  let T := guessStages F (twoIterands hb R (smallTreeSpec M))
  have hT : IsBackdrop T := isBackdrop_mix _ isFiller_inf.isBackdrop
    (isBackdrop_mix _ (isFiller_free F).isBackdrop
      (isBackdrop_mix (emptyStages_mem hb) hR (isBackdrop_smallTree M)))
  have hAll := hT.allPic D hb
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (withTasks D hb T)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hcof {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (h : Supplies R Φ ∨ Supplies (smallTreeSpec M) Φ) :
      Cofinally (withTasks D hb T) Φ := hB.cofinally hb F (tasks_mem hb) hB.notMem_tasks h
  have htree := not_existsBinarySouslinTreeIn_of_smallTree hAll hCH (fun _ h ↦ hcof (.inr h)) hG
  obtain ⟨hQ, ha, hc, hp, hd⟩ := hT.last_model D hb C hGCH hBk.1 hBk.2 hG
  have hn := uniformity_iff hAll hCH n (by
    cases n
    · have hTs : SuppliesSlalom T := supplies_mix _ isFiller_inf.suppliesSlalom
        (supplies_mix _ (isFiller_free F).suppliesSlalom (supplies_mix (emptyStages_mem hb)
          (suppliesSlalom_smallTree M) (suppliesSlalom_smallTree M)))
      exact fun γ hγ K hK H hH ↦
        withTasks_stage D hb (supplies_task_slalom D hb) hTs hγ hK H hH
    · exact hcof (.inl (supplies_wide_makesMeagre M _ _))) hG
  exact ⟨M.extend _ hG, holds_of_dominating _ hc hQ hd hn
    (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding ha))
    (iff_of_true rfl htree), hc,
    (usesFree_mix F (tasks_mem hb) hB.tasks_free).splittingFarHasFreeSequenceIn hAll hGCH
      (hT.small_withTasks D hb hCH) hG⟩

/-- **Free sequences with an uncountable `Q`-set and `𝔡 = ℵ₁`, with partitions.** The Cantor space
has a partition into `ℵ₁` closed sets, and there are no Souslin trees. The argument says whether
`non(ℳ) > ℵ₁`. -/
theorem exists_qSet_partition_free (n : Bool) :
    ∃ N : CTM.{u}, (withQSet true false false false n false true true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨F⟩, hb, hB⟩ := exists_ground.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hBk := hB.isBookkeeping
  have hf := isFunction_of_isFunc hBk.1
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (nodeCode_mem M)
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  let R := if n then wideSpec M aleph2In_mem isOrdinal_aleph2In else smallTreeSpec M
  have hR : IsBackdrop R := by
    cases n
    exacts [isBackdrop_smallTree M, isBackdrop_wide M]
  have hRL : Supplies R fun N Q ↦
      PartitionTight.PreservesLines N.carrier Q C (Index M.carrier) B X := by
    cases n
    exacts [isFiller_smallTree.preservesLines _ _ _ _,
      PartitionTight.supplies_wide_preservesLines M (C := C) (Ω := Index M.carrier) (B := B)
        aleph2In_mem isOrdinal_aleph2In hX]
  let T := guessStages F (twoIterands hb R (smallTreeSpec M))
  have hT : IsBackdrop T := isBackdrop_mix _ isFiller_inf.isBackdrop
    (isBackdrop_mix _ (isFiller_free F).isBackdrop
      (isBackdrop_mix (emptyStages_mem hb) hR (isBackdrop_smallTree M)))
  have hTL : Supplies T fun N Q ↦
      PartitionTight.PreservesLines N.carrier Q C (Index M.carrier) B X :=
    supplies_mix _ (isFiller_inf.preservesLines _ _ _ _)
      (supplies_mix _ ((isFiller_free F).preservesLines _ _ _ _)
        (supplies_mix (emptyStages_mem hb) hRL (isFiller_smallTree.preservesLines _ _ _ _)))
  have hAll := PartitionQSet.allPic_withCodes D hb hT
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (PartitionQSet.withCodes D hb T)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hcof {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (h : Supplies R Φ ∨ Supplies (smallTreeSpec M) Φ) :
      Cofinally (PartitionQSet.withCodes D hb T) Φ :=
    hB.cofinally hb F (PartitionQSet.codes_mem hb) hB.notMem_codes h
  have htree := not_existsBinarySouslinTreeIn_of_smallTree hAll hCH (fun _ h ↦ hcof (.inr h)) hG
  obtain ⟨hQ, hc, hp, hd⟩ :=
    PartitionQSet.withCodes_last_model D hb hT L.setting hGCH hBk.1 hBk.2 hG
  have hP := L.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦
    PartitionQSet.withCodes_preservesLines D hb L.params hf hTL hγ hK) hG
  have hn := uniformity_iff hAll hCH n (by
    cases n
    · have hTs : SuppliesSlalom T := supplies_mix _ isFiller_inf.suppliesSlalom
        (supplies_mix _ (isFiller_free F).suppliesSlalom (supplies_mix (emptyStages_mem hb)
          (suppliesSlalom_smallTree M) (suppliesSlalom_smallTree M)))
      exact fun γ hγ K hK H hH ↦
        PartitionQSet.withCodes_stage D hb (supplies_task_slalom D hb) hTs hγ hK H hH
    · exact hcof (.inl (supplies_wide_makesMeagre M _ _))) hG
  exact ⟨M.extend _ hG, holds_of_dominating _ hc hQ hd hn (iff_of_true rfl hP)
    (iff_of_true rfl htree), hc,
    (usesFree_mix F (PartitionQSet.codes_mem hb) hB.codes_free).splittingFarHasFreeSequenceIn
      hAll hGCH (PartitionQSet.small_withCodes D hb hT hCH) hG⟩

end TopologyByExample.Forcing.FarQSetRows
