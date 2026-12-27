/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.SouslinFree
public import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
public import TopologyByExample.Forcing.Principles.Miller
public import TopologyByExample.Forcing.Principles.SmallHitting
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.HittingRows.Iteration
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.MillerModels.GroupingModels
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps

/-!
# Small `ω`-hitting subfamilies with full profiles

Alternate Laver forcing or Hechler forcing with countable supports with the poset destroying Souslin
trees. Every `ω`-hitting family of the last model has an `ω`-hitting subfamily of size at most `ℵ₁`,
and this is kept by the last step of the construction, which may collapse the power set of `ω₁`.
Hechler forcing is `σ`-centred, so its countable support iteration alone keeps the Souslin trees of
the ground model, and the same last step applies. So two profiles with a Souslin tree and four
profiles without one are realised together with `𝔠 = ℵ₂` and small `ω`-hitting subfamilies.

In all theorems the parameter says whether `2^ℵ₁ > 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation PartitionForcing.Different

/-- A `σ`-centred poset preserves Souslin trees. -/
theorem preservesSouslin_of_isSigmaCentredIn {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : IsSigmaCentredIn N.carrier Q) : PreservesSouslin N Q := fun _ hH T hT hTS ↦
  b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree N Q hT hTS
    (b3_prod_hasCCC_of_sigmaCentred _ _ h (b3SouslinTreePoset_hasCCC T hT hTS)) hH

/-- The Hechler iterands preserve Souslin trees. -/
theorem supplies_hechler_preservesSouslin {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) : Supplies (hechlerSpec M hκ ho) PreservesSouslin :=
  (hechlerBounded M _ _).supplies hκ ho fun _ hN ↦ by
    obtain ⟨e, he, hc⟩ := exists_isCopy_hechler _ _ hN
    exact preservesSouslin_of_isSigmaCentredIn (hc.isSigmaCentredIn rfl rfl he)

/-- **Hechler forcing with countable support and with a Souslin tree, with the profile.** The model
`N` is obtained by a last step from the extension of `M` by the countable support iteration of
Hechler forcing. -/
theorem exists_hechler_countableSupport_tree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (hechlerSpec M aleph2In_mem isOrdinal_aleph2In) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (UniverseProfile.withTree power true true true true true false false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  let S := hechlerSpec M (aleph2In_mem (M := M.carrier)) isOrdinal_aleph2In
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M S (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have hAll : AllPic S := (supplies_hechler_isPicIn M _ _).stage
  have cofinally {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies S Φ) :
      Cofinally S Φ := fun α hα ↦ ⟨α, hα, fun _ h ↦ h, fun hβ K hK ↦ h.stage α hβ K hK⟩
  have hc := hAll.continuumEqAleph2In hCH hG (cofinally (supplies_hechler_addsReal M _ _))
  have hcov := hAll.not_meagreCovering hCH hG (cofinally (supplies_hechler_addsCohen M _ _))
  have hb := hAll.not_bounding hCH hG (cofinally (supplies_hechler_addsDominating M _ _))
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hTG := PartitionForcing.Different.souslin_iteration_of_step hAll.proper
    (fun γ hγ K hK H hH hTK ↦ (supplies_hechler_preservesSouslin _ _).stage γ hγ K hK H hH T
      (subset_genericExtension _ hK.one_mem hT) hTK) hT hTS _ (ZFSet.mem_insert _ _) G hG
  have hv : InvariantValues (M.extend _ hG).carrier true true true true true false false :=
    .of_large (iff_of_true rfl (csIter_splittingNumberEqAleph1In hCH hAll.proper
        isLimitOrdinal_aleph2In.2.2 (supplies_hechler_rowPreservingFor _ _).stage
        (ZFSet.mem_insert _ _) hG))
      (iff_of_true rfl hb) (iff_of_true rfl hcov)
      (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))
      (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
      (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)
  obtain ⟨N, hN, h⟩ := UniverseProfile.exists_withTree_of_power power _
    (hv.cell_withTree true hc
      (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl))))
    ⟨T, subset_genericExtension _ hG.one_mem hT, hTG⟩ hc
  exact ⟨M, G, hG, N, hM, hc, hN, h⟩

namespace UniverseProfile

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, with no Souslin tree, `𝔠 = ℵ₂`, bounded
localisation, Miller grouping and small `ω`-hitting subfamilies. -/
theorem exists_laver_noTree_smallHitting (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier ∧ SmallHittingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_laver_noTree.{u} power
  have hA : Supplies (laverIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.boundedLocalizationIn
    (boundedLocalizationIn_alternate_treePoset _ _ hM.ch hA supplies_laver_hasLaverProperty hG),
    (hN.millerGroupingIn_iff hc).mpr (souslinFree_millerGroupingIn hM.ch hA
      (supplies_laver.mono fun N _ h ↦ h ▸ addsGrouping_laver N) hG),
    (hN.smallHittingIn_iff hc).mpr
      (souslinFree_smallHittingIn hM.ch hA supplies_laver_rowPreservingFor hG)⟩

/-- `𝔰 = ℵ₁` and `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger, with no Souslin tree, `𝔠 = ℵ₂` and small
`ω`-hitting subfamilies. -/
theorem exists_hechler_noTree_smallHitting (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SmallHittingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_hechler_souslinFree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.smallHittingIn_iff hc).mpr
    (souslinFree_smallHittingIn hM.ch (supplies_hechler_isPicIn M _ _)
      (supplies_hechler_rowPreservingFor _ _) hG)⟩

/-- `𝔰 = ℵ₁` and `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger, with a Souslin tree, `𝔠 = ℵ₂` and small
`ω`-hitting subfamilies. -/
theorem exists_hechler_tree_smallHitting (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SmallHittingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_hechler_countableSupport_tree.{u} power
  have hAll : AllPic (hechlerSpec M aleph2In_mem isOrdinal_aleph2In) :=
    (supplies_hechler_isPicIn M _ _).stage
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.smallHittingIn_iff hc).mpr
    (hAll.smallHittingIn hM.ch (supplies_hechler_rowPreservingFor _ _).stage hG)⟩

end UniverseProfile

end TopologyByExample.Forcing
