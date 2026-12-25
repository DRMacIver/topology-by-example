/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Preserving
import TopologyByExample.Forcing.UniverseSpectrum.Rows.PowerBase
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.RandomExtension.Bounding
import TopologyByExample.Forcing.RandomExtension.Partition
import TopologyByExample.Forcing.ShortIteration.Model

/-!
# The partition cases with a tree

The forcing with promises, with or without wide trees, rules out the partition.
Random and Sacks forcing give the two positive cases. For Sacks forcing we use
the diamond principle available at the end of the common first step.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.PartitionPromise.Model`, `Forcing.PartitionPromise.Uniformity`,
`Forcing.RandomExtension.Model` and `Forcing.ShortIteration.Model`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel PartitionForcing PartitionForcing.Different ProperIteration PartitionPromise

/-- Promises alone suffice for small uniformity. -/
theorem preserving_promises : (smallD false false).Preserving.{u} := by
  intro M hCH
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  let A := promiseSpec M hκ ho
  have stage {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies A Φ) (γ)
      (hγ : γ ∈ aleph2In M.carrier) (K)
      (hK : IsGeneric (csIterPoset M A (ZFSet.mem_insert_of_mem _ hγ)) K) :
      Φ (M.extend _ hK) ((csIterStageQ M A hγ).eval hK) :=
    h γ hγ _ rfl _ (csIterStageQ_QP _ hγ) (csIterStageQ_Qle _ hγ) (csIterStageQ_Qone _ hγ) K hK
  have hAll : AllPic A := stage (supplies_promise_isPicIn M hκ ho)
  have hFD := stage (supplies_promise_finitelyDecisive M hκ ho)
  refine ⟨csIterPoset M A (ZFSet.mem_insert _ _), fun G hG ↦ ?_⟩
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := hAll.alephNatIn_eq hCH hG 1
  have hsl := slalom_iteration hFD _ (ZFSet.mem_insert _ _) G hG
  have hc := hAll.continuumEqAleph2In hCH hG fun α hα ↦ ⟨α, hα, fun _ h ↦ h, fun hβ K hK ↦
    stage (supplies_promise_addsReal M hκ ho) α hβ K hK⟩
  have hn := hsl.meagreUniformityEqAleph1In hs hCH h1
  have hP := not_closedPartitionIn_of_avoiding
    ((promiseStages_promiseSpec hκ ho).avoiding hCH hAll hG)
  exact ⟨hAll.alephNatIn_eq hCH hG, hc,
    fun _ hT hTS ↦ souslin_iteration hFD hT hTS _ (ZFSet.mem_insert _ _) G hG,
    fits_smallD (hsl.dominatingNumberEqAleph1In hs hCH h1)
      (iff_of_false Bool.false_ne_true (not_not_intro hn)) (iff_of_false Bool.false_ne_true hP)⟩

/-- Wide trees raise uniformity between the promise stages. -/
theorem preserving_promises_wide : (smallD true false).Preserving.{u} := by
  intro M hCH
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  let A := promiseSpec M hκ ho
  let B := wideSpec M hκ ho
  have hAll : AllPic (alternate A B) :=
    allPic_alternate (supplies_promise_isPicIn M hκ ho) (supplies_wide_isPicIn M hκ ho)
  have hFD := supplies_promise_finitelyDecisive M hκ ho
  refine ⟨csIterPoset M (alternate A B) (ZFSet.mem_insert _ _), fun G hG ↦ ?_⟩
  have hd := alternate_dominatingNumberEqAleph1In hCH hAll
    (supplies_promise_givesBounding M hκ ho) (supplies_wide_givesBounding M hκ ho) hG
  have hn := hAll.not_meagreUniformity hCH hG (supplies_wide_makesMeagre M hκ ho).cofinally_right
  have hP := not_closedPartitionIn_of_avoiding
    ((promiseStages_alternate hκ ho B).avoiding hCH hAll hG)
  refine ⟨hAll.alephNatIn_eq hCH hG,
    hAll.continuumEqAleph2In hCH hG (supplies_promise_addsReal M hκ ho).cofinally_left, ?_,
    fits_smallD hd (iff_of_true rfl hn) (iff_of_false Bool.false_ne_true hP)⟩
  intro T hT hTS
  exact souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    alternate_stage (hFD.mono fun _ _ ↦ preservesSouslin_of_finitelyDecisive)
      (supplies_wide_preservesSouslin M hκ ho) hγ hK H hH T
      (subset_genericExtension _ hK.one_mem hT)) hT hTS _ (ZFSet.mem_insert _ _) G hG

/-- Random forcing over CH gives a partition and large uniformity. -/
theorem preserving_random : (smallD true true).Preserving.{u} := by
  intro M hCH
  refine ⟨randomAleph2 M, fun G hG ↦ ?_⟩
  have hω := omega_subset_alephNatIn (M := M.carrier) 2
  have hprod := hasInjectionIn_infinite_ord_prod_omega (M := M.carrier) aleph2In_mem
    isOrdinal_aleph2In hω
  have hn := randomPoset_not_meagreUniformityEqAleph1In M aleph2In_mem hω (fun _ h ↦ h) hprod hG
  have hd := (randomPoset_dominatingNumberEqAleph1In_iff M _ _ hG).mpr
    (chIn_implies_dominatingNumberEqAleph1In hCH)
  exact ⟨ccc_alephNatIn_eq M _ (randomPoset_hasCCC _ _) hG,
    randomAleph2_continuum M hG (continuum_le_of_ch hCH),
    fun _ hT hTS ↦ randomPoset_preserves_binarySouslinTree M aleph2In_mem hω hG hT hTS,
    fits_smallD hd (iff_of_true rfl hn) (iff_of_true rfl (randomAleph2_closedPartitionIn M hG hCH))⟩

/-- The Sacks iteration over a diamond ground gives a partition and small uniformity. -/
theorem raised_sacks : (smallD false true).Raised.{u} false := by
  apply CTM.Builds.step builds_powerBase
  rintro M ⟨hCH, hD, hp⟩
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  refine Raised.of_ch M (sacksIterPoset M) hCH ?_
  intro G hG
  obtain ⟨hs, -, hc, hd, hn, hP, hS⟩ := sacksIter_closedPartition_profile M hD hG
  have ha := csIter_alephNatIn_eq _ hCH (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M) hG
  have ht : ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := ⟨T, hs hT, hS T hT hTS⟩
  exact ⟨hc, not_powerAleph1EqContinuumIn_of_extension M _ hG ha hc.2 hp,
    iff_of_false Bool.false_ne_true (not_not_intro ht),
    fits_smallD hd (iff_of_false Bool.false_ne_true (not_not_intro hn)) (iff_of_true rfl hP)⟩

end TopologyByExample.Forcing.UniverseProfile.Pattern
