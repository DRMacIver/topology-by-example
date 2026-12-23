/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Steps
public import TopologyByExample.Forcing.HittingRows.QSetModels
public import TopologyByExample.Forcing.JointProfiles.QSets
public import TopologyByExample.Forcing.GradedFull.SmallSpec
import TopologyByExample.Forcing.HitSystems.Hechler
import TopologyByExample.Forcing.HittingRows.Models
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.HitSystems.Avoid
import TopologyByExample.Forcing.HitSystems.SmallTree

/-!
# Hechler forcing, uncountable `Q`-sets and compact dense systems

Over a model of the diamond principle and GCH we mix, with countable supports, Hechler forcing with
the avoiding posets which code the subsets of a set of `ℵ₁` reals. Both keep the systems of
neighbourhoods which are hit by single points. So the last model has an uncountable `Q`-set and a
countably compact dense system. Further `𝔰 = ℵ₁`, the numbers `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger,
and every `ω`-hitting family has an `ω`-hitting subfamily of size at most `ℵ₁`. The Souslin trees of
the ground model are kept. If we alternate Hechler forcing with the small poset which destroys all
Souslin trees, then there are no Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation BoundedQSet UniverseProfile
open PartitionForcing hiding stagePoset
open PartitionForcing.Different SubOstaszewski AvoidCoding SmallTrees

variable {M : CTM.{u}}

/-- The small poset which destroys Souslin trees gives a tame iteration. -/
theorem isTame_smallTree : IsTame (smallTreeSpec M) where
  pic := (isBackdrop_smallTree M).pic
  rows := (supplies_smallTree_totallyProper M).mono fun _ _ h ↦ h.rowPreserving tailRows
  small := smallTree_small M

/-- Two tame iterations can alternate. -/
theorem isTame_alternate {A B : CSIterSpec M (aleph2In M.carrier)} (hA : IsTame A)
    (hB : IsTame B) : IsTame (alternate A B) where
  pic := CreatureTower.supplies_mix _ hA.pic hB.pic
  rows := CreatureTower.supplies_mix _ hA.rows hB.rows
  small γ P hcc hs := by
    by_cases h : γ ∈ evens (aleph2In M.carrier)
    · simp only [alternate, mix, ite_eq_left h]
      exact hA.small γ P hcc hs
    · simp only [alternate, mix, ite_eq_right h]
      exact hB.small γ P hcc hs

/-- The Hechler iterands with nice names keep systems which are hit by single points. -/
theorem SubOstaszewski.supplies_niceHechler_keepsHit : Supplies (niceHechler M) (KeepsHit 1) :=
  supplies_niceSpec _ _ _ fun _ hN _ hT hd hf _ hH ↦ by
    obtain ⟨e, he, hc⟩ := exists_isCopy_hechler (pairCode_mem M) (isInjection_pairCode M) hN
    exact isHitIn_hechler he hc (hasCCC_hechler _ _ hN) hT hd hf hH

/-- **An uncountable `Q`-set and a countably compact dense system in the Hechler model.** The model
has `𝔰 = ℵ₁` and larger `𝔟`, `cov(ℳ)`, `non(ℳ)`, with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and
small `ω`-hitting subfamilies. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_hechler_compactDenseSystem (sh : Bool) :
    ∃ N : CTM.{u}, (withQSet true true true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      SmallHittingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨b, hb, hBk, hBe⟩ := exists_splitsFreeStages (hM.gch rfl)
  obtain ⟨hbf, hbs⟩ := id hBk
  obtain ⟨x, i, B, hx⟩ := Avoid.exists_codes (N := M.carrier)
  have hB := hx.B_mem
  have hf := isFunction_of_isFunc hbf
  have hH := isTame_hechler M
  obtain ⟨T, hT, hTk, hco, htree⟩ : ∃ T, IsTame T ∧ Supplies T (KeepsHit 1) ∧
      (∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop, Supplies (niceHechler M) Φ →
        Cofinally (withAvoid hB hb T) Φ) ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (withAvoid hB hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
    cases sh
    · refine ⟨_, hH, supplies_niceHechler_keepsHit, fun Φ h α hα ↦ ?_, fun G hG ↦
        iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_of_stages hM (hH.allPic hB hb) (fun γ hγ K hK ↦ withAvoid_stage hB hb
          (supplies_avoid_preservesSouslin hB hb) ?_ hγ hK) hG))⟩
      · obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
        exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ h hβ
          (fun hs ↦ ((mem_tasks hf hβ hβb).mp hs).1 rfl) hK⟩
      · refine supplies_niceSpec _ _ _ fun _ hN ↦ ?_
        obtain ⟨e, he, hc⟩ := exists_isCopy_hechler _ _ hN
        exact preservesSouslin_of_isSigmaCentredIn (hc.isSigmaCentredIn rfl rfl he)
    · have hT := isTame_alternate hH isTame_smallTree
      obtain ⟨hm, ht⟩ := hBe.cofinally (S := withAvoid hB hb
        (alternate (niceHechler M) (smallTreeSpec M))) fun β hβ h ↦ SameStage.mix_right _
          fun hs ↦ ((mem_tasks hf hβ h).mp hs).1 rfl
      exact ⟨_, hT, CreatureTower.supplies_mix _ supplies_niceHechler_keepsHit
        supplies_smallTree_keepsHit, hm, fun G hG ↦ iff_of_true rfl
          (not_existsBinarySouslinTreeIn_of_smallTree (hT.allPic hB hb) hCH ht hG)⟩
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (withAvoid hB hb T) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic hB hb
  obtain ⟨hQ, hc, hs, hsm⟩ := hT.last_model hB hb hx hCH hbf hbs hG
  have hbd := hAll.not_bounding hCH hG (hco AddsDominating
    (supplies_niceSpec _ _ _ fun _ hN ↦ addsDominating_hechler _ _ hN))
  have hcov := hAll.not_meagreCovering hCH hG (hco AddsCohen
    (supplies_niceSpec _ _ _ fun _ hN ↦ addsCohen_hechler _ _ hN))
  have hv : InvariantValues (M.extend _ hG).carrier true true true true true false false :=
    .of_large (iff_of_true rfl hs) (iff_of_true rfl hbd) (iff_of_true rfl hcov)
      (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd))
      (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd)
      (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)
  exact ⟨M.extend _ hG, hv.holds_withQSet hc hQ
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) (htree G hG), hc,
    (existsHitSystemIn_iteration le_rfl hM.diamond hAll.proper (fun _ hγ _ hK ↦
      withAvoid_stage hB hb (supplies_avoid_keepsHit hB hb) hTk hγ hK)
        hG).existsCompactDenseSystemIn le_rfl, hsm⟩

end TopologyByExample.Forcing
