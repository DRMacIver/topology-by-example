/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Steps
public import TopologyByExample.Forcing.JointProfiles.QSets
public import TopologyByExample.Forcing.JointProfiles.StrongPPointInternal
public import TopologyByExample.Forcing.JointProfiles.TowerSteps
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.HechlerMix
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.HitSystems.MathiasRows
import TopologyByExample.Forcing.JointProfiles.NoTreeStrongPPoint
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.TightnessModels.MathiasSouslin
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.MathiasMix
import TopologyByExample.Forcing.HitSystems.Avoid
import TopologyByExample.Forcing.HitSystems.NoTreeHechlerRows
import TopologyByExample.Forcing.HitSystems.SmallTree
import all TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.TowerModels
import all TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.HechlerMix

/-!
# Mathias forcing, uncountable `Q`-sets and compact dense systems

Over a model of the axiom of constructibility we iterate with countable supports the avoiding
posets, which code the subsets of a set of `ℵ₁` reals, together with Mathias forcing and Cohen
forcing. All of them keep the systems of neighbourhoods which are hit by single points, and they
keep towers. So the last model has an uncountable `Q`-set, a countably compact dense system and
`𝔱 = ℵ₁`, while `𝔰`, `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger. The Souslin trees of the ground model
are kept. If we also use the small poset which destroys all Souslin trees, then there are no
Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation BoundedQSet UniverseProfile
open PartitionForcing hiding stagePoset
open PartitionForcing.Different SubOstaszewski AvoidCoding SmallTrees BranchingTower
open TrivialGluing TrivialInPowerRows

variable {M : CTM.{u}}

/-- The Cohen iterands with nice names keep systems which are hit by single points. -/
theorem SubOstaszewski.supplies_niceCohen_keepsHit : Supplies (niceCohen M) (KeepsHit 1) :=
  supplies_niceSpec _ _ _ fun _ hN ↦ keepsHit_of_countable (isPicIn_cohenBounded hN).proper
    ((cohenBounded_P (hV := hN)).symm ▸ isCountableIn_rndBinSeqs)

/-- The Cohen iterands with nice names preserve Souslin trees. -/
private theorem supplies_niceCohen_preservesSouslin : Supplies (niceCohen M) PreservesSouslin :=
  supplies_niceSpec _ _ _ fun _ hN ↦ preservesSouslin_of_countable
    (isPicIn_cohenBounded hN).proper ((cohenBounded_P (hV := hN)).symm ▸ isCountableIn_rndBinSeqs)

/-- **An uncountable `Q`-set and a countably compact dense system in the Mathias model.** The model
has `𝔱 = ℵ₁` and larger `𝔰`, `𝔟`, `cov(ℳ)`, `non(ℳ)`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set
and no strong P-point. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_mathias_compactDenseSystem (sh : Bool) :
    ∃ N : CTM.{u}, (withQSet false true true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      NoStrongPPointIn N.carrier := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false :=
    ⟨hD, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  have hCH := hM.ch
  obtain ⟨b, hb, hBk, hBe⟩ := exists_splitsFreeStages hGCH
  obtain ⟨x, i, B, hx⟩ := Avoid.exists_codes (N := M.carrier)
  have hB := hx.B_mem
  obtain ⟨T, hT, h1, h2⟩ := exists_reaching_split (diamondStatIn_of_satisfies_axL hL)
  have hf := isFunction_of_isFunc hBk.1
  -- the iterand at the limit stages outside `T`
  obtain ⟨X, hX, hXk, hXs⟩ : ∃ X : CSIterSpec M (aleph2In M.carrier), IsTame X ∧
      Supplies X (KeepsHit 1) ∧
        cond sh (X = smallTreeSpec M) (Supplies X PreservesSouslin) := by
    cases sh
    · exact ⟨_, isTame_cohen M, supplies_niceCohen_keepsHit, supplies_niceCohen_preservesSouslin⟩
    · exact ⟨_, isTame_smallTree, supplies_smallTree_keepsHit, rfl⟩
  let A := mix (niceCohen M) X hT
  let R := alternate A (mathiasIterSpec M)
  have hA : IsTame A := isTame_mix hT (isTame_cohen M) hX
  have hR : IsSlight R := isSlight_mix _ hA.isSlight (isSlight_mathias M)
  have hAll := hR.allPic hB hb
  have hRk : Supplies R (KeepsHit 1) := CreatureTower.supplies_mix _
    (CreatureTower.supplies_mix hT supplies_niceCohen_keepsHit hXk) supplies_mathias_keepsHit
  have hRt : Supplies R KeepsTowers := CreatureTower.supplies_mix _
    (hA.rows.mono fun _ _ h ↦ keepsTowers_of_rowPreservingFor h) supplies_mathias_keepsTowers
  have hfree : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
      SameStage (withAvoid hB hb R) R β := fun β hβ h ↦
    .mix_right _ fun hs ↦ ((mem_tasks hf hβ h).mp hs).1 rfl
  have hlim {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (h : IsLimitOrdinal β) :
      SameStage (withAvoid hB hb R) A β := by
    have he := mem_evens_of_isLimitOrdinal hβ h
    exact (hfree β hβ (hBe.even β he hβ)).trans (.mix_left _ he)
  have hmath := (hBe.cofinally hfree).2
  have hcoh : Cofinally (withAvoid hB hb R) AddsCohen := fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, hβT, hβl⟩ := exists_limit h1 hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ ((hlim hβ hβl).trans (.mix_left _ hβT)).stage
      (Φ := AddsCohen) (supplies_niceSpec _ _ _ fun _ hN ↦ addsCohen_cohenBounded hN) hβ hK⟩
  have hother (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop) (h : Supplies X Φ) :
      Cofinally (withAvoid hB hb R) Φ := fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, hβT, hβl⟩ := exists_limit h2 hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ ((hlim hβ hβl).trans
      (.mix_right _ (ZFSet.mem_sdiff.mp hβT).2)).stage h hβ hK⟩
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (withAvoid hB hb R) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have htree : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
    cases sh
    · exact iff_of_false Bool.false_ne_true (not_not_intro (existsSouslinTree_of_stages hM hAll
        (fun γ hγ K hK ↦ withAvoid_stage hB hb (supplies_avoid_preservesSouslin hB hb)
          (CreatureTower.supplies_mix _
            (CreatureTower.supplies_mix hT supplies_niceCohen_preservesSouslin hXs)
            (supplies_mathias.mono fun N _ h ↦ h ▸ preservesSouslin_mathias N)) hγ hK) hG))
    · cases (hXs : X = smallTreeSpec M)
      exact iff_of_true rfl (not_existsBinarySouslinTreeIn_of_smallTree hAll hCH hother hG)
  have htow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M (withAvoid hB hb R) (ZFSet.mem_insert_of_mem _ hγ)) K),
      KeepsTowers (M.extend _ hK) ((csIterStageQ M (withAvoid hB hb R) hγ).eval hK) :=
    fun γ hγ K hK ↦ withAvoid_stage hB hb ((supplies_avoid_rowPreservingFor hB hb).mono
      fun _ _ h ↦ keepsTowers_of_rowPreservingFor h) hRt hγ hK
  have hQ := hR.existsQSetIn hB hb hx hCH hBk.1 hBk.2 hG
  have hc : ContinuumEqAleph2In (M.extend _ hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
      aleph1In_mem (powerAleph1EqContinuumIn_implies_not_chIn hQ.powerAleph1EqContinuumIn),
      hAll.continuum_le hCH hG⟩
  have hbd := hAll.not_bounding hCH hG (hmath _ supplies_mathias_addsDominating)
  have hs := hAll.not_splitting hCH hG (hmath _ supplies_mathias_addsUnsplit)
  have hcov := hAll.not_meagreCovering hCH hG hcoh
  have hv : InvariantValues (M.extend _ hG).carrier false true true true true false false :=
    .of_large (iff_of_false Bool.false_ne_true hs) (iff_of_true rfl hbd) (iff_of_true rfl hcov)
      (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd))
      (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd)
      (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)
  exact ⟨M.extend _ hG, hv.holds_withQSet hc hQ
    (towerNumberEqAleph1In_of_keepsTowers hAll hCH htow hG) htree, hc,
    (existsHitSystemIn_iteration le_rfl hM.diamond hAll.proper (fun _ hγ _ hK ↦
      withAvoid_stage hB hb (supplies_avoid_keepsHit hB hb) hRk hγ hK)
        hG).existsCompactDenseSystemIn le_rfl,
    noStrongPPointIn_of_freeIn hG hAll hCH fun _ hα _ hT h hf ↦
      freeIn_csIter hAll.proper htow hG hα hT h hf⟩

end TopologyByExample.Forcing
