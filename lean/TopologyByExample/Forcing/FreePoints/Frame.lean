/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreePoints.Collapse
public import TopologyByExample.Forcing.FreePoints.Partners
public import TopologyByExample.Forcing.FreePoints.SmallNames
public import TopologyByExample.Forcing.GradedFull.SmallSpec
public import TopologyByExample.Forcing.JointProfiles.Power
public import TopologyByExample.Forcing.LadderRows.TwoIterands
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.FreePoints.Iterand
import TopologyByExample.Forcing.HitSystems.SmallTree

/-!
# Profiles in which point families have uncountable free sets

Let `A` and `B` be iterands which satisfy the isomorphism condition and have small names for their
conditions. We iterate four posets, each at cofinally many stages below `ω₂`: a freeing iterand at
the limit stages, the iterand of `A` at the other even stages, the iterand of `B` at the successors
of limit stages, and the poset destroying Souslin trees, with small conditions, at the other odd
stages. Over a model of CH with `2^ℵ₁ > ℵ₂` this gives a model of `𝔠 = ℵ₂ < 2^ℵ₁` without Souslin
trees in which every point family has an uncountable free set of points. The collapse of `2^ℵ₁`
gives a model with `2^ℵ₁ = 𝔠` and the same invariants.

The freeing iterand and the poset destroying Souslin trees are totally proper. So the invariants of
the last model are those which the iterands of `A` and `B` determine.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation RowHitting UniverseProfile
open PartitionForcing.SmallTrees

variable {M : CTM.{u}} {J A B : CSIterSpec M (aleph2In M.carrier)}

/-- The iteration with the iterand of `J` at the limit stages, that of `A` at the other even stages,
that of `B` at the successors of limit stages, and the poset destroying Souslin trees at the other
odd stages. -/
noncomputable abbrev freeMix (J A B : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  alternate (limitMix J A) (limitSuccMix B (smallTreeSpec M))

/-- What the four iterands supply is supplied by the mixed one. -/
theorem IsFreeing.supplies_freeMix (hJ : IsFreeing J)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hA : Supplies A Φ) (hB : Supplies B Φ)
    (h : ∀ N (Q : ForcingPoset N.carrier), TotallyProper N.carrier Q → Φ N Q) :
    Supplies (freeMix J A B) Φ :=
  supplies_mix _ (supplies_limitMix (hJ.total.mono h) hA)
    (supplies_limitSuccMix hB ((supplies_smallTree_totallyProper M).mono h))

/-- What the four iterands supply holds at every stage of the mixed iteration. -/
theorem IsFreeing.freeMix_stage (hJ : IsFreeing J)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hA : Supplies A Φ) (hB : Supplies B Φ)
    (h : ∀ N (Q : ForcingPoset N.carrier), TotallyProper N.carrier Q → Φ N Q) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (freeMix J A B) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (freeMix J A B) hγ).eval hK) :=
  (hJ.supplies_freeMix hA hB h).stage γ hγ K hK

/-- What the iterands supply holds at every stage of the mixed iteration with `A = B`. -/
theorem IsFreeing.freeMix_stage_one (hJ : IsFreeing J)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hA : Supplies A Φ)
    (h : ∀ N (Q : ForcingPoset N.carrier), TotallyProper N.carrier Q → Φ N Q) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (freeMix J A A) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (freeMix J A A) hγ).eval hK) :=
  hJ.freeMix_stage hA hA h hγ hK

/-- The mixed iteration satisfies the isomorphism condition at every stage. -/
theorem IsFreeing.allPic_freeMix (hJ : IsFreeing J)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q) : AllPic (freeMix J A B) :=
  (supplies_mix _ (supplies_limitMix hJ.pic hA)
    (supplies_limitSuccMix hB (isBackdrop_smallTree M).pic)).stage

/-- The mixed iteration has small names. -/
theorem IsFreeing.smallNames_freeMix (hJ : IsFreeing J) (hA : SmallNames A) (hB : SmallNames B) :
    SmallNames (freeMix J A B) :=
  (SmallNames.mix (.of_forall hJ.small) hA _).mix (hB.mix (.of_forall (smallTree_small M)) _) _

/-- **Point families after the mixed iteration.** Every point family of the last model has an
uncountable free set of points. -/
theorem IsFreeing.pointFamiliesFreeIn_freeMix (hJ : IsFreeing J) (hCH : CHIn M.carrier)
    (hAll : AllPic (freeMix J A B)) (hA : SmallNames A) (hB : SmallNames B) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (freeMix J A B) (ZFSet.mem_insert _ _)) G) :
    PointFamiliesFreeIn (M.extend _ hG).carrier := by
  have hS := (hJ.smallNames_freeMix hA hB).conditions hAll hCH _ (ZFSet.mem_insert _ _)
  refine hAll.pointFamiliesFreeIn_of_atLimits hCH (fun β hβ hl K hK ↦ ?_) hG
  exact hJ.addsFreeSets hAll hCH hS hβ
    ((SameStage.mix_left _ (mem_evens_of_isLimitOrdinal hβ hl)).trans
      (.mix_left _ (ZFSet.mem_sep.mpr ⟨hβ, hl⟩))) hK

