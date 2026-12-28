/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.IterationModels
public import TopologyByExample.Forcing.FarRelationRows.Joint
public import TopologyByExample.Forcing.JointProfiles.Iterations
public import TopologyByExample.Forcing.JointProfiles.Reaping
public import TopologyByExample.Forcing.PartitionPromise.Uniformity
public import TopologyByExample.Forcing.Principles.SmallHitting
public import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.FarRelationRows.AfterLimits
import TopologyByExample.Forcing.FarRelationRows.Collapse
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.HittingRows.Iteration
import TopologyByExample.Forcing.Laver.Splitting
import TopologyByExample.Forcing.Miller.Reaping
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.MillerModels.IterationApproximation
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionTight.Sacks
import TopologyByExample.Forcing.PartitionTight.SacksRows
import TopologyByExample.Forcing.PartitionTight.SouslinFree
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.ProperModels.Subgraphs
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.NarrowTests
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.UnseparatedSteps.HechlerSteps

/-!
# Profiles with a joint iterand

For each ground model of the diamond principle with `2^ℵ₁ > ℵ₂` let `J` be a totally proper iterand
with the isomorphism condition which provides the property `Ψ` of the last model, as in
`JointIterand`. We show that models with the property `Ψ` occur with the following profiles without
Souslin trees and `Q`-sets, with `𝔠 = ℵ₂` and either value of `2^ℵ₁ > 𝔠`: those of the iterations of
Cohen, Miller, Sacks, Hechler, Laver, Mathias and filter Miller forcing, of the forcing with
promises, of the posets for narrow sets and for wide trees, and of three iterations which use two of
these posets. If `2^ℵ₁ = 𝔠`, then we need that `Ψ` is kept by the last step.

In the models for Cohen, Miller, Sacks and Hechler forcing and for the forcing with promises, every
increasing `ω₁`-tower has two classes of steps which no set separates.

The models with Laver and Hechler forcing also have small `ω`-hitting
subfamilies. Those with Laver and Mathias forcing satisfy bounded localisation
and Miller grouping. Miller forcing gives all of these conclusions together
with Miller reaping and approximation, and if `2^ℵ₁ = 𝔠`, splitting columns.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect RowHitting ProperPreservation UniverseProfile
open PartitionForcing PartitionForcing.Different PartitionPromise

variable {Ψ : CTM.{u} → Prop}

/-- There is a joint iterand with the property `Ψ` over some ground model with `2^ℵ₁ > ℵ₂`. -/
@[expose] def HasJointIterands (Ψ : CTM.{u} → Prop) : Prop :=
  ∃ M : CTM.{u}, IsGround M.carrier true ∧ ∃ J, JointIterand M J Ψ

