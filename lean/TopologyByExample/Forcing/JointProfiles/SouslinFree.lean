/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Spec
public import TopologyByExample.Forcing.JointProfiles.Iterations
public import TopologyByExample.Forcing.PartitionPromise.Uniformity
public import TopologyByExample.Forcing.ProperModels.Cohen
public import TopologyByExample.Forcing.ProperModels.HechlerPoset
public import TopologyByExample.Forcing.ProperModels.LimitStages
public import TopologyByExample.Forcing.ProperModels.NarrowPoset
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
public import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.BoundedQSet.Iterate
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.FilterMiller.Real
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.Mathias.Real
import TopologyByExample.Forcing.Miller.CardinalsReaping
import TopologyByExample.Forcing.Miller.Category
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionTight.SouslinFree
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.BigFamilyRows
import TopologyByExample.Forcing.ProperModels.Subgraphs
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.ProperPreservation.NarrowTests
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Models of Souslin's hypothesis with their profiles

A countable support iteration of length `ω₂` which alternates an iterand with the poset destroying
Souslin trees, over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, gives a model of `𝔠 = ℵ₂`
without Souslin trees and without uncountable `Q`-sets. After a last step the last model has the
profile given by its invariants, with either value of `2^ℵ₁ > 𝔠`. The theorems give the ground
model, the iteration, the generic filter and the last model together.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation PartitionForcing RowHitting UniverseProfile

/-- Alternate the iterands `A M` with the poset destroying Souslin trees. The invariants of the
last models over models of CH give a model with the corresponding profile. -/
private theorem exists_noTree {s b d c n B P : Bool}
    (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q) (hAr : ∀ M, Supplies (A M) AddsReal)
    (h : ∀ M : CTM.{u}, CHIn M.carrier → AllPic (souslinFree (A M)) → ∀ (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (souslinFree (A M)) (ZFSet.mem_insert _ _)) G),
      InvariantValues (M.extend _ hG).carrier s b d c n B P) (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (souslinFree (A M)) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧ (withoutTree power s b d c n B P).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree (A M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hc, N, hN, hh⟩ := exists_withoutTree_of_iteration power hM (hA M) (hAr M) hG
    (h M hM.ch (allPic_souslinFree (hA M)) G hG)
  exact ⟨M, G, hG, N, hM, hc, hN, hh⟩

/-- The iterand which alternates Mathias forcing at limit stages with Cohen forcing. -/
noncomputable abbrev mathiasCohenSpec (M : CTM.{u}) : CSIterSpec M (aleph2In M.carrier) :=
  limitMix (mathiasIterSpec M) (cohenSpec M (mathiasIterSpec M).κ_mem (mathiasIterSpec M).κ_ord)

/-- **Mathias and Cohen forcing without Souslin trees, with the profile.** -/
theorem exists_mathias_cohen_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (mathiasCohenSpec M)) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power false true true true true false false).Holds N.carrier := by
  refine exists_noTree mathiasCohenSpec
    (fun M ↦ supplies_limitMix (supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
      (supplies_cohen_isPicIn M _ _))
    (fun M ↦ supplies_limitMix (supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
      (supplies_cohen_addsReal M _ _)) (fun M hCH hAll G hG ↦ ?_) power
  have hb := hAll.not_bounding hCH hG supplies_mathias_addsDominating.cofinally_limit
  have hs := hAll.not_splitting hCH hG supplies_mathias_addsUnsplit.cofinally_limit
  have hcov := hAll.not_meagreCovering hCH hG (supplies_cohen_addsCohen M _ _).cofinally_nonlimit
  exact .of_large (iff_of_false Bool.false_ne_true hs) (iff_of_true rfl hb) (iff_of_true rfl hcov)
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))
    (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)

/-- **The filter Miller model without Souslin trees, with the profile.** -/
theorem exists_filterMiller_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (FilterMiller.iterSpec M)) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power false false true false true false false).Holds N.carrier := by
  refine exists_noTree FilterMiller.iterSpec (fun _ ↦ FilterMiller.supplies_isPicIn)
    (fun _ ↦ FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal)
    (fun M hCH hAll G hG ↦ ?_) power
  have hs := hAll.not_splitting hCH hG FilterMiller.supplies_addsUnsplit.cofinally_left
  have hr := souslinFree_reaping hCH FilterMiller.supplies_isPicIn
    FilterMiller.supplies_preservesPPoints hG
  have hb := hr.boundingNumberEqAleph1In
  have hf := Bool.false_ne_true
  exact .of_large (iff_of_false hf hs) (iff_of_false hf (not_not_intro hb))
    (iff_of_false hf (not_not_intro hr.meagreCoveringEqAleph1In))
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs))
    (mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs)
    (not_borelIn_of_boundingNumberEqAleph1In hb)

