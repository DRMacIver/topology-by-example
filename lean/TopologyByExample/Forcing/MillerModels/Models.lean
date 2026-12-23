/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Iterations
public import TopologyByExample.Forcing.MillerModels.Souslin
public import TopologyByExample.Forcing.MillerModels.SouslinHitting
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.CoherentTree.Models
import TopologyByExample.Forcing.Examples.LaverModel
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.Laver.Splitting
import TopologyByExample.Forcing.LaverHitting.Model
import TopologyByExample.Forcing.Miller.Model
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.MillerModels.Grouping
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Miller's principles and small hitting families with full profiles

The last step of several constructions of universes forces with a Souslin tree. It keeps Miller
reaping, Miller grouping, Miller approximation and the existence of small `ω`-hitting subfamilies.
So these principles hold together with the full profiles:

* small hitting in the Laver model,
* Miller reaping, grouping and approximation in the Miller model,
* Miller grouping in the models with `2^ℵ₁ = 𝔠` in which the tower number is large before the last
  step, with a Souslin tree and without one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation UniverseProfile

/-- The model `N` is `W`, or an extension of `W` by a Souslin tree. -/
inductive TreeStep (W : CTM.{u}) : CTM.{u} → Prop
  | refl : TreeStep W W
  | souslinTree {S : ZFSet.{u}} (hS : S ∈ W.carrier) (hT : IsBinarySouslinTreeIn W.carrier S)
      {G : Set ZFSet.{u}} (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) :
      TreeStep W (W.extend _ hG)

namespace TreeStep

variable {W N : CTM.{u}}

/-- Forcing with a Souslin tree is one of the possible last steps. -/
theorem lastStep (h : TreeStep W N) : LastStep W N := by
  cases h with
  | refl => exact .refl
  | souslinTree hS hT hG => exact .souslinTree hS hT hG

/-- The last step does not change Miller reaping. -/
theorem millerReapingIn_iff (h : TreeStep W N) :
    MillerReapingIn N.carrier ↔ MillerReapingIn W.carrier := by
  cases h with
  | refl => rfl
  | souslinTree hS hT hG => exact souslinTree_millerReapingIn_iff W hS hT hG

/-- The last step does not change Miller grouping. -/
theorem millerGroupingIn_iff (h : TreeStep W N) :
    MillerGroupingIn N.carrier ↔ MillerGroupingIn W.carrier := by
  cases h with
  | refl => rfl
  | souslinTree hS hT hG => exact souslinTree_millerGroupingIn_iff W hS hT hG

/-- The last step does not change Miller approximation. -/
theorem millerApproximationIn_iff (h : TreeStep W N) :
    MillerApproximationIn N.carrier ↔ MillerApproximationIn W.carrier := by
  cases h with
  | refl => rfl
  | souslinTree hS hT hG => exact souslinTree_millerApproximationIn_iff W hS hT hG

/-- The last step does not change whether every `ω`-hitting family has a small `ω`-hitting
subfamily. -/
theorem smallHittingIn_iff (h : TreeStep W N) :
    SmallHittingIn N.carrier ↔ SmallHittingIn W.carrier := by
  cases h with
  | refl => rfl
  | souslinTree hS hT hG => exact souslinTree_smallHittingIn_iff W hS hT hG

end TreeStep

/-- Two Souslin trees with ccc product give an extension by a Souslin tree without uncountable
`Q`-sets. -/
theorem SouslinPairIn.exists_treeStep (W : CTM.{u}) (h : SouslinPairIn W.carrier) :
    ∃ N, TreeStep W N ∧ RemovesQSets W.carrier N.carrier := by
  obtain ⟨S, T, hS, hT, hSS, hTT, hc⟩ := h
  obtain ⟨G, hG, -⟩ := exists_generic W (b3SouslinTreePoset S hS hSS) (ForcingPoset.one_mem_P _)
  exact ⟨W.extend _ hG, .souslinTree hS hSS hG, {
    ch := souslinTree_chIn_iff W hS hSS hG
    power := souslinTree_powerAleph1EqContinuumIn_iff W hS hSS hG
    splitting := souslinTree_splittingNumberEqAleph1In_iff W hS hSS hG
    tower := souslinTree_towerNumberEqAleph1In W hS hSS hG
    bounding := souslinTree_boundingNumberEqAleph1In_iff W hS hSS hG
    dominating := souslinTree_dominatingNumberEqAleph1In_iff W hS hSS hG
    covering := souslinTree_meagreCoveringEqAleph1In_iff W hS hSS hG
    uniformity := souslinTree_meagreUniformityEqAleph1In_iff W hS hSS hG
    noQSet := souslinTree_not_existsQSetIn W hS hSS hG
    not_borel := fun h h' ↦ h (borelIn_of_souslinTree W hS hSS hG h')
    borel := fun hb h ↦ souslinTree_borelIn W hS hSS hG h hb
    souslin := ⟨T, subset_genericExtension _ hG.one_mem hT,
      b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree W _ hT hTT hc hG⟩
    partition := souslinTree_closedPartitionIn W hS hSS hG }⟩

