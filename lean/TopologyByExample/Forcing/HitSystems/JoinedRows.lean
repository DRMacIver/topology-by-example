/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Forcing.JointProfiles.StrongPPointInternal
public import TopologyByExample.Forcing.MillerModels.IterationApproximation
public import TopologyByExample.Forcing.OstaszewskiTrees.CompactBridge
public import TopologyByExample.Forcing.Principles.SmallHitting
public import TopologyByExample.Forcing.Sequence.Subtrees
public import TopologyByExample.Forcing.Unpredictable.LimitMix
import TopologyByExample.Forcing.HitSystems.HechlerRows
import TopologyByExample.Forcing.HitSystems.MathiasRows
import TopologyByExample.Forcing.HitSystems.NoTreeHechlerRows
import TopologyByExample.Forcing.HittingRows.Iteration
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.MillerModels.GroupingModels
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.Unpredictable.Hechler

/-!
# Models with `𝔟 > ℵ₁`, a compact dense system and the unpredictability principle

The models without Souslin trees which are obtained from Laver, Mathias, Hechler and Cohen forcing
over a model of the diamond principle have a countably compact dense system of neighbourhoods on
`ω₁`. They also satisfy the unpredictability principle. We state both together with the profiles of
these models and the other principles which are known there, with `𝔠 = ℵ₂` and with either value of
`2^ℵ₁ > 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration SubOstaszewski UniverseProfile Unpredictable
open ProperPreservation CoherentNormality TreePoset CanjarIteration Hechler Runs

/-- The unpredictability principle in the last model, for iterands with a definable swap. -/
private theorem unpredictable_of_hasSwap {M N : CTM.{u}} {A : CSIterSpec M (aleph2In M.carrier)}
    {G : Set ZFSet.{u}} (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hd : Invariant (souslinFree A) ∅)
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G)
    (hi : ∃ (T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
      (c e : ZFSet.{u}), (PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) ∧ c ∈ M.carrier ∧
        e ∈ M.carrier ∧ AtLimits (souslinFree A) (HasSwap T c e))
    (hS : ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) (hN : LastStep (M.extend _ hG) N) :
    UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨T, c, e, hT, hc, he, h⟩ := hi
  obtain ⟨Z, hZ⟩ := exists_swapSystem_of_hasSwap (S := souslinFree A) hT hc he
    isLimitOrdinal_aleph2In.2.2 fun d hd hd0 hdl K hK ↦
      h d hd ⟨isOrdinal_aleph2In.mem hd, hd0, hdl⟩ K hK
  exact hN.unpredictabilityPrincipleIn hS
    (unpredictabilityPrinciple (allPic_souslinFree hA) hCH hd hZ hG)

/-- **The Laver model without Souslin trees.** The model has `𝔰 = cov(ℳ) = ℵ₁ < 𝔟 = 𝔠 = ℵ₂`,
Borel's conjecture and no Souslin trees. It has a countably compact dense system of neighbourhoods
on `ω₁`, bounded localisation, Miller grouping, small `ω`-hitting subfamilies and the
unpredictability principle, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_laver_noTree_compactDenseSystem_unpredictable (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      SmallHittingIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_laver_noTree.{u} power
  have hA : Supplies (laverIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver
  have hS := (souslinFree_spec hM.ch (hM.large rfl) hA
    (supplies_laver.mono fun _ _ h ↦ h ▸ addsReal_laver _) hG).2.2.1
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsHitSystemIn hS le_rfl
      (existsHitSystemIn_souslinFree le_rfl hM.diamond hA
        supplies_laver_keepsHit hG)).existsCompactDenseSystemIn le_rfl,
    hN.boundedLocalizationIn (boundedLocalizationIn_alternate_treePoset _ _ hM.ch hA
      supplies_laver_hasLaverProperty hG),
    (hN.millerGroupingIn_iff hc).mpr
    (souslinFree_millerGroupingIn hM.ch hA supplies_laver_addsGrouping hG),
    (hN.smallHittingIn_iff hc).mpr
      (souslinFree_smallHittingIn hM.ch hA supplies_laver_rowPreservingFor hG),
    hN.unpredictabilityPrincipleIn hS (unpredictabilityPrinciple_souslinFree hM.ch hA
      (isDetermined_of_eq laverPoset supplies_laver) isImage_def exchanges_mem
      (subtreeAt_mem (finSeqs_mem_of_mem omega_mem)
        (trans (finSeqs_mem_of_mem omega_mem) zeroSeq_mem))
      (supplies_laver.mono fun N _ h ↦ h ▸ hasInvolution_laver N) hG)⟩

/-- **The Mathias model without Souslin trees and with a countably compact dense system.** The model
has `cov(ℳ) = ℵ₁ < 𝔰 = 𝔟 = 𝔠 = ℵ₂`, Borel's conjecture, no Souslin trees and no strong P-points. It
has a countably compact dense system of neighbourhoods on `ω₁`, bounded localisation, Miller
grouping and the unpredictability principle, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_mathias_noTree_compactDenseSystem_unpredictable (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      NoStrongPPointIn N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_mathias_noTree.{u} power
  have hS := (souslinFree_spec hM.ch (hM.large rfl) mathias_pic
    (supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _) hG).2.2.1
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsHitSystemIn hS le_rfl
      (existsHitSystemIn_souslinFree le_rfl hM.diamond mathias_pic
        supplies_mathias_keepsHit hG)).existsCompactDenseSystemIn le_rfl,
    hN.noStrongPPointIn hc (noStrongPPointIn_souslinFree hM.ch mathias_pic
      supplies_mathias_keepsTowers hG),
    hN.boundedLocalizationIn (boundedLocalizationIn_alternate_treePoset _ _ hM.ch mathias_pic
      supplies_mathias_hasLaverProperty hG),
    (hN.millerGroupingIn_iff hc).mpr
      (souslinFree_millerGroupingIn hM.ch mathias_pic mathias_grouping hG),
    hN.unpredictabilityPrincipleIn hS (unpredictabilityPrinciple_souslinFree hM.ch mathias_pic
      (isDetermined_of_eq mathiasPoset supplies_mathias) isMoved_def
      (pair_mem (finSeqs_mem_of_mem omega_mem) omega_mem) zeroCode_mem
      (supplies_mathias.mono fun N _ h ↦ h ▸ hasInvolution_mathias N) hG)⟩

/-- **Mathias and Cohen forcing without Souslin trees and with a countably compact dense system.**
All of `𝔰`, `𝔟`, `cov(ℳ)` and `non(ℳ)` are equal to `𝔠 = ℵ₂`, and there are no Souslin trees and no
strong P-points. The model has a countably compact dense system of neighbourhoods on `ω₁`, Miller
grouping and the unpredictability principle, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_mathias_cohen_noTree_compactDenseSystem_unpredictable (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      NoStrongPPointIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_mathias_cohen_noTree.{u} power
  have hA := supplies_limitMix mathias_pic (supplies_cohen_isPicIn M aleph2In_mem
    isOrdinal_aleph2In)
  have hS := (souslinFree_spec hM.ch (hM.large rfl) hA
    (supplies_limitMix (supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
      (supplies_cohen_addsReal M _ _)) hG).2.2.1
  refine ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsHitSystemIn hS le_rfl
      (existsHitSystemIn_souslinFree le_rfl hM.diamond hA (supplies_limitMix
        supplies_mathias_keepsHit (supplies_cohen_keepsHit _ _))
          hG)).existsCompactDenseSystemIn le_rfl,
    hN.noStrongPPointIn hc (noStrongPPointIn_souslinFree hM.ch hA
      (supplies_limitMix supplies_mathias_keepsTowers (supplies_cohen_keepsTowers _ _)) hG),
    (hN.millerGroupingIn_iff hc).mpr (souslinFree_limitMix_millerGroupingIn hM.ch mathias_pic
      (supplies_cohen_isPicIn M _ _) mathias_grouping hG),
    unpredictable_of_hasSwap hM.ch hA
      (invariant_limitMix (isDetermined_of_eq mathiasPoset supplies_mathias)
        (isDetermined_cohen _ _) (isDetermined_treePoset _ _) ∅) hG ?_ hS hN⟩
  have hc (N : CTM.{u}) :
      ZFSet.pair (finSeqs ZFSet.omega) ZFSet.omega ∈ N.carrier ∧ zeroCode ∈ N.carrier :=
    have := N.model
    ⟨pair_mem (finSeqs_mem_of_mem omega_mem) omega_mem, zeroCode_mem⟩
  exact ⟨IsMoved, _, zeroCode, isMoved_def, (hc M).1, (hc M).2, Supplies.atLimits_limitMix
    (supplies_mathias.mono fun N _ h ↦ h ▸ (hasInvolution_mathias N).hasSwap isMoved_def (hc N).1)⟩

/-- **Hechler forcing with countable support, without Souslin trees and with a countably compact
dense system.** The model has `𝔰 = ℵ₁` and `𝔟 = cov(ℳ) = non(ℳ) = 𝔠 = ℵ₂`, and no Souslin trees. It
has a countably compact dense system of neighbourhoods on `ω₁`, small `ω`-hitting subfamilies and
the unpredictability principle, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_hechler_noTree_compactDenseSystem_unpredictable (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      SmallHittingIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_hechler_souslinFree.{u} power
  have hA := supplies_hechler_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hS := (souslinFree_spec hM.ch (hM.large rfl) hA (supplies_hechler_addsReal M _ _)
    hG).2.2.1
  refine ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsHitSystemIn hS le_rfl
      (existsHitSystemIn_souslinFree le_rfl hM.diamond hA
        (supplies_hechler_keepsHit _ _) hG)).existsCompactDenseSystemIn le_rfl,
    (hN.smallHittingIn_iff hc).mpr (souslinFree_smallHittingIn hM.ch hA
      (supplies_hechler_rowPreservingFor _ _) hG),
    unpredictable_of_hasSwap hM.ch hA (isDetermined_spec _ _ _).invariant_souslinFree hG ?_ hS hN⟩
  obtain ⟨T, c, hT, hc, hi⟩ := (isLocalSwap_hechler M).exists_hasSwap 2 fun i hi ↦ by
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hi
    rfl
  exact ⟨T, c, _, hT, hc, (isLocalSwap_hechler M).cond_mem,
    Supplies.atLimits_alternate (BoundedPoset.supplies _ _ _ hi)⟩

assert_standard_axioms realised_laver_noTree_compactDenseSystem_unpredictable
assert_standard_axioms realised_mathias_noTree_compactDenseSystem_unpredictable
assert_standard_axioms realised_mathias_cohen_noTree_compactDenseSystem_unpredictable
assert_standard_axioms realised_hechler_noTree_compactDenseSystem_unpredictable

end TopologyByExample.Forcing
