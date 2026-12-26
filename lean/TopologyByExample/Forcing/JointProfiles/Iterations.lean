/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LaverModel
public import TopologyByExample.Forcing.Mathias.Model
public import TopologyByExample.Forcing.Miller.Uniformity
public import TopologyByExample.Forcing.ShortIteration.Model
public import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.Bridge.BorelIn
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Laver.Splitting
import TopologyByExample.Forcing.PartitionTight.SacksRows
import TopologyByExample.Forcing.PartitionTight.SouslinFree
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# The Laver, Mathias, Miller and Sacks models with their profiles

For each of the four forcings there are models of the diamond principle whose extension by the
iteration of length `ω₂` has the known profile after at most one more step, which forces with a
Souslin tree or collapses the power set of `ω₁`. The theorems give the ground model, the generic
filter and the last model together. So all principles which are known in the iteration and are kept
by the last step hold in one model with the full profile. The iterations which alternate with the
poset destroying Souslin trees are treated in the same way.

The parameter `power` says whether `2^ℵ₁ > 𝔠` in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation UniverseProfile

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- The iterands of the Laver iteration satisfy the isomorphism condition. -/
theorem allPic_laver : AllPic (laverIterSpec M) :=
  (supplies_laver.mono (Φ := fun N Q ↦ Q = laverPoset N.carrier)
    (Ψ := fun N Q ↦ IsPicIn N.carrier Q) fun _ _ h ↦ h ▸ isPicIn_laver).stage

/-- The iterands of the Mathias iteration satisfy the isomorphism condition. -/
theorem allPic_mathias : AllPic (mathiasIterSpec M) :=
  (supplies_mathias.mono (Φ := fun N Q ↦ Q = mathiasPoset N.carrier)
    (Ψ := fun N Q ↦ IsPicIn N.carrier Q) fun _ _ h ↦ h ▸ isPicIn_mathias).stage

/-- The iterands of the Miller iteration satisfy the isomorphism condition. -/
theorem allPic_miller : AllPic (millerIterSpec M) :=
  (supplies_miller.mono (Φ := fun N Q ↦ Q = millerPoset N.carrier)
    (Ψ := fun N Q ↦ IsPicIn N.carrier Q) fun _ _ h ↦ h ▸ isPicIn_miller).stage

/-- The iterands of the Sacks iteration satisfy the isomorphism condition. -/
theorem allPic_sacks : AllPic (sacksIterSpec M) :=
  (supplies_sacks.mono (Φ := fun N Q ↦ Q = sacksPoset N.carrier)
    (Ψ := fun N Q ↦ IsPicIn N.carrier Q) fun _ _ h ↦ h ▸ isPicIn_sacks).stage

private theorem borel_covering {N : Set ZFSet.{u}} [TransitiveModel N] (h : BorelIn N) :
    MeagreCoveringEqAleph1In N := by
  by_contra h'
  exact not_borelIn_of_not_meagreCoveringEqAleph1In h' h

/-- The invariants of a model with `𝔰 = ℵ₁ < 𝔟` in which Borel's conjecture holds. -/
theorem InvariantValues.of_laver {N : Set ZFSet.{u}} [TransitiveModel N]
    (hs : SplittingNumberEqAleph1In N) (hb : ¬ BoundingNumberEqAleph1In N) (hB : BorelIn N) :
    InvariantValues N true true true false true true false := by
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  exact ⟨iff_of_true rfl hs, iff_of_true rfl hb, iff_of_true rfl hd,
    iff_of_false Bool.false_ne_true (not_not_intro (borel_covering hB)),
    iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb),
    iff_of_true rfl hB, iff_of_false Bool.false_ne_true
      (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd)⟩

/-- The invariants of a model with `𝔰, 𝔟 > ℵ₁` in which Borel's conjecture holds. -/
theorem InvariantValues.of_mathias {N : Set ZFSet.{u}} [TransitiveModel N]
    (hs : ¬ SplittingNumberEqAleph1In N) (hb : ¬ BoundingNumberEqAleph1In N) (hB : BorelIn N) :
    InvariantValues N false true true false true true false := by
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  exact ⟨iff_of_false Bool.false_ne_true hs, iff_of_true rfl hb, iff_of_true rfl hd,
    iff_of_false Bool.false_ne_true (not_not_intro (borel_covering hB)),
    iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb),
    iff_of_true rfl hB, iff_of_false Bool.false_ne_true
      (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd)⟩