namespace UniverseProfile

variable {s b d c n B P : Bool}

/-- A model with a pair of Souslin trees whose product is ccc has the profile of its cell after
forcing with one of the trees. -/
theorem exists_treeStep_of_pair (W : CTM.{u})
    (h : (withTree false s b d c n B P).Cell W.carrier) (hT : SouslinPairIn W.carrier)
    (hB : B = true → b = true) (hP : P = false → d = true) :
    ∃ N, TreeStep W N ∧ (withTree false s b d c n B P).Holds N.carrier := by
  obtain ⟨N, hWN, hN⟩ := hT.exists_treeStep
  refine ⟨N, hWN, (h.removesQSets hN hB fun hv ↦ ?_).holds hN.souslin hN.noQSet
    (tower hN.noQSet) rfl rfl rfl rfl⟩
  exact not_closedPartitionIn_of_not_dominatingNumberEqAleph1In fun hd ↦
    h.largeDominating.mp (hP hv) (hN.dominating.mp hd)

end UniverseProfile

/-- Let `W` be the last model of an iteration over a ground model which preserves Souslin trees and
satisfies `𝔠 = ℵ₂`. Then `W`, or its extension by a Souslin tree, has the profile given by the
invariants of `W`. -/
theorem exists_treeStep_of_iteration {power s b d c n B P : Bool} {M : CTM.{u}}
    (hM : IsGround M.carrier power) {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S)
    (hSt : ∀ γ P L, S.stageB γ P L = laverNiceB M.carrier P L)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hT : ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
      IsBinarySouslinTreeIn (M.extend _ hG).carrier T)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier)
    (hv : InvariantValues (M.extend _ hG).carrier s b d c n B P)
    (hB : B = true → b = true) (hP : P = false → d = true) :
    ∃ N, TreeStep (M.extend _ hG) N ∧ (withTree power s b d c n B P).Holds N.carrier := by
  obtain ⟨W, hW, hWT, hN⟩ := diamondIn_exists_souslinPair_code hM.diamond
  have hsub := subset_genericExtension _ hG.one_mem
  cases power
  · obtain ⟨h1, -, -⟩ := csIter_cardinal_upper_bounds _ (hAll.aleph2CC hM.ch) hSt
      (hAll.isProper_stage (ZFSet.mem_insert _ _)) (hM.gch rfl) hG
    have hp : PowerAleph1EqContinuumIn (M.extend _ hG).carrier :=
      hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
        h1 hc.1
    exact exists_treeStep_of_pair _ (hv.cell_withTree false hc (by simp [hp]))
      (hN _ hsub (iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG) (hT W hW hWT)) hB hP
  · exact ⟨_, .refl, holds_of_power (hv.cell_withTree true hc
      (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hM.ch hG (hM.large rfl))))
      ⟨W, hsub hW, hT W hW hWT⟩⟩

namespace UniverseProfile