/-- The freeing iteration with additional conclusions after the optional collapse. -/
theorem exists_noTree_pointFamiliesFreeIn_with
    {X : Bool → CTM.{u} → Prop} {s b d c n Bo P : Bool}
    (A B : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q)
    (hB : ∀ M, Supplies (B M) fun N Q ↦ IsPicIn N.carrier Q)
    (hAs : ∀ M, SmallNames (A M)) (hBs : ∀ M, SmallNames (B M))
    (hAr : ∀ M, Supplies (A M) AddsReal)
    (h : ∀ (M : CTM.{u}) (J : CSIterSpec M (aleph2In M.carrier)), CHIn M.carrier → IsFreeing J →
      AllPic (freeMix J (A M) (B M)) → ∀ (G : Set ZFSet.{u})
        (hG : IsGeneric (csIterPoset M (freeMix J (A M) (B M)) (ZFSet.mem_insert _ _)) G),
          InvariantValues (M.extend _ hG).carrier s b d c n Bo P ∧
            AfterPower (M.extend _ hG) X) (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power s b d c n Bo P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧ X power N := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  obtain ⟨J, hJ⟩ := exists_isFreeing M
  have hAll := hJ.allPic_freeMix (hA M) (hB M)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (freeMix J (A M) (B M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hCH hG (hAr M).cofinally_nonlimit
  have hS := not_existsBinarySouslinTreeIn_of_smallTree hAll hCH
    (fun _ h ↦ h.cofinally_not_limitSucc) hG
  have hp := hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)
  obtain ⟨hv, hx⟩ := h M J hCH hJ hAll G hG
  have hw := holds_withoutTree (hv.cell_withoutTree true hc (iff_of_true rfl hp)) hS
    (fun hQ ↦ hp hQ.powerAleph1EqContinuumIn)
  have hfree := hJ.pointFamiliesFreeIn_freeMix hCH hAll (hAs M) (hBs M) hG
  exact hw.choosePowerWith (X := fun p N ↦ PointFamiliesFreeIn N.carrier ∧ X p N) rfl hc power
    fun step c ↦ ⟨step.last.pointFamiliesFreeIn hS c hfree, hx step c⟩

/-- The same iterand in both available sets of slots, retaining extra conclusions. -/
theorem exists_noTree_pointFamiliesFreeIn_one_with
    {X : Bool → CTM.{u} → Prop} {s b d c n Bo P : Bool}
    (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q) (hAs : ∀ M, SmallNames (A M))
    (hAr : ∀ M, Supplies (A M) AddsReal)
    (h : ∀ (M : CTM.{u}) (J : CSIterSpec M (aleph2In M.carrier)), CHIn M.carrier → IsFreeing J →
      AllPic (freeMix J (A M) (A M)) → ∀ (G : Set ZFSet.{u})
        (hG : IsGeneric (csIterPoset M (freeMix J (A M) (A M)) (ZFSet.mem_insert _ _)) G),
          InvariantValues (M.extend _ hG).carrier s b d c n Bo P ∧
            AfterPower (M.extend _ hG) X) (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power s b d c n Bo P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧ X power N :=
  exists_noTree_pointFamiliesFreeIn_with A A hA hA hAs hAs hAr h power

/-- **The row theorem.** Over each ground model let `A M` and `B M` be iterands which satisfy the
isomorphism condition, have small names and add reals. If the last models of the mixed iterations
have the invariants of a profile, then the profile holds in a model without Souslin trees in which
every point family has an uncountable free set of points, with either value of `2^ℵ₁ > 𝔠`. -/
theorem exists_noTree_pointFamiliesFreeIn {s b d c n Bo P : Bool}
    (A B : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q)
    (hB : ∀ M, Supplies (B M) fun N Q ↦ IsPicIn N.carrier Q)
    (hAs : ∀ M, SmallNames (A M)) (hBs : ∀ M, SmallNames (B M))
    (hAr : ∀ M, Supplies (A M) AddsReal)
    (h : ∀ (M : CTM.{u}) (J : CSIterSpec M (aleph2In M.carrier)), CHIn M.carrier → IsFreeing J →
      AllPic (freeMix J (A M) (B M)) → ∀ (G : Set ZFSet.{u})
        (hG : IsGeneric (csIterPoset M (freeMix J (A M) (B M)) (ZFSet.mem_insert _ _)) G),
          InvariantValues (M.extend _ hG).carrier s b d c n Bo P) (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power s b d c n Bo P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  obtain ⟨N, hv, hc, hf, -⟩ := exists_noTree_pointFamiliesFreeIn_with (X := fun _ _ ↦ True)
    A B hA hB hAs hBs hAr (fun M J hCH hJ hAll G hG ↦
      ⟨h M J hCH hJ hAll G hG, fun _ _ ↦ trivial⟩) power
  exact ⟨N, hv, hc, hf⟩

/-- **The row theorem for one iterand**, which is used at the even stages which are not limits, and
at the successors of limit stages. -/
theorem exists_noTree_pointFamiliesFreeIn_one {s b d c n Bo P : Bool}
    (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q) (hAs : ∀ M, SmallNames (A M))
    (hAr : ∀ M, Supplies (A M) AddsReal)
    (h : ∀ (M : CTM.{u}) (J : CSIterSpec M (aleph2In M.carrier)), CHIn M.carrier → IsFreeing J →
      AllPic (freeMix J (A M) (A M)) → ∀ (G : Set ZFSet.{u})
        (hG : IsGeneric (csIterPoset M (freeMix J (A M) (A M)) (ZFSet.mem_insert _ _)) G),
          InvariantValues (M.extend _ hG).carrier s b d c n Bo P) (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power s b d c n Bo P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier :=
  exists_noTree_pointFamiliesFreeIn A A hA hA hAs hAs hAr h power

assert_standard_axioms exists_noTree_pointFamiliesFreeIn

end TopologyByExample.Forcing