/-- **Hechler forcing with countable support and without Souslin trees, with the profile.** -/
theorem exists_hechler_souslinFree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (hechlerSpec M aleph2In_mem isOrdinal_aleph2In)) (ZFSet.mem_insert _ _)) G)
      (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power true true true true true false false).Holds N.carrier := by
  refine exists_noTree (fun M ↦ hechlerSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_hechler_isPicIn M _ _) (fun M ↦ supplies_hechler_addsReal M _ _)
    (fun M hCH hAll G hG ↦ ?_) power
  have hcov := hAll.not_meagreCovering hCH hG (supplies_hechler_addsCohen M _ _).cofinally_left
  have hb := hAll.not_bounding hCH hG (supplies_hechler_addsDominating M _ _).cofinally_left
  exact .of_large (iff_of_true rfl (hechler_treePoset_splittingNumberEqAleph1In _ _ hCH hG))
    (iff_of_true rfl hb) (iff_of_true rfl hcov)
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))
    (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)

/-- **The model for `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)` without Souslin trees, with the profile.** -/
theorem exists_narrow_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (narrowSpec M aleph2In_mem isOrdinal_aleph2In)) (ZFSet.mem_insert _ _)) G)
      (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power true false true true true false false).Holds N.carrier := by
  refine exists_noTree (fun M ↦ narrowSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_narrow_isPicIn M _ _) (fun M ↦ supplies_narrow_addsReal M _ _)
    (fun M hCH hAll G hG ↦ ?_) power
  have hcov := hAll.not_meagreCovering hCH hG (supplies_narrow_addsCohen M _ _).cofinally_left
  have hn := hAll.not_meagreUniformity hCH hG (supplies_narrow_makesMeagre M _ _).cofinally_left
  obtain ⟨hb, hs⟩ := narrow_treePoset_bounding_splitting M _ _ hCH hG
  exact .of_large (iff_of_true rfl hs) (iff_of_false Bool.false_ne_true (not_not_intro hb))
    (iff_of_true rfl hcov) (iff_of_true rfl hn)
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_boundingNumberEqAleph1In hb)

/-- **Cohen forcing with countable support and without Souslin trees, with the profile.** -/
theorem exists_cohen_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (cohenSpec M aleph2In_mem isOrdinal_aleph2In)) (ZFSet.mem_insert _ _)) G)
      (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power true false true true false false false).Holds N.carrier := by
  refine exists_noTree (fun M ↦ cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_cohen_isPicIn M _ _) (fun M ↦ supplies_cohen_addsReal M _ _)
    (fun M hCH hAll G hG ↦ ?_) power
  have hn := souslinFree_meagreUniformityEqAleph1In hCH (supplies_cohen_rowPreserving M _ _) hG
  have hcov := hAll.not_meagreCovering hCH hG (supplies_cohen_addsCohen M _ _).cofinally_left
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  exact .of_large
    (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
    (iff_of_false Bool.false_ne_true (not_not_intro hb))
    (iff_of_true rfl hcov) (iff_of_false Bool.false_ne_true (not_not_intro hn))
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_boundingNumberEqAleph1In hb)

/-- The iterand which alternates filter Miller forcing at limit stages with Cohen forcing. -/
noncomputable abbrev bigFamiliesCohenSpec (M : CTM.{u}) : CSIterSpec M (aleph2In M.carrier) :=
  limitMix (FilterMiller.iterSpec M)
    (cohenSpec M (FilterMiller.iterSpec M).κ_mem (FilterMiller.iterSpec M).κ_ord)