/-- The profile of the Laver model is realised with `𝔠 = ℵ₂`, bounded localisation, and small
`ω`-hitting subfamilies of all `ω`-hitting families. -/
theorem exists_laver_tree_smallHitting (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      SmallHittingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  have hCH := hM.ch
  have hc : ContinuumEqAleph2In (M.extend _ hG).carrier :=
    ⟨laverIter_aleph2_injects_powerset_omega M hCH hG,
      csIter_continuum_le _ hCH (laverIterSpec_allProper M) (laverIterSpec_isoFixed M) hG⟩
  have hS := smallHittingIn_laver M hCH hG
  have hv := InvariantValues.of_laver hS.splittingNumberEqAleph1In
    (not_boundingNumberEqAleph1In_laver M hCH hG)
    (.of_sparseAgreement (sparseAgreementIn_laver M hCH hG))
  obtain ⟨N, hN, h⟩ := exists_treeStep_of_iteration hM allPic_laver (fun _ _ _ ↦ rfl) hG
    (fun T hT hTS ↦ laverIter_preserves_binarySouslinTree M hT hTS hG) hc hv (by simp) (by simp)
  exact ⟨N, h, hN.lastStep.continuumEqAleph2In hc,
    hN.lastStep.boundedLocalizationIn (boundedLocalizationIn_laver hCH hG),
    hN.smallHittingIn_iff.mpr hS⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, with `2^ℵ₁ = 𝔠 = ℵ₂`, bounded localisation and
small hitting families. -/
theorem realised_laver_smallHitting :
    ∃ N : CTM.{u}, (withTree false true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      SmallHittingIn N.carrier :=
  exists_laver_tree_smallHitting false

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, with `2^ℵ₁ > 𝔠 = ℵ₂`, bounded localisation and
small hitting families. -/
theorem realised_laver_power_smallHitting :
    ∃ N : CTM.{u}, (withTree true true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      SmallHittingIn N.carrier :=
  exists_laver_tree_smallHitting true

/-- The profile of the Miller model is realised with `𝔠 = ℵ₂`, bounded localisation, and Miller
reaping, grouping and approximation. -/
theorem exists_miller_tree_principles (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  have hCH := hM.ch
  have hp := millerPrinciplesIn_miller M hCH hG
  have hc : ContinuumEqAleph2In (M.extend _ hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      hp.2.2.not_chIn,
      csIter_continuum_le _ hCH (millerIterSpec_allProper M) (millerIterSpec_isoFixed M) hG⟩
  have hv := InvariantValues.of_miller (miller_meagreUniformityEqAleph1In M hCH hG)
    hp.1.meagreCoveringEqAleph1In hp.2.2.not_dominatingNumberEqAleph1In
  obtain ⟨N, hN, h⟩ := exists_treeStep_of_iteration hM allPic_miller (fun _ _ _ ↦ rfl) hG
    (fun T hT hTS ↦ millerIter_preserves_binarySouslinTree M hT hTS hG) hc hv (by simp) (by simp)
  exact ⟨N, h, hN.lastStep.continuumEqAleph2In hc,
    hN.lastStep.boundedLocalizationIn (boundedLocalizationIn_miller hCH hG),
    hN.millerReapingIn_iff.mpr hp.1, hN.millerGroupingIn_iff.mpr hp.2.1,
    hN.millerApproximationIn_iff.mpr hp.2.2⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with `2^ℵ₁ = 𝔠 = ℵ₂`, bounded localisation and Miller's
three principles. -/
theorem realised_miller_principles :
    ∃ N : CTM.{u}, (withTree false true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier :=
  exists_miller_tree_principles false

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with `2^ℵ₁ > 𝔠 = ℵ₂`, bounded localisation and Miller's
three principles. -/
theorem realised_miller_power_principles :
    ∃ N : CTM.{u}, (withTree true true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier :=
  exists_miller_tree_principles true

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠 = ℵ₂`, a Souslin tree, no uncountable `Q`-set
and Miller grouping. -/
theorem realised_all_large_grouping :
    ∃ N : CTM.{u}, (withTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨M, ⟨W, hW, hWT, hN⟩, hc, hp, hMA, hCH, ht, hb⟩ := exists_ctm_sigmaCentred_souslinPair.{u}
  have hcov := martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH
  have hs := mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  obtain ⟨N, hMN, h⟩ := exists_treeStep_of_pair M
    (s := false) (b := true) (d := true) (c := true) (n := true) (B := false) (P := false)
    (by constructor <;> simp [withTree, *]) (hN M.carrier subset_rfl rfl hWT) (by simp) (by simp)
  exact ⟨N, h, hMN.lastStep.continuumEqAleph2In hc,
    hMN.millerGroupingIn_iff.mpr (millerGroupingIn_of_not_towerNumberEqAleph1In ht)⟩

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠 = ℵ₂`, no Souslin tree, no uncountable `Q`-set
and Miller grouping. The proof follows `CoherentTree.exists_ctm_noSouslin_noQSet`. -/
theorem realised_all_large_noTree_grouping :
    ∃ N : CTM.{u}, (withoutTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨W, S, hS, hT, hco, hMA, hCH, hc, hp⟩ :=
    CoherentTree.exists_ctm_martinAxiomFor_coherent.{u}
  have hMAs : b3MAaleph1SigmaCentred W.carrier := fun Q hQ ↦
    hMA Q (b3_prod_hasCCC_of_sigmaCentred Q _ hQ (b3SouslinTreePoset_hasCCC S hS hT))
  have hSC := b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMAs hc
  have ht : ¬ TowerNumberEqAleph1In W.carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
        (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hSC))
  obtain ⟨G, hG, -⟩ := exists_generic W (b3SouslinTreePoset S hS hT) (ForcingPoset.one_mem_P _)
  have hWN : TreeStep W (W.extend _ hG) := .souslinTree hS hT hG
  have hcN := hWN.lastStep.continuumEqAleph2In hc
  have h0 := continuumEqAleph2In_implies_not_chIn hcN
  have hpN := (souslinTree_powerAleph1EqContinuumIn_iff W hS hT hG).mpr hp
  have hs := mt (souslinTree_splittingNumberEqAleph1In_iff W hS hT hG).mp
    (mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht)
  have hb := mt (souslinTree_boundingNumberEqAleph1In_iff W hS hT hG).mp
    (b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMAs)
  have hcov := mt (souslinTree_meagreCoveringEqAleph1In_iff W hS hT hG).mp
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hSC hCH)
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨_, holds_withoutTree (by constructor <;> simp [withoutTree, withTree, *])
    (CoherentTree.not_existsBinarySouslinTreeIn W hS hT hco hMA hG)
    (souslinTree_not_existsQSetIn W hS hT hG), hcN,
    hWN.millerGroupingIn_iff.mpr (millerGroupingIn_of_not_towerNumberEqAleph1In ht)⟩

end UniverseProfile

end TopologyByExample.Forcing
