/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomBorel.HitIteration
public import TopologyByExample.Forcing.RandomTrees.IdealIteration
public import TopologyByExample.Forcing.RandomTrees.Generic
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.RandomTrees.Supplies
import all TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# Laver forcing with the principle for directed ideals

Let an iterand satisfy the isomorphism condition, have the Laver property, and add uncountable sets
for all directed ideals. Use it at limit stages and Laver forcing at the other stages of a countable
support iteration of length `ω₂`. The last model avoids sparse hit relations, satisfies the
principle for directed ideals and `𝔟 > ℵ₁`, and `𝔠 = ℵ₂ < 2^ℵ₁` for a suitable ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel ProperIteration ProperPreservation LaverHits

variable {M : CTM.{u}} {A : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- At the stages which are not limits the iterand has the properties supplied by the second one. -/
theorem cofinally_limitMix {B : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies B Φ) :
    Cofinally (limitMix A B) Φ := by
  intro α hα
  have hs := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2 α hα
  refine ⟨_, hs, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun hβ K hK ↦ ?_⟩
  unfold limitMix at hK ⊢
  refine mix_of_notMem _ h hβ (fun hl ↦ ?_) hK
  have hl := (ZFSet.mem_sep.mp hl).2
  rcases ZFSet.mem_insert_iff.mp (hl.2.2 α (ZFSet.mem_insert _ _)) with h | h
  · exact ZFSet.mem_irrefl _ (h.subset (ZFSet.mem_insert _ _))
  · exact ZFSet.mem_asymm h (ZFSet.mem_insert _ _)

/-- **Laver forcing with the principle for directed ideals.** Any iterand with the isomorphism
condition and the Laver property which adds uncountable sets for all directed ideals gives a model
of the principle which avoids sparse hit relations. -/
theorem exists_hitAvoidance_idealPrinciple_of_iterand
    (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q)
    (hL : ∀ M, Supplies (A M) fun _ Q ↦ HasLaverProperty Q)
    (hI : ∀ M, Supplies (A M) fun N Q ↦
      aleph1In N.carrier = aleph1In M.carrier → AddsIdealSets N Q) :
    ∃ W : CTM.{u}, HitAvoidanceIn W.carrier ∧ IdealPrincipleIn W.carrier ∧
      ContinuumEqAleph2In W.carrier ∧ ¬ BoundingNumberEqAleph1In W.carrier ∧
      ¬ PowerAleph1EqContinuumIn W.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (limitMix (A M) (laverIterSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hB : Supplies (laverIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver
  have hAll : AllPic (limitMix (A M) (laverIterSpec M)) :=
    Supplies.stage (supplies_limitMix (hA M) hB)
  exact ⟨M.extend _ hG, hitAvoidanceIn_of_allLaver
      (Supplies.stage (supplies_limitMix (hL M) supplies_laver_hasLaverProperty)) hAll hCH
      (cofinally_limitMix supplies_laver_addsHitAvoiding) hG,
    idealPrincipleIn_limitMix (hA M) hB (hI M) hCH hG,
    hAll.continuumEqAleph2In hCH hG
      (cofinally_limitMix (supplies_laver.mono fun _ _ h ↦ h ▸ addsReal_laver _)),
    hAll.not_bounding hCH hG (cofinally_limitMix supplies_laver_addsDominating),
    hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)⟩

/-- The poset for all good ideals adds an uncountable set for each directed ideal. -/
theorem addsIdealSets_idealPoset (N : CTM.{u}) : AddsIdealSets N (idealPoset N.carrier) := by
  intro H hH I hI hinf
  obtain ⟨X, hX, hXw, hXu, hXI⟩ := exists_generic_set N hH ⟨hI, hinf⟩
  have hw := isProperIn_idealPoset (V := N.carrier)
  have h1 := proper_preserves_aleph1 N _ hw hH
  have hsub := subset_genericExtension _ hH.one_mem
  refine ⟨X, hX, hXw, fun γ hγ ↦ hXu γ (h1.symm.subset hγ), fun δ hδ ↦ ?_⟩
  have hδN := hsub (trans aleph1In_mem hδ)
  have hm := inter_mem hX hδN
  exact hXI _ hm (fun a ha ↦ (ZFSet.mem_inter.mp ha).1) (isCountableIn_of_subset hm hδN
    (fun a ha ↦ (ZFSet.mem_inter.mp ha).2) (isCountableIn_of_mem_aleph1In (h1.symm.subset hδ)))

/-- **A Laver model with the principle for directed ideals.** There is a model of `𝔟 > ℵ₁` and
`𝔠 = ℵ₂ < 2^ℵ₁` which avoids sparse hit relations and satisfies the principle for directed
ideals. -/
theorem exists_hitAvoidance_idealPrinciple :
    ∃ W : CTM.{u}, HitAvoidanceIn W.carrier ∧ IdealPrincipleIn W.carrier ∧
      ContinuumEqAleph2In W.carrier ∧ ¬ BoundingNumberEqAleph1In W.carrier ∧
      ¬ PowerAleph1EqContinuumIn W.carrier :=
  exists_hitAvoidance_idealPrinciple_of_iterand
    (fun _ ↦ idealSpec _ aleph2In_mem isOrdinal_aleph2In)
    (fun _ ↦ supplies_ideal_isPicIn _ _)
    (fun _ ↦ (supplies_ideal_totallyProper _ _).mono fun _ _ ↦ hasLaverProperty_of_totallyProper)
    fun _ ↦ (supplies_ideal _ _).mono fun N _ h h1 ↦ h h1 ▸ addsIdealSets_idealPoset N

end TopologyByExample.Forcing.RandomTrees
