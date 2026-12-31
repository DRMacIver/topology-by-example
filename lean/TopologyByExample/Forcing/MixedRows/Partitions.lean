/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LindelofCones.Sentences
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.MixedRows.Construction
public import TopologyByExample.Forcing.Sacks.Spec
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.BoundedQSet.Iterate
import TopologyByExample.Forcing.FilterMiller.Souslin
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.HitSystems.BigRows
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Localize
import TopologyByExample.Forcing.JointProfiles.Reaping
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.OstaszewskiFull.MoreRows
import TopologyByExample.Forcing.OstaszewskiFull.TreeRows
import TopologyByExample.Forcing.OstaszewskiFull.WideRows
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionTight.Sacks
import TopologyByExample.Forcing.PartitionTight.SacksRows
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.Sacks.Souslin
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Sacks forcing, promises, wide trees and small cardinal characteristics

* Sacks forcing gives `𝔡 = non(ℳ) = ℵ₁`, a partition of Cantor space into `ℵ₁` nonempty
  closed sets and the slalom property.
* Forcing with promises gives `𝔡 = non(ℳ) = ℵ₁` and the slalom property without such partitions.
* Wide trees give `𝔡 = ℵ₁ < non(ℳ)` with such a partition.
* Cohen forcing gives `non(ℳ) = ℵ₁ < cov(ℳ)`.
* Filter Miller forcing gives `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedRows

open TransitiveModel ProperIteration ProperPreservation PartitionForcing RowHitting UniverseProfile
  PartitionPromise PartitionForcing.Different SubOstaszewski

/-- The hypotheses and conclusions of the construction for a specified perfect tree order,
with any totally proper forcing on the odd stages. -/
@[expose] def PerfectCompanion {M : CTM.{u}} (A : CSIterSpec M (aleph2In M.carrier))
    (p : Bool) : Prop :=
  Companions A A ⊤ ∧ ∀ F, TotalStages F → CHStages (alternate (limitMix A A) F) →
    ∀ G, ∀ hG : IsGeneric (csIterPoset M (alternate (limitMix A A) F) (ZFSet.mem_insert _ _)) G,
      Result (M.extend _ hG) true false false false false false p
        (fun N ↦ SlalomPropertyIn N.carrier)

/-- Sacks forcing as the specified companion. -/
theorem sacks_companion {M : CTM.{u}} (hCH : CHIn M.carrier) :
    PerfectCompanion (sacksIterSpec M) true := by
  refine ⟨.single (supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks)
      (supplies_sacks.mono fun _ _ h ↦ h ▸ addsReal_sacks _)
      (supplies_sacks.mono fun N _ h ↦ h ▸ preservesSouslin_sacks N)
      le_top (supplies_sacks_keepsFull.mono fun _ _ ↦ keepsHit_top.mpr), ?_⟩
  intro F S hAll G hG
  have h : InvariantValues (M.extend _ hG).carrier true false false false false false true := by
    obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
    refine .of_sacks ?_ (h.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦ S.mixed_stage
      (Φ := fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C
        (PartitionTight.Index M.carrier) B X)
      (supplies_sacks.mono fun N _ hQ ↦ hQ ▸ PartitionTight.preservesLines_sacksPoset
        fun θ N' hN hX ↦ (h.params N.carrier θ N' hN hX).2.2)
      (fun _ _ h ↦ PartitionTight.preservesLines_of_totallyProper h) hγ hK) hG)
    exact csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
      (fun γ hγ K hK ↦ S.mixed_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q)
        (supplies_sacks.mono fun _ _ h ↦ h ▸ PartitionTight.rowPreserving_sacks)
        (fun _ _ h ↦ h.rowPreserving) hγ hK) (ZFSet.mem_insert _ _) hG
  refine ⟨h, by simp, ?_⟩
  intro N hN
  have hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
    not_not.mp fun hd ↦ Bool.false_ne_true (h.dominating.mpr hd)
  exact hN.slalomPropertyIn (AllLaver.slalomPropertyIn_of_chStages
    (fun γ hγ K hK ↦
      S.mixed_stage (Φ := fun _ Q ↦ HasLaverProperty Q) supplies_sacks_hasLaverProperty
        (fun _ _ h ↦ hasLaverProperty_of_totallyProper h) hγ hK) hAll hG hd)

/-- Sacks forcing. -/
theorem sacks : Construction.{u} true false false false false false true
    (fun N ↦ SlalomPropertyIn N.carrier) :=
  fun _ hCH ↦ ⟨_, _, _, sacks_companion hCH⟩

/-- Forcing with promises as the specified companion. -/
theorem promise_companion {M : CTM.{u}} (hCH : CHIn M.carrier) :
    PerfectCompanion (promiseSpec M aleph2In_mem isOrdinal_aleph2In) false := by
  refine ⟨.single (supplies_promise_isPicIn M _ _)
      (supplies_promise_addsReal M _ _)
      ((supplies_promise_finitelyDecisive M _ _).mono fun _ _ ↦
        preservesSouslin_of_finitelyDecisive)
      le_top ((supplies_promise_keepsFull _ _).mono fun _ _ ↦ keepsHit_top.mpr), ?_⟩
  intro F S hAll G hG
  have ha := (promiseStages_limitMix _ _ _ _).avoiding_of_chStages hAll hG
  have h : InvariantValues (M.extend _ hG).carrier true false false false false false false := by
    exact .of_dominating
      ((bounding_iteration hAll.proper (fun _ hγ _ hK _ hH ↦ S.mixed_stage (Φ := GivesBounding)
        (supplies_promise_givesBounding M _ _) (fun _ _ h ↦ givesBounding_of_totallyProper h)
          hγ hK _ hH) _ (ZFSet.mem_insert _ _) G hG).dominatingNumberEqAleph1In
        (subset_genericExtension _ hG.one_mem) hCH
        (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG))
      (iff_of_false Bool.false_ne_true (not_not_intro (csIter_meagreUniformityEqAleph1In hCH
        isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦ S.mixed_stage
          (Φ := fun N Q ↦ RowPreserving N.carrier Q) (supplies_promise_rowPreserving M _ _)
          (fun _ _ h ↦ h.rowPreserving) hγ hK) (ZFSet.mem_insert _ _) hG)))
      (iff_of_false Bool.false_ne_true (BoundedQSet.not_closedPartitionIn_of_avoiding
        ha))
  refine ⟨h, fun _ ↦ .inr ha, ?_⟩
  intro N hN
  have := (M.extend _ hG).model
  refine hN.slalomPropertyIn (Slalom.slalomPropertyIn
    (subset_genericExtension _ hG.one_mem) hCH
    (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG) ?_)
  exact BoundedQSet.slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦ S.mixed_stage
    (Φ := fun N Q ↦ ∀ H (hH : IsGeneric Q H), Slalom N.carrier (N.extend Q hH).carrier)
    ((supplies_promise_finitelyDecisive M _ _).mono fun _ _ h _ hH ↦ h.slalom hH)
    (fun _ _ h _ hH ↦ slalom_of_totallyProper h hH) hγ hK H hH) _ (ZFSet.mem_insert _ _) G hG

/-- Forcing with promises. -/
theorem promise : Construction.{u} true false false false false false false
    (fun N ↦ SlalomPropertyIn N.carrier) :=
  fun _ hCH ↦ ⟨_, _, _, promise_companion hCH⟩

/-- Wide trees. -/
theorem wide : Construction.{u} true false false false true false true := by
  intro M hCH
  refine ⟨wideSpec M aleph2In_mem isOrdinal_aleph2In, _, _,
    .single (supplies_wide_isPicIn M _ _)
      ((supplies_wide_makesMeagre M _ _).mono fun _ _ ↦ addsReal_of_makesMeagre)
      (supplies_wide_preservesSouslin M _ _)
      le_top ((supplies_wide_keepsFull _ _).mono fun _ _ ↦ keepsHit_top.mpr), ?_⟩
  intro F S hAll G hG
  refine ⟨?_, by simp, fun _ _ ↦ trivial⟩
  obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨Y, hY, hYJ⟩ := h.withParam (nodeCode_mem M)
  have hP := hY.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦ S.mixed_stage
    (Φ := fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C
      (PartitionTight.Index M.carrier) B Y)
    (PartitionTight.supplies_wide_preservesLines M _ _ hYJ)
    (fun _ _ h ↦ PartitionTight.preservesLines_of_totallyProper h) hγ hK) hG
  exact .of_dominating
    (not_not.mp fun hd ↦ not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd hP)
    (iff_of_true rfl (hAll.not_meagreUniformity hG
      (supplies_wide_makesMeagre M _ _).cofinally_limit)) (iff_of_true rfl hP)

/-- Cohen forcing. -/
theorem cohen : Construction.{u} true false true true false false false := by
  intro M hCH
  refine ⟨cohenSpec M aleph2In_mem isOrdinal_aleph2In, _, _,
    .single (supplies_cohen_isPicIn M _ _)
      (supplies_cohen_addsReal M _ _)
      (supplies_cohen_preservesSouslin M _ _)
      le_top (supplies_cohen_keepsHit _ _), ?_⟩
  intro F S hAll G hG
  refine ⟨?_, by simp, fun _ _ ↦ trivial⟩
  have hn := csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
    (fun γ hγ K hK ↦ S.mixed_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q)
      (supplies_cohen_rowPreserving M _ _) (fun _ _ h ↦ h.rowPreserving) hγ hK)
    (ZFSet.mem_insert _ _) hG
  have hcov := hAll.not_meagreCovering hG (supplies_cohen_addsCohen M _ _).cofinally_limit
  exact .of_small_uniformity hn hcov

/-- Filter Miller forcing. -/
theorem bigFamilies : Construction.{u} false false true false true false false := by
  intro M hCH
  refine ⟨FilterMiller.iterSpec M, _, _,
    .single FilterMiller.supplies_isPicIn
      (FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal)
      (FilterMiller.supplies_fmPoset.mono fun N _ h ↦ h ▸ fun _ hH _ hT hTS ↦
        FilterMiller.fmPoset_souslin N hT hTS hH)
      le_top supplies_fmPoset_keepsHit, ?_⟩
  intro F S hAll G hG
  refine ⟨?_, by simp, fun _ _ ↦ trivial⟩
  have hs := hAll.not_splitting hG FilterMiller.supplies_addsUnsplit.cofinally_limit
  obtain ⟨U, hu⟩ := exists_pPoint_of_ch hCH
  have hr := hu.reaping hCH (csIter_isProper _ hAll.proper) hG
    (csIter_generates hAll.proper (fun γ hγ K hK ↦ S.mixed_stage (Φ := PreservesPPoints)
      FilterMiller.supplies_preservesPPoints (fun _ _ h ↦ h.preservesPPoints) hγ hK)
      hu _ _ G hG)
  exact .of_reaping hs hr

end TopologyByExample.Forcing.MixedRows
