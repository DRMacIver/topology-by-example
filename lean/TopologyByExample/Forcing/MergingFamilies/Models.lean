/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.JointProfiles.OneBoundInternal
public import TopologyByExample.Forcing.MergingFamilies.Schedule
public import TopologyByExample.Forcing.SilverModels.FreeStages
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UnseparatedSteps.FillerRows
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FiniteNorm.Instance
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.ProperModels.TreeReals

/-!
# Filled pointed families with an uncountable Q-set

Use disjoint sets of limit stages for Silver forcing, the merging iterand
and, in the case of Souslin's hypothesis, the compact point construction.
At the other free stages add unsplit reals or use Miller forcing, interleaved
with the tasks of the splitting iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open CreatureModel ProperPreservation StageReflect CompactPoints FarQSetRows
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees
open CreatureQSet hiding Avoiding
open Silver

namespace UniverseProfile

/-- Filled pointed families and localisation below one bound with an uncountable
`Q`-set, `𝔟 = cov(ℳ) = ℵ₁` and `𝔡 = 𝔯 = non(ℳ) = ℵ₂`. The splitting number can take either
value. In the case with no Souslin trees there are free sequences and compact points. -/
theorem exists_qSet_pointedFilledIn (s sh : Bool) :
    ∃ N : CTM.{u}, (withQSet s false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
      ¬ MillerReapingIn N.carrier ∧ MergeTree.PointedFilledIn N.carrier ∧
      (sh = true → SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier) := by
  obtain ⟨M, hM, U, disj, hu, B, _, I, hG2, hguess, hI⟩ := MergeTree.exists_books.{u} 2 1
  have hGCH := hM.gch rfl
  obtain ⟨b, hb, hB⟩ := exists_isPointBook (M := M) hGCH
  obtain ⟨D⟩ := exists_params hM.ch
  obtain ⟨F, hw, hbd⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  let A := mix (silverSpec M) (I.spec aleph2In_mem isOrdinal_aleph2In) (hu 0).1
  let X := besidePoints A B (hu 2).1 sh
  let T (R : CSIterSpec M (aleph2In M.carrier)) := mix R X (available_mem hb)
  have hf := isFiller_reserved (B := B) isFiller_smallTree
  have hBk := hB.isClearBook.isBookkeeping
  have cofinal {R : CSIterSpec M (aleph2In M.carrier)} {Φ : ∀ N : CTM.{u},
      ForcingPoset N.carrier → Prop} (hR : Supplies R Φ) :
      Cofinally (F.withSplitting hb (T R)) Φ :=
    hB.cofinally_mixed hb (tasks_mem hb) (fun β _ ↦ SameStage.refl X β)
      hB.isClearBook.notMem_tasks (.inl hR)
  obtain ⟨R, hR, ht, hlast⟩ : ∃ R, Supplies R PreservesSouslin ∧ F.IsLocalizing (T R) ∧
      ∀ G (hG : IsGeneric (full (F.withSplitting hb (T R))) G),
        (sh ↔ ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier) →
        ContinuumEqAleph2In (finalModel hG).carrier ∧
          (withQSet s false true false true false false sh).Holds (finalModel hG).carrier := by
    cases s
    · obtain ⟨V⟩ : Nonempty (FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑) :=
        hw ▸ hbd ▸ FiniteNorm.nonempty_unsplitIteration M
      have ha := isCompanion_mix (hu 0).1 (isCompanion_silver F) (hI.isCompanion F)
      have hx : FiniteNorm.IsCompanion F X :=
        isCompanion_mix _ ha (by cases sh <;> [exact ha; exact hf.isCompanion F])
      have ht := isCompanion_mix (available_mem hb) (FiniteNorm.isCompanion_unsplit V) hx
      exact ⟨V.T, V.supplies.mono fun _ _ h ↦ h.souslin, ht.toIsLocalizing,
        fun _ hG ↦ ht.holds hb hGCH hBk hG (cofinal (V.supplies.mono fun _ _ h ↦ h.unsplit))⟩
    · have ha := isPartner_mix (hu 0).1 (isPartner_silver F) (hI.isPartner F)
      have hx : F.IsPartner X :=
        isPartner_mix _ ha (by cases sh <;> [exact ha; exact hf.isPartner F])
      have ht := isPartner_mix (available_mem hb) (isPartner_miller F) hx
      exact ⟨_, supplies_miller_preservesSouslin, ht.toIsLocalizing,
        fun _ hG ↦ ht.holds hb hGCH hBk hG (cofinal supplies_miller_addsUnbounded)⟩
  obtain ⟨G, hG, -⟩ := exists_generic M (full (F.withSplitting hb (T R))) (ForcingPoset.one_mem_P _)
  have hAll := ht.allPic hb
  have hSm := ht.small_conditions hb hM.ch
  have htree : sh ↔ ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier := by
    cases sh
    · have hs : Supplies A PreservesSouslin :=
        supplies_mix _ supplies_silver_preservesSouslin (hI.supplies fun N _ _ hH _ hG _ hT h ↦
          MergeTree.poset_souslin N hH hT h hG)
      exact iff_of_false Bool.false_ne_true (not_not_intro (existsSouslinTree_withSplitting hb hM
        ht (supplies_mix _ hR (supplies_mix _ hs hs)) hG))
    · exact iff_of_true rfl (not_existsBinarySouslinTreeIn_of_smallTree hAll hM.ch
        (fun _ h ↦ hB.cofinally_mixed hb (tasks_mem hb) (besidePoints_free (hu 2).1 rfl)
          hB.isClearBook.notMem_tasks (.inr h)) hG)
  obtain ⟨hc, hp⟩ := hlast G hG htree
  have hx : ∀ β, ¬ IsFree M β → SameStage (F.withSplitting hb (T R)) X β :=
    sameStage_of_not_isFree hb hB
  obtain ⟨hl, hpoints⟩ := besidePoints_stages (hu 2).1 hG2 hx
  refine ⟨_, hp, hc, ht.oneBoundLocalizationIn hw hbd hM.ch hb hG,
    hAll.not_millerReaping hM.ch hG ?_, hI.pointedFilledIn hguess hAll hM.ch hSm
      (fun α hα hlim hu ↦ (hl α hα hlim (disj 1 2 (by decide) α hu)).trans
        (.mix_right _ (disj 1 0 (by decide) α hu))) hG (continuumEqAleph2In_implies_not_chIn hc),
    fun h ↦ (hpoints h).last hAll hGCH hSm hG⟩
  intro α hα
  obtain ⟨β, hβ, hαβ, ht, hlim⟩ := (hu 0).2.exists_limit hα
  exact ⟨_, hβ, hαβ, fun hβ _ hK ↦ ((hl β hβ hlim (disj 0 2 (by decide) β ht)).trans
    (.mix_left _ ht)).stage supplies_silver_addsSplitting hβ hK⟩

assert_standard_axioms exists_qSet_pointedFilledIn

end UniverseProfile

end TopologyByExample.Forcing