/-- **Filter Miller and Cohen forcing without Souslin trees, with the profile.** -/
theorem exists_bigFamilies_cohen_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (bigFamiliesCohenSpec M)) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power false false true true true false false).Holds N.carrier := by
  refine exists_noTree bigFamiliesCohenSpec
    (fun M ↦ supplies_limitMix FilterMiller.supplies_isPicIn (supplies_cohen_isPicIn M _ _))
    (fun M ↦ supplies_limitMix (FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal)
      (supplies_cohen_addsReal M _ _)) (fun M hCH hAll G hG ↦ ?_) power
  have hκ := (FilterMiller.iterSpec M).κ_mem
  have hAr : Supplies (bigFamiliesCohenSpec M) fun N Q ↦
      RowPreservingOn N.carrier Q columnRows lowerRight :=
    supplies_limitMix (FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸
        FilterMiller.fmPoset_rowPreservingOn directedRows lowerRight_mem)
      ((supplies_cohen_rowPreserving M _ _).mono fun _ _ h ↦ RowHitting.RowPreservingFor.on (h _))
  have hs := hAll.not_splitting hCH hG FilterMiller.supplies_addsUnsplit.cofinally_limit
  have hcov := hAll.not_meagreCovering hCH hG (supplies_cohen_addsCohen M _ _).cofinally_nonlimit
  have hb : BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
    refine csIter_bounding hCH hAll.proper isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦ ?_)
      (ZFSet.mem_insert _ _) hG
    by_cases he : γ ∈ evens (aleph2In M.carrier)
    · exact mix_of_mem (evens_mem hκ) hAr hγ he hK
    · exact mix_of_notMem (evens_mem hκ) ((supplies_treePoset_rowPreserving _ _).mono
        fun _ _ h ↦ RowHitting.RowPreservingFor.on (h _)) hγ he hK
  exact .of_large (iff_of_false Bool.false_ne_true hs)
    (iff_of_false Bool.false_ne_true (not_not_intro hb)) (iff_of_true rfl hcov)
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs))
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_boundingNumberEqAleph1In hb)

/-! ### Small dominating number -/

open PartitionPromise PartitionForcing.Different

/-- Extensions by totally proper posets have the slalom property, since they add no countable
sequences. -/
theorem slalom_of_totallyProper {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : TotallyProper N.carrier Q) {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    Slalom N.carrier (N.extend Q hH).carrier := by
  refine slalom_of_hit hH fun c γ _ _ h1 X p D hD hp ↦ ?_
  obtain ⟨q, hq, hd⟩ := ProperPreservation.exists_decides h hD hp
  let S := ZFSet.pairSep (fun n x ↦ ZFSet.pair q (ZFSet.pair n x) ∈ D) ZFSet.omega X
  have hDm := hD.mem
  have hqV : q ∈ N.carrier := trans Q.P_mem hq.mem_left
  have hi {n x} : ZFSet.pair n x ∈ S ↔ ZFSet.pair q (ZFSet.pair n x) ∈ D := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact h
    · intro h
      exact ZFSet.mem_pairSep.mpr ⟨_, (hD.sub _ _ _ h).2.1, _, (hD.sub _ _ _ h).2.2, rfl, h⟩
  refine ⟨q, hq, S, ⟨pairSep_mem (by zfdef) omega_mem hD.set, fun z hz ↦ ?_, fun n ↦ ?_⟩,
    fun n hn s hs ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · have hs : (slice S n).Subsingleton := fun x hx y hy ↦
      hD.uniq _ _ _ _ (hi.mp hx) (hi.mp hy)
    exact (Set.encard_le_one_iff_subsingleton.mpr hs).trans (by exact_mod_cast h1 n)
  · obtain ⟨x, hx⟩ := hd n hn
    exact ⟨s, .refl hs.mem_left, x, hD.down _ _ _ _ hx hs, hi.mpr hx⟩

/-- **Souslin's hypothesis with `non(ℳ) = 𝔡 = ℵ₁` and without partitions, with the profile.**
Alternate the forcing with promises with the poset destroying Souslin trees. The extension `M[G]`
has the slalom property over `M`. -/
theorem exists_noPartition_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (promiseSpec M aleph2In_mem isOrdinal_aleph2In)) (ZFSet.mem_insert _ _)) G)
      (N : CTM.{u}),
      IsGround M.carrier true ∧ Slalom M.carrier (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧ LastStep (M.extend _ hG) N ∧
      (withoutTree power true false false false false false false).Holds N.carrier := by
  obtain ⟨M, G, hG, N, hM, h⟩ := exists_noTree
    (fun M ↦ promiseSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_promise_isPicIn M _ _) (fun M ↦ supplies_promise_addsReal M _ _)
    (fun M hCH hAll G hG ↦ .of_dominating
      (alternate_dominatingNumberEqAleph1In hCH hAll (supplies_promise_givesBounding M _ _)
        (supplies_treePoset_givesBounding _ _) hG)
      (iff_of_false Bool.false_ne_true (not_not_intro
        (souslinFree_meagreUniformityEqAleph1In hCH (supplies_promise_rowPreserving M _ _) hG)))
      (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding
        ((promiseStages_alternate _ _ _).avoiding hCH hAll hG)))) power
  refine ⟨M, G, hG, N, hM, ?_, h⟩
  exact BoundedQSet.slalom_iteration_of_proper
    (allPic_souslinFree (supplies_promise_isPicIn M _ _)).proper (fun γ hγ K hK H hH ↦
      alternate_stage (Φ := fun N Q ↦ ∀ H (hH : IsGeneric Q H),
          Slalom N.carrier (N.extend Q hH).carrier)
        ((supplies_promise_finitelyDecisive M _ _).mono fun _ _ h _ hH ↦ h.slalom hH)
        ((supplies_treePoset_totallyProper _ _).mono fun _ _ h _ hH ↦ slalom_of_totallyProper h hH)
        hγ hK H hH) _ (ZFSet.mem_insert _ _) G hG

