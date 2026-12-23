/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.HechlerMix
public import TopologyByExample.Forcing.BranchingTower.KeptTowers
public import TopologyByExample.Forcing.BranchingTower.SlightIteration
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.JointProfiles.NoTreeStrongPPoint
import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.MillerModels.IterationGrouping
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.TightnessModels.MathiasSouslin
import TopologyByExample.Forcing.TrivialGluing.Separable
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.MathiasEscape
import all TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.TowerModels
import all TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.HechlerMix

/-!
# An uncountable `Q`-set with a further iterand

Over a model of the axiom of constructibility we iterate with countable supports the avoiding
posets, which code the subsets of a set of `ℵ₁` reals of the ground model. At the even stages, which
have no task, we use Cohen forcing on a reaching set and Silver forcing on its complement, and at
the odd stages without a task a further iterand `C`. If there are to be no Souslin trees, then we
also use the Souslin trees given by the bookkeeping. The iterand `C` has to satisfy the isomorphism
condition, to have small names for its conditions, to preserve the rows used for escaping pairs and
to preserve Souslin trees. In the last model there is an uncountable `Q`-set and
`cov(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`; if `C` keeps towers, then `𝔱 = ℵ₁`. For Mathias forcing also
`𝔰 = 𝔟 = non(ℳ) = ℵ₂`.

* `exists_prepared_qSet_of_iterand`: the models for a given iterand.
* `exists_prepared_qSet_mathias`: the models with Mathias forcing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration TrivialGluing BoundedQSet AvoidCoding
open ProperPreservation RowHitting PartitionPromise UniverseProfile
open TrivialInPowerRows MillerReflect Silver PartitionForcing.Different
open Avoid (Codes)

variable {M : CTM.{u}}

/-- Cohen forcing and Silver forcing at the even stages, and the given iterand at the odd stages. -/
noncomputable abbrev iterandMix {T : ZFSet.{u}} (hT : T ∈ M.carrier)
    (C : CSIterSpec M (aleph2In M.carrier)) : CSIterSpec M (aleph2In M.carrier) :=
  alternate (cohenSilver hT) C

/-- What Cohen forcing and Silver forcing supply is supplied by their mixture. -/
private theorem supplies_cohenSilver {T : ZFSet.{u}} (hT : T ∈ M.carrier)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ (N : CTM.{u}) (Q : ForcingPoset N.carrier), RowPreserving N.carrier Q → Φ N Q) :
    Supplies (cohenSilver hT) Φ :=
  CreatureTower.supplies_mix hT (supplies_niceCohen_rowPreserving.mono h)
    (supplies_niceSilver_rowPreserving.mono h)

/-- Cohen forcing and Silver forcing preserve Souslin trees. -/
private theorem cohenSilver_preservesSouslin {T : ZFSet.{u}} (hT : T ∈ M.carrier) :
    Supplies (cohenSilver hT) PreservesSouslin :=
  CreatureTower.supplies_mix hT
    (supplies_niceSpec _ _ _ fun _ hN ↦ preservesSouslin_of_countable
      (isPicIn_cohenBounded hN).proper
      ((cohenBounded_P (hV := hN)).symm ▸ isCountableIn_rndBinSeqs))
    supplies_niceSilver_preservesSouslin

section Iteration

variable {b T B : ZFSet.{u}} (hB : B ∈ M.carrier) (hb : b ∈ M.carrier) (hT : T ∈ M.carrier)
  {R C : CSIterSpec M (aleph2In M.carrier)}