/-- The common part of the models with one iterand. -/
private theorem exists_model (h : HasJointIterands Ψ) {s b d c n B P : Bool}
    (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q) (hAr : ∀ M, Supplies (A M) AddsReal)
    (Θ : CTM.{u} → Prop)
    (hΘ : KeptByLastStep Θ)
    (hv : ∀ M : CTM.{u}, CHIn M.carrier → ∀ J, JointIterand M J Ψ → AllPic (withJoint J (A M)) →
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (full (withJoint J (A M))) G),
        InvariantValues (finalModel hG).carrier s b d c n B P ∧ Θ (finalModel hG))
    (power : Bool) (hk : power = true ∨ KeptByLastStep Ψ) :
    ∃ N : CTM.{u}, (withoutTree power s b d c n B P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N ∧ Θ N := by
  obtain ⟨M, hM, J, hJ⟩ := h
  obtain ⟨G, hG, -⟩ := exists_generic M (full (withJoint J (A M))) (ForcingPoset.one_mem_P _)
  have hAll := allPic_souslinFree (hJ.supplies_isPicIn (hA M))
  obtain ⟨h1, h2⟩ := hv M hM.ch J hJ hAll G hG
  obtain ⟨N, hN, hT, h3, h4, h5⟩ := hJ.exists_profile hM hAll (agreesAtLimits_alternate _)
    (hAr M).cofinally_nonlimit (supplies_treePoset_destroys _ _).cofinally_right hG h1 power hk
  exact ⟨N, h3, h4, h5, hΘ _ _ hN hT
    (hAll.continuumEqAleph2In hM.ch hG (hAr M).cofinally_nonlimit) h2⟩

/-- The common part of the models with two iterands. -/
private theorem exists_model_two (h : HasJointIterands Ψ) {s b d c n Bo P : Bool}
    (A B : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q)
    (hB : ∀ M, Supplies (B M) fun N Q ↦ IsPicIn N.carrier Q) (hAr : ∀ M, Supplies (A M) AddsReal)
    (hv : ∀ M : CTM.{u}, CHIn M.carrier → ∀ J, JointIterand M J Ψ →
      AllPic (withJointTwo J (A M) (B M)) → ∀ (G : Set ZFSet.{u})
        (hG : IsGeneric (full (withJointTwo J (A M) (B M))) G),
        InvariantValues (finalModel hG).carrier s b d c n Bo P)
    (power : Bool) (hk : power = true ∨ KeptByLastStep Ψ) :
    ∃ N : CTM.{u}, (withoutTree power s b d c n Bo P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N := by
  obtain ⟨M, hM, J, hJ⟩ := h
  obtain ⟨G, hG, -⟩ := exists_generic M (full (withJointTwo J (A M) (B M)))
    (ForcingPoset.one_mem_P _)
  have hAll := hJ.allPic_two (hA M) (hB M)
  obtain ⟨N, -, -, h3, h4, h5⟩ := hJ.exists_profile hM hAll (agreesAtLimits_alternate _)
    (hAr M).cofinally_nonlimit (supplies_treePoset_destroys _ _).cofinally_not_limitSucc hG
      (hv M hM.ch J hJ hAll G hG) power hk
  exact ⟨N, h3, h4, h5⟩

/-- Drop the trivial additional property. -/
private theorem drop {p : CTM.{u} → Prop} {q r : CTM.{u} → Prop}
    (h : ∃ N : CTM.{u}, p N ∧ q N ∧ r N ∧ True) : ∃ N : CTM.{u}, p N ∧ q N ∧ r N :=
  let ⟨N, h1, h2, h3, _⟩ := h; ⟨N, h1, h2, h3⟩

/-- **Joint iterands for free sequences.** It suffices to have over some ground model with
`2^ℵ₁ > ℵ₂` a totally proper iterand with the isomorphism condition which adds free
sequences for all splitting relations of being far of the model before. -/
theorem hasJointIterands_of_frees
    (h : ∃ M : CTM.{u}, IsGround M.carrier true ∧ ∃ J : CSIterSpec M (aleph2In M.carrier),
      Supplies J (fun N Q ↦ IsPicIn N.carrier Q) ∧
        Supplies J (fun N Q ↦ TotallyProper N.carrier Q) ∧ Supplies J (FreesSplittingFar M)) :
    HasJointIterands fun N : CTM.{u} ↦ SplittingFarHasFreeSequenceIn N.carrier :=
  let ⟨M, hM, J, h1, h2, h3⟩ := h
  ⟨M, hM, J, .of_frees hM.ch h1 h2 h3⟩

variable (h : HasJointIterands Ψ) (power : Bool) (hk : power = true ∨ KeptByLastStep Ψ)

include h hk

/-! ### Models with unseparated steps -/

/-- **Cohen reals.** The profile with `non(ℳ) = ℵ₁ < cov(ℳ)`. -/
theorem exists_cohen_joint : ∃ N : CTM.{u},
    (withoutTree power true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N ∧ UnseparatedStepsIn N.carrier := by
  refine exists_model h (fun M ↦ cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_cohen_isPicIn M _ _) (fun M ↦ supplies_cohen_addsReal M _ _)
    (fun N ↦ UnseparatedStepsIn N.carrier) (fun _ _ hN hT _ ↦ hN.unseparatedStepsIn hT)
    (fun M hCH J hJ hAll G hG ↦ ⟨?_, ?_⟩) power hk
  · have hn := souslinFree_meagreUniformityEqAleph1In hCH (hJ.supplies
      (Φ := fun N Q ↦ RowPreserving N.carrier Q) (fun _ _ h ↦ h.rowPreserving)
        (supplies_cohen_rowPreserving M _ _)) hG
    have hcov := hAll.not_meagreCovering hCH hG (supplies_cohen_addsCohen M _ _).cofinally_nonlimit
    exact .of_small_uniformity hn hcov
  · exact hJ.unseparatedStepsIn hCH (supplies_cohen_isPicIn M _ _)
      ((supplies_cohen_rowPreserving M _ _).mono fun _ _ h ↦ .inl h) hG

/-- The Miller model with all three Miller principles and with the conclusions
of indexed row preservation. -/
theorem exists_miller_joint_principles : ∃ N : CTM.{u},
    (withoutTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧ MillerApproximationIn N.carrier ∧
      SmallHittingIn N.carrier ∧ UnseparatedStepsIn N.carrier ∧
      (power = false → SplittingColumns.SplittingColumnsIn N.carrier) ∧ Ψ N := by
  have hA (M : CTM.{u}) : Supplies (millerIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  refine (exists_model h millerIterSpec hA
    (fun M ↦ supplies_miller.mono fun _ _ h ↦ h ▸ addsReal_miller _)
    (fun N ↦ BoundedLocalizationIn N.carrier ∧ MillerReapingIn N.carrier ∧
      MillerGroupingIn N.carrier ∧ MillerApproximationIn N.carrier ∧ SmallHittingIn N.carrier ∧
      UnseparatedStepsIn N.carrier ∧ SplittingColumns.SmallTestsIn N.carrier)
    (fun _ _ hN hT hc ⟨hb, hr, hg, ha, hs, hu, ht⟩ ↦
      ⟨hN.boundedLocalizationIn hb, hN.millerReapingIn_iff.mpr hr,
        (hN.millerGroupingIn_iff hc).mpr hg, (hN.millerApproximationIn_iff hc).mpr ha,
        (hN.smallHittingIn_iff hc).mpr hs, hN.unseparatedStepsIn hT hu, hN.smallTestsIn hc ht⟩)
    (fun M hCH J hJ hAll G hG ↦ ?_) power hk).imp
    fun _ ⟨hv, hc, hΨ, hb, hr, hg, ha, hs, hu, ht⟩ ↦
      ⟨hv, hc, hb, hr, hg, ha, hs, hu, fun he ↦
        LastStep.splittingColumnsIn_of_holds .refl hc ht hv he, hΨ⟩
  have hi := hJ.supplies (Φ := fun N Q ↦ IndexedRows.RowPreserving N.carrier Q)
    (fun _ _ ↦ IndexedRows.rowPreserving_of_totallyProper)
    SplittingColumns.supplies_miller_rowPreserving
  have hr := hi.mono (Ψ := fun N Q ↦ RowPreserving N.carrier Q)
    fun _ _ ↦ RowPreserving.of_indexed
  have hp : Supplies (millerIterSpec M) PreservesPPoints :=
    supplies_miller.mono fun _ _ h ↦ h ▸ fun _ hu _ hH ↦
      PPointLimit.generates_of_decisions hu (fun _ _ h _ ht ↦ MillerPPoint.decisions hu h ht) hH
  have hl := allLaver_alternate (hJ.supplies (Φ := fun _ Q ↦ HasLaverProperty Q)
    (fun _ _ ↦ hasLaverProperty_of_totallyProper) supplies_miller_hasLaverProperty)
      (supplies_treePoset_hasLaverProperty aleph2In_mem isOrdinal_aleph2In)
  have hc := hAll.chStages hCH
  have hpj := hJ.supplies_isPicIn (hA M)
  exact ⟨.of_miller (souslinFree_meagreUniformityEqAleph1In hCH hr hG)
      (hl.meagreCoveringEqAleph1In hAll.proper hCH hG)
      (hAll.not_dominating hCH hG supplies_miller_addsUnbounded.cofinally_nonlimit),
    hl.boundedLocalizationIn hAll hCH hG,
    souslinFree_reaping hCH hpj (hJ.supplies (fun _ _ h ↦ h.preservesPPoints) hp) hG,
    hc.millerGroupingIn hG (hJ.afterLimits hG supplies_miller_addsGrouping),
    hc.millerApproximationIn hl hG (hJ.afterLimits hG supplies_miller_addsPredictor),
    souslinFree_smallHittingIn hCH hpj (hr.mono fun _ _ h ↦ h _) hG,
    hJ.unseparatedStepsIn hCH (hA M)
      (supplies_miller.mono fun _ _ h ↦ h ▸ .inl rowPreserving_miller) hG,
    SplittingColumns.smallTestsIn_souslinFree hpj hi hCH hG⟩

/-- **Miller reals.** The profile with `cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`. -/
theorem exists_miller_joint : ∃ N : CTM.{u},
    (withoutTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N ∧ UnseparatedStepsIn N.carrier :=
  (exists_miller_joint_principles h power hk).imp
    fun _ ⟨hp, hc, _, _, _, _, _, hu, _, hΨ⟩ ↦ ⟨hp, hc, hΨ, hu⟩

/-- **Sacks reals.** The profile with `𝔡 = non(ℳ) = ℵ₁` and a partition of Cantor space into `ℵ₁`
closed sets. -/
theorem exists_sacks_joint : ∃ N : CTM.{u},
    (withoutTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N ∧ UnseparatedStepsIn N.carrier := by
  have hA (M : CTM.{u}) : Supplies (sacksIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks
  have hr (M : CTM.{u}) : Supplies (sacksIterSpec M) fun N Q ↦ RowPreserving N.carrier Q :=
    supplies_sacks.mono fun _ _ h ↦ h ▸ PartitionTight.rowPreserving_sacks
  refine exists_model h sacksIterSpec hA
    (fun M ↦ supplies_sacks.mono fun _ _ h ↦ h ▸ addsReal_sacks _)
    (fun N ↦ UnseparatedStepsIn N.carrier) (fun _ _ hN hT _ ↦ hN.unseparatedStepsIn hT)
    (fun M hCH J hJ hAll G hG ↦ ⟨.of_sacks ?_ ?_, ?_⟩) power hk
  · exact souslinFree_meagreUniformityEqAleph1In hCH (hJ.supplies
      (Φ := fun N Q ↦ RowPreserving N.carrier Q) (fun _ _ h ↦ h.rowPreserving) (hr M)) hG
  · obtain ⟨C, B, A, e, X, hL⟩ := PartitionQSet.exists_lines hCH
    exact PartitionTight.souslinFree_closedPartitionIn (hJ.supplies_isPicIn (hA M)) hL
      (hJ.supplies (Φ := fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C
        (PartitionTight.Index M.carrier) B X)
        (fun _ _ ↦ PartitionTight.preservesLines_of_totallyProper)
        (supplies_sacks.mono fun N _ hQ ↦ hQ ▸ PartitionTight.preservesLines_sacksPoset
          fun θ N' hN hX ↦ (hL.params N.carrier θ N' hN hX).2.2)) hG
  · exact hJ.unseparatedStepsIn hCH (hA M) ((hr M).mono fun _ _ h ↦ .inl h) hG

/-- Hechler reals with small `ω`-hitting subfamilies and unseparated steps. -/
theorem exists_hechler_joint_hitting : ∃ N : CTM.{u},
    (withoutTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SmallHittingIn N.carrier ∧
      UnseparatedStepsIn N.carrier ∧ Ψ N := by
  refine (exists_model h (fun M ↦ hechlerSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_hechler_isPicIn M _ _) (fun M ↦ supplies_hechler_addsReal M _ _)
    (fun N ↦ SmallHittingIn N.carrier ∧ UnseparatedStepsIn N.carrier)
    (fun _ _ hN hT hc ⟨hs, hu⟩ ↦
      ⟨(hN.smallHittingIn_iff hc).mpr hs, hN.unseparatedStepsIn hT hu⟩)
    (fun M hCH J hJ hAll G hG ↦ ?_) power hk).imp
    fun _ ⟨hp, hc, hΨ, hs, hu⟩ ↦ ⟨hp, hc, hs, hu, hΨ⟩
  have hcov := hAll.not_meagreCovering hCH hG
    (supplies_hechler_addsCohen M _ _).cofinally_nonlimit
  have hb := hAll.not_bounding hCH hG (supplies_hechler_addsDominating M _ _).cofinally_nonlimit
  have hs := souslinFree_smallHittingIn hCH
    (hJ.supplies_isPicIn (supplies_hechler_isPicIn M aleph2In_mem isOrdinal_aleph2In))
    (hJ.supplies (Φ := fun N Q ↦ RowPreservingFor N.carrier Q tailRows)
      (fun _ _ h ↦ h.rowPreserving _) (supplies_hechler_rowPreservingFor _ _)) hG
  exact ⟨.of_hechler hs.splittingNumberEqAleph1In hb hcov, hs,
    hJ.unseparatedStepsIn hCH (supplies_hechler_isPicIn M _ _)
      ((FarQSetRows.supplies_hechler_hasLinkedColouring _ _).mono fun _ _ h ↦ .inr h) hG⟩

/-- **Hechler reals.** The profile with `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`. -/
theorem exists_hechler_joint : ∃ N : CTM.{u},
    (withoutTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N ∧ UnseparatedStepsIn N.carrier :=
  (exists_hechler_joint_hitting h power hk).imp fun _ ⟨hp, hc, _, hu, hΨ⟩ ↦ ⟨hp, hc, hΨ, hu⟩

/-- **Forcing with promises.** The profile with `𝔡 = non(ℳ) = ℵ₁` and without partitions of Cantor
space into `ℵ₁` closed sets. -/
theorem exists_promise_joint : ∃ N : CTM.{u},
    (withoutTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N ∧ UnseparatedStepsIn N.carrier := by
  refine exists_model h (fun M ↦ promiseSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_promise_isPicIn M _ _) (fun M ↦ supplies_promise_addsReal M _ _)
    (fun N ↦ UnseparatedStepsIn N.carrier) (fun _ _ hN hT _ ↦ hN.unseparatedStepsIn hT)
    (fun M hCH J hJ hAll G hG ↦ ⟨.of_dominating ?_ ?_ ?_, ?_⟩) power hk
  · exact alternate_dominatingNumberEqAleph1In hCH hAll (hJ.supplies (Φ := GivesBounding)
      (fun _ _ ↦ givesBounding_of_totallyProper) (supplies_promise_givesBounding M _ _))
        (supplies_treePoset_givesBounding _ _) hG
  · exact iff_of_false Bool.false_ne_true (not_not_intro (souslinFree_meagreUniformityEqAleph1In
      hCH (hJ.supplies (Φ := fun N Q ↦ RowPreserving N.carrier Q) (fun _ _ h ↦ h.rowPreserving)
        (supplies_promise_rowPreserving M _ _)) hG))
  · exact iff_of_false Bool.false_ne_true (BoundedQSet.not_closedPartitionIn_of_avoiding
      ((promiseStages_nonlimit _ _ _ _).avoiding hCH hAll hG))
  · exact hJ.unseparatedStepsIn hCH (supplies_promise_isPicIn M _ _)
      ((supplies_promise_rowPreserving M _ _).mono fun _ _ h ↦ .inl h) hG

/-! ### Other models -/

/-- Laver reals with bounded localisation and small `ω`-hitting subfamilies. -/
theorem exists_laver_joint_hitting : ∃ N : CTM.{u},
    (withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      SmallHittingIn N.carrier ∧ MillerGroupingIn N.carrier ∧ Ψ N := by
  have hA (M : CTM.{u}) : Supplies (laverIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver
  have hr (M : CTM.{u}) : Supplies (laverIterSpec M) AddsReal :=
    supplies_laver.mono fun _ _ h ↦ h ▸ addsReal_laver _
  refine (exists_model h laverIterSpec hA hr
    (fun N ↦ BoundedLocalizationIn N.carrier ∧ SmallHittingIn N.carrier ∧
      MillerGroupingIn N.carrier)
    (fun _ _ hN _ hc ⟨hl, hs, hg⟩ ↦ ⟨hN.boundedLocalizationIn hl,
      (hN.smallHittingIn_iff hc).mpr hs, (hN.millerGroupingIn_iff hc).mpr hg⟩)
    (fun M hCH J hJ hAll G hG ↦ ?_) power hk).imp
    fun _ ⟨hp, hc, hΨ, hl, hs, hg⟩ ↦ ⟨hp, hc, hl, hs, hg, hΨ⟩
  have hs := souslinFree_smallHittingIn hCH (hJ.supplies_isPicIn (hA M))
    (hJ.supplies (Φ := fun N Q ↦ RowPreservingFor N.carrier Q tailRows)
      (fun _ _ h ↦ h.rowPreserving _) supplies_laver_rowPreservingFor) hG
  have hl := allLaver_alternate (hJ.supplies (Φ := fun _ Q ↦ HasLaverProperty Q)
    (fun _ _ ↦ hasLaverProperty_of_totallyProper) supplies_laver_hasLaverProperty)
      (supplies_treePoset_hasLaverProperty aleph2In_mem isOrdinal_aleph2In)
  exact ⟨.of_laver hs.splittingNumberEqAleph1In
      (hAll.not_bounding hCH hG supplies_laver_addsDominating.cofinally_nonlimit)
      (hl.borelIn hAll hCH supplies_laver_addsAvoiding.cofinally_nonlimit hG),
    hl.boundedLocalizationIn hAll hCH hG, hs,
    (hAll.chStages hCH).millerGroupingIn hG (hJ.afterLimits hG supplies_laver_addsGrouping)⟩

/-- **Laver reals.** The profile with `𝔰 = ℵ₁ < 𝔟` and Borel's conjecture. -/
theorem exists_laver_joint : ∃ N : CTM.{u},
    (withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N :=
  (exists_laver_joint_hitting h power hk).imp fun _ ⟨hp, hc, _, _, _, hΨ⟩ ↦ ⟨hp, hc, hΨ⟩

/-- Mathias reals with bounded localisation. -/
theorem exists_mathias_joint_localization : ∃ N : CTM.{u},
    (withoutTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier ∧ Ψ N := by
  have hA (M : CTM.{u}) : Supplies (mathiasIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias
  refine (exists_model h mathiasIterSpec hA
    (fun M ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
    (fun N ↦ BoundedLocalizationIn N.carrier ∧ MillerGroupingIn N.carrier)
    (fun _ _ hN _ hc ⟨hl, hg⟩ ↦
      ⟨hN.boundedLocalizationIn hl, (hN.millerGroupingIn_iff hc).mpr hg⟩)
    (fun M hCH J hJ hAll G hG ↦ ?_) power hk).imp
    fun _ ⟨hp, hc, hΨ, hl, hg⟩ ↦ ⟨hp, hc, hl, hg, hΨ⟩
  have hl := allLaver_alternate (hJ.supplies (Φ := fun _ Q ↦ HasLaverProperty Q)
    (fun _ _ ↦ hasLaverProperty_of_totallyProper) supplies_mathias_hasLaverProperty)
      (supplies_treePoset_hasLaverProperty aleph2In_mem isOrdinal_aleph2In)
  exact ⟨.of_mathias (hAll.not_splitting hCH hG supplies_mathias_addsUnsplit.cofinally_nonlimit)
      (hAll.not_bounding hCH hG supplies_mathias_addsDominating.cofinally_nonlimit)
      (hl.borelIn hAll hCH supplies_mathias_addsAvoiding.cofinally_nonlimit hG),
    hl.boundedLocalizationIn hAll hCH hG,
    (hAll.chStages hCH).millerGroupingIn hG (hJ.afterLimits hG
      (supplies_mathias.mono fun N _ h ↦ h ▸ addsGrouping_mathias N))⟩

/-- **Mathias reals.** The profile with `𝔰, 𝔟 > ℵ₁` and Borel's conjecture. -/
theorem exists_mathias_joint : ∃ N : CTM.{u},
    (withoutTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N :=
  (exists_mathias_joint_localization h power hk).imp fun _ ⟨hp, hc, _, _, hΨ⟩ ↦ ⟨hp, hc, hΨ⟩

/-- **Filter Miller forcing.** The profile with `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`. -/
theorem exists_filterMiller_joint : ∃ N : CTM.{u},
    (withoutTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N := by
  refine drop (exists_model h FilterMiller.iterSpec (fun _ ↦ FilterMiller.supplies_isPicIn)
    (fun _ ↦ FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal)
    (fun _ ↦ True) (fun _ _ _ _ _ _ ↦ trivial)
    (fun M hCH J hJ hAll G hG ↦ ⟨?_, trivial⟩) power hk)
  have hs := hAll.not_splitting hCH hG FilterMiller.supplies_addsUnsplit.cofinally_nonlimit
  have hr := souslinFree_reaping hCH (hJ.supplies_isPicIn FilterMiller.supplies_isPicIn)
    (hJ.supplies (Φ := PreservesPPoints) (fun _ _ h ↦ h.preservesPPoints)
      FilterMiller.supplies_preservesPPoints) hG
  exact .of_reaping hs hr

/-- **Narrow sets.** The profile with `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`. -/
theorem exists_narrow_joint : ∃ N : CTM.{u},
    (withoutTree power true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N := by
  refine drop (exists_model h (fun M ↦ narrowSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_narrow_isPicIn M _ _) (fun M ↦ supplies_narrow_addsReal M _ _)
    (fun _ ↦ True) (fun _ _ _ _ _ _ ↦ trivial)
    (fun M hCH J hJ hAll G hG ↦ ⟨?_, trivial⟩) power hk)
  have hcov := hAll.not_meagreCovering hCH hG (supplies_narrow_addsCohen M _ _).cofinally_nonlimit
  have hn := hAll.not_meagreUniformity hCH hG
    (supplies_narrow_makesMeagre M _ _).cofinally_nonlimit
  obtain ⟨p, hpM, hp⟩ := exists_tripleCode (V := M.carrier)
  obtain ⟨hb, hs⟩ := bounding_splitting_alternate_treePoset _ _ hCH
    (hJ.supplies_isPicIn (supplies_narrow_isPicIn M aleph2In_mem isOrdinal_aleph2In)) hpM hp
    (hJ.supplies (fun _ _ h ↦ RowPreservingFor.on (h.rowPreserving _))
      (supplies_narrow_rowPreservingOn M _ _ hpM hp))
    hG
  exact .of_iteratedRandom hs hb hcov hn

/-- **Wide trees.** The profile with `𝔡 = ℵ₁ < non(ℳ)` and a partition of Cantor space into `ℵ₁`
closed sets. -/
theorem exists_wide_joint : ∃ N : CTM.{u},
    (withoutTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N := by
  refine drop (exists_model h (fun M ↦ wideSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_wide_isPicIn M _ _)
    (fun M ↦ (supplies_wide_makesMeagre M _ _).mono fun _ _ ↦ addsReal_of_makesMeagre)
    (fun _ ↦ True) (fun _ _ _ _ _ _ ↦ trivial)
    (fun M hCH J hJ hAll G hG ↦ ⟨?_, trivial⟩) power hk)
  obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨Y, hY, hYJ⟩ := h.withParam (nodeCode_mem M)
  have hP := PartitionTight.souslinFree_closedPartitionIn
    (hJ.supplies_isPicIn (supplies_wide_isPicIn M _ _)) hY
    (hJ.supplies (Φ := fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C
        (PartitionTight.Index M.carrier) B Y)
      (fun _ _ ↦ PartitionTight.preservesLines_of_totallyProper)
      (PartitionTight.supplies_wide_preservesLines M _ _ hYJ)) hG
  exact .of_dominating
    (not_not.mp fun hd ↦ not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd hP)
    (iff_of_true rfl (hAll.not_meagreUniformity hCH hG
      (supplies_wide_makesMeagre M _ _).cofinally_nonlimit)) (iff_of_true rfl hP)

/-! ### Models with two iterands -/

/-- **Mathias and Cohen reals.** The profile with `𝔰, 𝔟, cov(ℳ) > ℵ₁`. -/
theorem exists_mathias_cohen_joint : ∃ N : CTM.{u},
    (withoutTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N := by
  refine exists_model_two h mathiasIterSpec
    (fun M ↦ cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
    (fun M ↦ supplies_cohen_isPicIn M _ _)
    (fun M ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
    (fun M hCH J hJ hAll G hG ↦ ?_) power hk
  have hb := hAll.not_bounding hCH hG supplies_mathias_addsDominating.cofinally_nonlimit
  have hs := hAll.not_splitting hCH hG supplies_mathias_addsUnsplit.cofinally_nonlimit
  have hcov := hAll.not_meagreCovering hCH hG (supplies_cohen_addsCohen M _ _).cofinally_limitSucc
  exact .of_allLarge hs hb hcov

/-- **Filter Miller forcing and Cohen reals.** The profile with `𝔟 = ℵ₁ < 𝔰, cov(ℳ)`. -/
theorem exists_filterMiller_cohen_joint : ∃ N : CTM.{u},
    (withoutTree power false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N := by
  refine exists_model_two h FilterMiller.iterSpec
    (fun M ↦ cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun _ ↦ FilterMiller.supplies_isPicIn) (fun M ↦ supplies_cohen_isPicIn M _ _)
    (fun _ ↦ FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal)
    (fun M hCH J hJ hAll G hG ↦ ?_) power hk
  have hs := hAll.not_splitting hCH hG FilterMiller.supplies_addsUnsplit.cofinally_nonlimit
  have hcov := hAll.not_meagreCovering hCH hG (supplies_cohen_addsCohen M _ _).cofinally_limitSucc
  have hb := csIter_bounding hCH hAll.proper isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦
    hJ.stages_two (Φ := fun N Q ↦ RowPreservingOn N.carrier Q columnRows lowerRight)
      (fun _ _ h ↦ RowPreservingFor.on (h.rowPreserving _))
      (FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸
        FilterMiller.fmPoset_rowPreservingOn directedRows lowerRight_mem)
      ((supplies_cohen_rowPreserving M _ _).mono fun _ _ h ↦ RowPreservingFor.on (h _)) hγ hK)
    (ZFSet.mem_insert _ _) hG
  exact .of_bounding hs hb (iff_of_true rfl hcov)

/-- **Forcing with promises and wide trees.** The profile with `𝔡 = ℵ₁ < non(ℳ)` and without
partitions of Cantor space into `ℵ₁` closed sets. -/
theorem exists_promise_wide_joint : ∃ N : CTM.{u},
    (withoutTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N := by
  refine exists_model_two h (fun M ↦ promiseSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ wideSpec M aleph2In_mem isOrdinal_aleph2In)
    (fun M ↦ supplies_promise_isPicIn M _ _) (fun M ↦ supplies_wide_isPicIn M _ _)
    (fun M ↦ supplies_promise_addsReal M _ _)
    (fun M hCH J hJ hAll G hG ↦ .of_dominating ?_ ?_ ?_) power hk
  · exact (bounding_iteration hAll.proper (fun _ hγ _ hK _ hH ↦ hJ.stages_two
      (Φ := GivesBounding) (fun _ _ ↦ givesBounding_of_totallyProper)
      (supplies_promise_givesBounding M _ _) (supplies_wide_givesBounding M _ _) hγ hK _ hH) _
      (ZFSet.mem_insert _ _) G hG).dominatingNumberEqAleph1In
        (subset_genericExtension _ hG.one_mem) hCH
          (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG)
  · exact iff_of_true rfl (hAll.not_meagreUniformity hCH hG
      (supplies_wide_makesMeagre M _ _).cofinally_limitSucc)
  · exact iff_of_false Bool.false_ne_true (BoundedQSet.not_closedPartitionIn_of_avoiding
      ((promiseStages_nonlimit _ _ _ _).avoiding hCH hAll hG))

end TopologyByExample.Forcing.FarRelationRows