/-- The invariants of a model with `cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`. -/
theorem InvariantValues.of_miller {N : Set ZFSet.{u}} [TransitiveModel N]
    (hn : MeagreUniformityEqAleph1In N) (hcov : MeagreCoveringEqAleph1In N)
    (hd : ¬ DominatingNumberEqAleph1In N) :
    InvariantValues N true false true false false false false := by
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hf := Bool.false_ne_true
  exact ⟨iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn),
    iff_of_false hf (not_not_intro hb), iff_of_true rfl hd,
    iff_of_false hf (not_not_intro hcov), iff_of_false hf (not_not_intro hn),
    iff_of_false hf (not_borelIn_of_boundingNumberEqAleph1In hb),
    iff_of_false hf (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd)⟩

/-- The invariants of a model with `𝔡 = non(ℳ) = ℵ₁` in which Cantor space is a union of `ℵ₁`
disjoint nonempty closed sets. -/
theorem InvariantValues.of_sacks {N : Set ZFSet.{u}} [TransitiveModel N]
    (hn : MeagreUniformityEqAleph1In N) (hP : ClosedPartitionIn N) :
    InvariantValues N true false false false false false true := by
  have hd : DominatingNumberEqAleph1In N :=
    not_not.mp fun hd ↦ not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd hP
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hf := Bool.false_ne_true
  exact ⟨iff_of_true rfl (dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd),
    iff_of_false hf (not_not_intro hb), iff_of_false hf (not_not_intro hd),
    iff_of_false hf (not_not_intro
      (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd)),
    iff_of_false hf (not_not_intro hn),
    iff_of_false hf (not_borelIn_of_boundingNumberEqAleph1In hb), iff_of_true rfl hP⟩

/-! ### Models with a Souslin tree -/

/-- **The Laver model with its profile.** The model `N` is obtained by a last step from the
extension of `M` by iterated Laver forcing. -/
theorem exists_laver_tree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (laverIterPoset M) G) (N : CTM.{u}),
      IsGround M.carrier power ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withTree power true true true false true true false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  have hCH := hM.ch
  have hc : ContinuumEqAleph2In (M.extend _ hG).carrier :=
    ⟨laverIter_aleph2_injects_powerset_omega M hCH hG,
      csIter_continuum_le _ hCH (laverIterSpec_allProper M) (laverIterSpec_isoFixed M) hG⟩
  have hv := InvariantValues.of_laver (smallHittingIn_laver M hCH hG).splittingNumberEqAleph1In
    (not_boundingNumberEqAleph1In_laver M hCH hG)
    (.of_sparseAgreement (sparseAgreementIn_laver M hCH hG))
  obtain ⟨N, hN, h⟩ := exists_withTree_of_iteration hM
    allPic_laver (fun _ _ _ ↦ rfl) hG
    (fun T hT hTS ↦ laverIter_preserves_binarySouslinTree M hT hTS hG) hc hv (by simp) (by simp)
  exact ⟨M, G, hG, N, hM, hc, hN, h⟩

/-- **The Mathias model with its profile.** The model `N` is obtained by a last step from the
extension of `M` by iterated Mathias forcing. -/
theorem exists_mathias_tree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (mathiasIterPoset M) G) (N : CTM.{u}),
      IsGround M.carrier power ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withTree power false true true false true true false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (mathiasIterPoset M) (mathiasIterPoset M).one_mem_P
  have hCH := hM.ch
  have hc := Mathias.continuumEqAleph2In M hG hCH
  have hv := InvariantValues.of_mathias (Mathias.not_splittingNumberEqAleph1In M hG hCH)
    (Mathias.not_boundingNumberEqAleph1In M hG hCH)
    (.of_sparseAgreement (Mathias.sparseAgreementIn M hG hCH))
  obtain ⟨N, hN, h⟩ := exists_withTree_of_iteration hM
    allPic_mathias (fun _ _ _ ↦ rfl) hG
    (fun T hT hTS ↦ mathiasIter_preserves_binarySouslinTree M hT hTS hG) hc hv (by simp) (by simp)
  exact ⟨M, G, hG, N, hM, hc, hN, h⟩

/-- **The Miller model with its profile.** The model `N` is obtained by a last step from the
extension of `M` by iterated Miller forcing. -/
theorem exists_miller_tree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (millerIterPoset M) G) (N : CTM.{u}),
      IsGround M.carrier power ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withTree power true false true false false false false).Holds N.carrier := by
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
  obtain ⟨N, hN, h⟩ := exists_withTree_of_iteration hM
    allPic_miller (fun _ _ _ ↦ rfl) hG
    (fun T hT hTS ↦ millerIter_preserves_binarySouslinTree M hT hTS hG) hc hv (by simp) (by simp)
  exact ⟨M, G, hG, N, hM, hc, hN, h⟩