/-- The iteration is prepared, if it agrees with the given one at the stages without a task, and
`cov(ℳ) > ℵ₁` in its last model. -/
private theorem prepared_of_iterand (hCH : CHIn M.carrier) (hBe : SplitsFreeStages M b)
    (h1 : Reaching M.carrier T) (h2 : Reaching M.carrier (aleph2In M.carrier \ T))
    (hR : IsSlight R) (hRk : Supplies R fun N Q ↦ KeepsEscape N.carrier Q)
    (hRs : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
      SameStage (withAvoid hB hb R) (iterandMix hT C) β)
    {G : Set ZFSet.{u}} (hG : IsGeneric (last (withAvoid hB hb R)) G) :
    Prepared (withAvoid hB hb R) hG ∧ ¬MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have := (M.extend _ hG).model
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hAll := hR.allPic hB hb
  have key {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier) (h : IsLimitOrdinal ξ) :
      SameStage (withAvoid hB hb R) (cohenSilver hT) ξ := by
    have he := mem_evens_of_isLimitOrdinal hξ h
    exact (hRs ξ hξ (hBe.even ξ he hξ)).trans (.mix_left _ he)
  have hl {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
      (h : CountablyBounded (M.extend _ hG).carrier ξ) : IsLimitOrdinal ξ :=
    isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hξ)
      (hsub (TransitiveModel.trans aleph2In_mem hξ)) h
  refine ⟨⟨hAll, hCH, fun γ hγ K hK ↦ withAvoid_stage hB hb
    (Φ := fun N Q ↦ KeepsEscape N.carrier Q) (supplies_avoid_keepsEscape hB hb) hRk hγ hK,
    _, _, h2, h1, fun ξ hξ hξT h ↦ ?_, fun ξ hξ hξT h ↦ ?_⟩,
    hAll.not_meagreCovering hCH hG fun α hα ↦ ?_⟩
  · exact ((key hξ (hl hξ h)).trans (.mix_right _ (ZFSet.mem_sdiff.mp hξT).2)).stage
      supplies_niceSilver hξ _
  · exact ((key hξ (hl hξ h)).trans (.mix_left _ hξT)).stage (Φ := Separable)
      (supplies_niceSpec _ _ _ fun _ hN ↦ separable_cohenBounded hN) hξ _
  · obtain ⟨β, hβ, hαβ, hβT, hβl⟩ := exists_limit h1 hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ ((key hβ hβl).trans (.mix_left _ hβT)).stage
      (Φ := AddsCohen) (supplies_niceSpec _ _ _ fun _ hN ↦ addsCohen_cohenBounded hN) hβ hK⟩

end Iteration