/-- **Souslin's hypothesis with `𝔡 = ℵ₁ < non(ℳ)` and without partitions, with the profile.** The
forcing with promises is used at limit stages, wide trees at the other even stages, and the poset
destroying Souslin trees at the odd stages. -/
theorem exists_noPartition_uniformity_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (limitMix (promiseSpec M aleph2In_mem isOrdinal_aleph2In)
          (wideSpec M aleph2In_mem isOrdinal_aleph2In))) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power true false false false true false false).Holds N.carrier :=
  exists_noTree (fun M ↦ limitMix (promiseSpec M aleph2In_mem isOrdinal_aleph2In)
      (wideSpec M aleph2In_mem isOrdinal_aleph2In))
    (fun M ↦ supplies_limitMix (supplies_promise_isPicIn M _ _) (supplies_wide_isPicIn M _ _))
    (fun M ↦ supplies_limitMix (supplies_promise_addsReal M _ _)
      ((supplies_wide_makesMeagre M _ _).mono fun _ _ ↦ addsReal_of_makesMeagre))
    (fun M hCH hAll _ hG ↦ .of_dominating
      (alternate_dominatingNumberEqAleph1In hCH hAll
        (supplies_limitMix (supplies_promise_givesBounding M _ _)
          (supplies_wide_givesBounding M _ _)) (supplies_treePoset_givesBounding _ _) hG)
      (iff_of_true rfl (hAll.not_meagreUniformity hCH hG
        (supplies_wide_makesMeagre M _ _).cofinally_nonlimit))
      (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding
        ((promiseStages_limitMix _ _ _ _).avoiding hCH hAll hG)))) power

/-- **Souslin's hypothesis with `𝔡 = ℵ₁ < non(ℳ)` and with partitions, with the profile.**
Alternate wide trees with the poset destroying Souslin trees. -/
theorem exists_partition_uniformity_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (wideSpec M aleph2In_mem isOrdinal_aleph2In)) (ZFSet.mem_insert _ _)) G)
      (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power true false false false true false true).Holds N.carrier := by
  refine exists_noTree (fun M ↦ wideSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_wide_isPicIn M _ _)
    (fun M ↦ (supplies_wide_makesMeagre M _ _).mono fun _ _ ↦ addsReal_of_makesMeagre)
    (fun M hCH hAll G hG ↦ ?_) power
  obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨Y, hY, hYJ⟩ := h.withParam (nodeCode_mem M)
  have hP := PartitionTight.souslinFree_closedPartitionIn (supplies_wide_isPicIn M _ _) hY
    (PartitionTight.supplies_wide_preservesLines M _ _ hYJ) hG
  exact .of_dominating
    (not_not.mp fun hd ↦ not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd hP)
    (iff_of_true rfl (hAll.not_meagreUniformity hCH hG
      (supplies_wide_makesMeagre M _ _).cofinally_left)) (iff_of_true rfl hP)

end TopologyByExample.Forcing