/-- **The Sacks model with its profile.** The model `N` is obtained by a last step from the
extension of `M` by iterated Sacks forcing. -/
theorem exists_sacks_tree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (sacksIterPoset M) G) (N : CTM.{u}),
      IsGround M.carrier power ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withTree power true false false false false false true).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (sacksIterPoset M) (sacksIterPoset M).one_mem_P
  obtain ⟨-, -, hc, -, hu, hP, hT⟩ := sacksIter_closedPartition_profile M hM.diamond hG
  obtain ⟨N, hN, h⟩ := exists_withTree_of_iteration hM
    allPic_sacks (fun _ _ _ ↦ rfl) hG hT hc
    (.of_sacks hu hP) (by simp) (by simp)
  exact ⟨M, G, hG, N, hM, hc, hN, h⟩

/-! ### Models without Souslin trees -/

/-- **The Laver model without Souslin trees, with its profile.** The model `N` is obtained by a
last step from the extension of `M` by the iteration which alternates Laver forcing with the poset
destroying Souslin trees. -/
theorem exists_laver_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (laverIterSpec M)) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power true true true false true true false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  have hA : Supplies (laverIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree (laverIterSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hc, N, hN, h⟩ := exists_withoutTree_of_iteration power hM hA
    (supplies_laver.mono fun _ _ h ↦ h ▸ addsReal_laver _) hG
    (.of_laver (laver_treePoset_splittingNumberEqAleph1In _ _ hCH hG)
      ((allPic_souslinFree hA).not_bounding hCH hG supplies_laver_addsDominating.cofinally_left)
      (borelIn_alternate_treePoset _ _ hCH hA supplies_laver_hasLaverProperty
        supplies_laver_addsAvoiding hG))
  exact ⟨M, G, hG, N, hM, hc, hN, h⟩

/-- **The Mathias model without Souslin trees, with its profile.** The model `N` is obtained by a
last step from the extension of `M` by the iteration which alternates Mathias forcing with the
poset destroying Souslin trees. -/
theorem exists_mathias_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (mathiasIterSpec M)) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power false true true false true true false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  have hA : Supplies (mathiasIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree (mathiasIterSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := allPic_souslinFree hA
  obtain ⟨hc, N, hN, h⟩ := exists_withoutTree_of_iteration power hM hA
    (supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _) hG
    (.of_mathias (hAll.not_splitting hCH hG supplies_mathias_addsUnsplit.cofinally_left)
      (hAll.not_bounding hCH hG supplies_mathias_addsDominating.cofinally_left)
      (borelIn_alternate_treePoset _ _ hCH hA supplies_mathias_hasLaverProperty
        supplies_mathias_addsAvoiding hG))
  exact ⟨M, G, hG, N, hM, hc, hN, h⟩

/-- **The Miller model without Souslin trees, with its profile.** The model `N` is obtained by a
last step from the extension of `M` by the iteration which alternates Miller forcing with the poset
destroying Souslin trees. -/
theorem exists_miller_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (millerIterSpec M)) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power true false true false false false false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  have hA : Supplies (millerIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree (millerIterSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hc, N, hN, h⟩ := exists_withoutTree_of_iteration power hM hA
    (supplies_miller.mono fun _ _ h ↦ h ▸ addsReal_miller _) hG
    (.of_miller (souslinFree_meagreUniformityEqAleph1In hCH
        (supplies_miller.mono fun _ _ h ↦ h ▸ RowHitting.rowPreserving_miller) hG)
      (meagreCoveringEqAleph1In_alternate_treePoset _ _ hCH hA supplies_miller_hasLaverProperty hG)
      ((allPic_souslinFree hA).not_dominating hCH hG
        supplies_miller_addsUnbounded.cofinally_left))
  exact ⟨M, G, hG, N, hM, hc, hN, h⟩

/-- **The Sacks model without Souslin trees, with its profile.** The model `N` is obtained by a
last step from the extension of `M` by the iteration which alternates Sacks forcing with the poset
destroying Souslin trees. -/
theorem exists_sacks_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (sacksIterSpec M)) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power true false false false false false true).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  have hA : Supplies (sacksIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree (sacksIterSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨C, B, A, e, X, hL⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨hc, N, hN, h⟩ := exists_withoutTree_of_iteration power hM hA
    (supplies_sacks.mono fun _ _ h ↦ h ▸ addsReal_sacks _) hG
    (.of_sacks (souslinFree_meagreUniformityEqAleph1In hCH
        (supplies_sacks.mono fun _ _ h ↦ h ▸ PartitionTight.rowPreserving_sacks) hG)
      (PartitionTight.souslinFree_closedPartitionIn hA hL (supplies_sacks.mono fun N _ hQ ↦
        hQ ▸ PartitionTight.preservesLines_sacksPoset
          fun θ N' hN hX ↦ (hL.params N.carrier θ N' hN hX).2.2) hG))
  exact ⟨M, G, hG, N, hM, hc, hN, h⟩

end TopologyByExample.Forcing