/-- **An uncountable `Q`-set and `cov(ℳ) = ℵ₂` in the last model of a prepared iteration with a
given iterand.** The iterand is used at arbitrarily late stages. If it keeps towers, then `𝔱 = ℵ₁`
in the last model. The argument `sh` says whether there are no Souslin trees. -/
theorem exists_prepared_qSet_of_iterand (C : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hC : ∀ M, IsSlight (C M)) (hCk : ∀ M, Supplies (C M) fun N Q ↦ KeepsEscape N.carrier Q)
    (hCs : ∀ M, Supplies (C M) PreservesSouslin) (sh : Bool) :
    ∃ (M : CTM.{u}) (S : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (last S) G), Prepared S hG ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
        ExistsQSetIn (M.extend _ hG).carrier ∧ ¬MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
        (∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop, Supplies (C M) Φ → Cofinally S Φ) ∧
        (Supplies (C M) KeepsTowers → TowerNumberEqAleph1In (M.extend _ hG).carrier) ∧
        (sh ↔ ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false :=
    ⟨hD, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  have hCH := hM.ch
  obtain ⟨b, hb, hBk, hBe⟩ := exists_splitsFreeStages hGCH
  obtain ⟨x, i, B, hx⟩ := Avoid.exists_codes (N := M.carrier)
  have hB := hx.B_mem
  obtain ⟨T, hT, h1, h2⟩ := exists_reaching_split (diamondStatIn_of_satisfies_axL hL)
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hR : IsSlight (iterandMix hT (C M)) :=
    isSlight_mix _ (isTame_mix hT (isTame_cohen M) (isTame_silver M)).isSlight (hC M)
  have hRk : Supplies (iterandMix hT (C M)) fun N Q ↦ KeepsEscape N.carrier Q :=
    CreatureTower.supplies_mix _ (supplies_cohenSilver hT fun _ _ h ↦ h.keepsEscape) (hCk M)
  have hRs : Supplies (iterandMix hT (C M)) PreservesSouslin :=
    CreatureTower.supplies_mix _ (cohenSilver_preservesSouslin hT) (hCs M)
  have hRt (h : Supplies (C M) KeepsTowers) : Supplies (iterandMix hT (C M)) KeepsTowers :=
    CreatureTower.supplies_mix _ (supplies_cohenSilver hT fun _ _ h ↦
      keepsTowers_of_rowPreservingFor (h ProperPreservation.tailRows)) h
  have hAt : Supplies (avoidSpec hB hb) KeepsTowers :=
    (supplies_avoid_rowPreservingFor hB hb).mono fun _ _ h ↦ keepsTowers_of_rowPreservingFor h
  have hf := isFunction_of_isFunc hBk.1
  have hfree {R : CSIterSpec M (aleph2In M.carrier)}
      (hRs : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage R (iterandMix hT (C M)) β) :
      ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
        SameStage (withAvoid hB hb R) (iterandMix hT (C M)) β := fun β hβ h ↦
    (SameStage.mix_right _ fun hs ↦ ((mem_tasks hf hβ h).mp hs).1 rfl).trans (hRs β hβ h)
  have key {R : CSIterSpec M (aleph2In M.carrier)} (hR : IsSlight R)
      (hRk : Supplies R fun N Q ↦ KeepsEscape N.carrier Q)
      (hRt : Supplies (C M) KeepsTowers → Supplies R KeepsTowers)
      (hRs : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage R (iterandMix hT (C M)) β)
      {G : Set ZFSet.{u}} (hG : IsGeneric (last (withAvoid hB hb R)) G)
      (hTr : sh ↔ ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
      Prepared (withAvoid hB hb R) hG ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
        ExistsQSetIn (M.extend _ hG).carrier ∧ ¬MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
        (∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop, Supplies (C M) Φ →
          Cofinally (withAvoid hB hb R) Φ) ∧
        (Supplies (C M) KeepsTowers → TowerNumberEqAleph1In (M.extend _ hG).carrier) ∧
        (sh ↔ ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
    have hAll := hR.allPic hB hb
    have hQ := hR.existsQSetIn hB hb hx hCH hBk.1 hBk.2 hG
    obtain ⟨hp, hcov⟩ := prepared_of_iterand hB hb hT hCH hBe h1 h2 hR hRk (hfree hRs) hG
    exact ⟨hp, ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
        aleph1In_mem (powerAleph1EqContinuumIn_implies_not_chIn hQ.powerAleph1EqContinuumIn),
        hAll.continuum_le hCH hG⟩, hQ, hcov, (hBe.cofinally (hfree hRs)).2,
      fun h ↦ towerNumberEqAleph1In_of_keepsTowers hAll hCH
        (fun γ hγ K hK ↦ withAvoid_stage hB hb hAt (hRt h) hγ hK) hG, hTr⟩
  cases sh with
  | false =>
    obtain ⟨G, hG, -⟩ := exists_generic M (last (withAvoid hB hb (iterandMix hT (C M))))
      (ForcingPoset.one_mem_P _)
    exact ⟨M, _, G, hG, key hR hRk hRt (fun _ _ _ ↦ ⟨rfl, rfl, rfl⟩) hG
      (iff_of_false Bool.false_ne_true (not_not_intro (existsSouslinTree_of_stages hM
        (hR.allPic hB hb) (fun γ hγ K hK ↦ withAvoid_stage hB hb
          (supplies_avoid_preservesSouslin hB hb) hRs hγ hK) hG)))⟩
  | true =>
    obtain ⟨G, hG, -⟩ := exists_generic M
      (last (withAvoid hB hb (withTrees hb hk (iterandMix hT (C M))))) (ForcingPoset.one_mem_P _)
    exact ⟨M, _, G, hG, key (hR.withTrees hb hk) (withTrees_keepsEscape hb hk hRk)
      (fun h ↦ supplies_withTrees hb hk ((supplies_tree_rowPreserving hb hk).mono fun _ _ h ↦
        keepsTowers_of_rowPreservingFor (h ProperPreservation.tailRows)) (hRt h))
      (fun _ hβ h ↦ sameStage_withTrees hb hk hBk hβ h) hG
      (iff_of_true rfl (hR.no_souslinTree hB hb hk hkf hCH hBk.1 hBk.2 hG))⟩

/-- The Mathias iteration is slight. -/
theorem isSlight_mathias (M : CTM.{u}) : IsSlight (mathiasIterSpec M) where
  pic := supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias
  small := fun _ _ hcc hs _ h ↦ PartitionForcing.small_niceName hcc hs h

/-- **An uncountable `Q`-set with `𝔱 = ℵ₁` and `𝔰 = 𝔟 = cov(ℳ) = ℵ₂` in the last model of a prepared
iteration.** There are models with and without Souslin trees; in both `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_prepared_qSet_mathias (sh : Bool) :
    ∃ (M : CTM.{u}) (S : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (last S) G), Prepared S hG ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
        (withQSet false true true true true false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, S, G, hG, h, hc, hQ, hcov, hco, ht, hTr⟩ :=
    exists_prepared_qSet_of_iterand.{u} mathiasIterSpec isSlight_mathias
      (fun _ ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ mathiasPoset_keepsEscape)
      (fun _ ↦ supplies_mathias.mono fun N _ h ↦ h ▸ PartitionForcing.preservesSouslin_mathias N) sh
  have hbd := h.pic.not_bounding h.ch hG (hco _ supplies_mathias_addsDominating)
  have hs := h.pic.not_splitting h.ch hG (hco _ supplies_mathias_addsUnsplit)
  have hv : InvariantValues (M.extend _ hG).carrier false true true true true false false :=
    .of_large (iff_of_false Bool.false_ne_true hs) (iff_of_true rfl hbd) (iff_of_true rfl hcov)
      (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd))
      (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd)
      (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)
  exact ⟨M, S, G, hG, h, hc, hv.holds_withQSet hc hQ (ht supplies_mathias_keepsTowers) hTr⟩

end TopologyByExample.Forcing.BranchingTower
