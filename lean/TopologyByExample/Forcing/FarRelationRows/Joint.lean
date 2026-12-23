/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.ProperModels.LimitStages
public import TopologyByExample.Forcing.SilverModels.FreeStages
public import TopologyByExample.Forcing.UnseparatedSteps.Linked
public import TopologyByExample.Forcing.FarRelationRows.Reflect
public import TopologyByExample.Forcing.LadderRows.TwoIterands
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.ProperIteration.Stages
import TopologyByExample.Forcing.FarRelationRows.Collapse
import all TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.FarRelationRows.Alternation

/-!
# Iterations with a totally proper iterand at the limit stages

Let `J` be an iterand which is totally proper and satisfies the isomorphism condition. For other
iterands `A` and `B` with the isomorphism condition we use `J` at the limit stages, `A` at the other
even stages, `B` at the successors of the limit stages, and the poset destroying Souslin trees at
the other odd stages; or the last poset at all odd stages, if `B` is not needed. If `2^ℵ₁ > ℵ₂` in
the ground model, then the last model satisfies `𝔠 = ℵ₂ < 2^ℵ₁`, it has no Souslin trees and no
uncountable `Q`-sets, and its cardinal invariants are those given by `A` and `B`. The collapse of
`2^ℵ₁` gives a model of `2^ℵ₁ = 𝔠`. No condition on the size of the iterands is needed.

* `JointIterand M J Ψ`: the hypotheses on `J`. Here `Ψ` is the property of the last model which `J`
  provides, for every iteration which uses `J` at the limit stages.
* `FreesSplittingFar`: a poset adds free sequences for all splitting relations of being far.
* `JointIterand.of_frees`: an iterand which does this gives models in which every splitting relation
  of being far has a free sequence of length `ω₁`.
* `KeptByLastStep`: the property is not destroyed by the collapse.
* `JointIterand.exists_profile`: the profile of the last model, and its property `Ψ`.
* `JointIterand.unseparatedStepsIn`: steps of towers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel MillerReflect ProperIteration StageReflect RowHitting

/-! ### The hypotheses -/

section Hypotheses

variable (M : CTM.{u})

/-- The iteration with `J` at the limit stages, `A` at the other even stages and the poset
destroying Souslin trees at the odd stages. -/
abbrev withJoint {M : CTM.{u}} (J A : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) := souslinFree (limitMix J A)

/-- The iteration with `J` at the limit stages, `A` at the other even stages, `B` at the successors
of limit stages, and the poset destroying Souslin trees at the other odd stages. -/
abbrev withJointTwo {M : CTM.{u}} (J A B : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  alternate (limitMix J A) (limitSuccMix B (TreePoset.iterSpec M A.κ_mem A.κ_ord))

/-- The iteration `S` uses the iterands of `J` at the limit stages. -/
def AgreesAtLimits {M : CTM.{u}} (S J : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ β ∈ aleph2In M.carrier, IsLimitOrdinal β → SameStage S J β

/-- **The hypotheses on the joint iterand.** It is totally proper and satisfies the isomorphism
condition. For each iteration `S` whose iterands satisfy the isomorphism condition, and which uses
the iterands of `J` at the limit stages, the last model has the property `Ψ`. -/
structure JointIterand (J : CSIterSpec M (aleph2In M.carrier)) (Ψ : CTM.{u} → Prop) : Prop where
  /-- The isomorphism condition. -/
  pic : Supplies J fun N Q ↦ IsPicIn N.carrier Q
  /-- The iterands are totally proper. -/
  totallyProper : Supplies J fun N Q ↦ TotallyProper N.carrier Q
  /-- The property of the last model. -/
  last : ∀ S : CSIterSpec M (aleph2In M.carrier), AllPic S → AgreesAtLimits S J →
    ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (full S) G), Ψ (finalModel hG)

/-- The property `Ψ` is kept by the last step of the constructions of universes, if there are no
Souslin trees and `𝔠 = ℵ₂`. -/
def KeptByLastStep (Ψ : CTM.{u} → Prop) : Prop :=
  ∀ W N, LastStep W N → ¬ ExistsBinarySouslinTreeIn W.carrier → ContinuumEqAleph2In W.carrier →
    Ψ W → Ψ N

/-- If `N` satisfies the continuum hypothesis and has the same `ℵ₁` and `ℵ₂` as the ground model
`M`, then the poset `Q` adds free sequences for all splitting relations of being far in `N`. -/
def FreesSplittingFar (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  CHIn N.carrier → aleph1In N.carrier = aleph1In M.carrier →
    aleph2In N.carrier = aleph2In M.carrier → ∀ R ∈ N.carrier,
      R ⊆ ZFSet.prod (powersetIn N.carrier ZFSet.omega) (powersetIn N.carrier ZFSet.omega) →
      IsFarOn ZFSet.omega (powersetIn N.carrier ZFSet.omega) R →
      IsSplittingFarOn ZFSet.omega (powersetIn N.carrier ZFSet.omega) R →
        ∀ H (hH : IsGeneric Q H), HasFreeSequenceOver N.carrier (N.extend Q hH).carrier R

end Hypotheses

variable {M : CTM.{u}} {J A : CSIterSpec M (aleph2In M.carrier)}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} {Ψ : CTM.{u} → Prop}

/-- Both iterations use the iterands of `J` at the limit stages. -/
theorem agreesAtLimits_alternate (B : CSIterSpec M (aleph2In M.carrier)) :
    AgreesAtLimits (alternate (limitMix J A) B) J := fun _ hβ hl ↦
  (SameStage.mix_left _ (mem_evens_of_isLimitOrdinal hβ hl)).trans
    (.mix_left _ (ZFSet.mem_sep.mpr ⟨hβ, hl⟩))

/-- A stage whose countable subsets are bounded is a limit ordinal. -/
theorem isLimitOrdinal_of_countablyBounded {N : Set ZFSet.{u}} [TransitiveModel N] {α : ZFSet.{u}}
    (ho : ZFSet.IsOrdinal α) (hαN : α ∈ N) (h : CountablyBounded N α) : IsLimitOrdinal α := by
  obtain ⟨γ, hγ⟩ := OCAZFC.countablyBounded_nonempty h
  refine ⟨ho, fun he ↦ ZFSet.notMem_empty _ (he ▸ hγ), fun y hy ↦ ?_⟩
  have hyN := trans hαN hy
  obtain ⟨β, hβ, h⟩ := h _ (singleton_mem hyN) (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hy)
    (isCountableIn_singleton hyN)
  have hyβ := h (ZFSet.mem_singleton.mpr rfl)
  rcases (ZFSet.isOrdinal_succ (ho.mem hy)).mem_trichotomous ho with h | h | h
  · exact h
  · rcases ZFSet.mem_insert_iff.mp (h.symm.subset hβ) with rfl | h'
    exacts [(ZFSet.mem_irrefl _ hyβ).elim, (ZFSet.mem_asymm hyβ h').elim]
  · rcases ZFSet.mem_insert_iff.mp h with rfl | h
    exacts [(ZFSet.mem_irrefl _ hy).elim, (ZFSet.mem_asymm hy h).elim]

/-- **Free sequences from the joint iterand.** Let `J` be totally proper and satisfy the isomorphism
condition, and suppose that it adds free sequences for all splitting relations of being far of the
model before. If an iteration uses `J` at the limit stages, then each splitting relation of being
far in the last model has a free sequence of length `ω₁`. -/
theorem JointIterand.of_frees (hCH : CHIn M.carrier)
    (hp : Supplies J fun N Q ↦ IsPicIn N.carrier Q)
    (ht : Supplies J fun N Q ↦ TotallyProper N.carrier Q)
    (hf : Supplies J (FreesSplittingFar M)) :
    JointIterand M J fun N ↦ SplittingFarHasFreeSequenceIn N.carrier where
  pic := hp
  totallyProper := ht
  last S hAll hSJ G hG := by
    refine splittingFarHasFreeSequenceIn_of_stages hG hAll hCH fun α hα hαb R hR hRs hF hsp ↦ ?_
    have hl := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα)
      (ground_subset hG (trans aleph2In_mem hα)) hαb
    have hs := isLimitOrdinal_aleph2In.2.2 α hα
    obtain ⟨H, hH, he⟩ := exists_split_upTo hG hα hs
    have hpr := hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hα)
    have hK := generic_upTo hG hα
    have h := (hSJ α hα hl).stage hf hα hK (ProperIteration.csIter_ch _ hCH hAll hα hK)
      (proper_preserves_aleph1 M _ hpr hK)
      (proper_and_aleph2CC_preserves_alephNat M _ hpr
        (csIter_stage_hasAleph2CC _ (hAll.aleph2CC hCH) (ZFSet.mem_insert_of_mem _ hα)) hK 2)
      R hR hRs hF hsp H hH
    exact h.mono (subset_genericExtension _ hH.one_mem) (he ▸ stage_subset hG hs) fun _ h ↦ h

/-- The last step keeps free sequences for relations of being far. -/
theorem keptByLastStep_splittingFar :
    KeptByLastStep fun N : CTM.{u} ↦ SplittingFarHasFreeSequenceIn N.carrier :=
  fun _ _ hN hT hc h ↦ hN.splittingFarHasFreeSequenceIn hT hc h

namespace JointIterand

variable (hJ : JointIterand M J Ψ)

include hJ

/-- What `A` and all totally proper posets have, all iterands have except those destroying Souslin
trees. -/
theorem supplies (h : ∀ N Q, TotallyProper N.carrier Q → Φ N Q) (hA : Supplies A Φ) :
    Supplies (limitMix J A) Φ :=
  supplies_limitMix (hJ.totallyProper.mono h) hA

theorem supplies_isPicIn (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) :
    Supplies (limitMix J A) fun N Q ↦ IsPicIn N.carrier Q := supplies_limitMix hJ.pic hA

/-- What `A` and all totally proper posets have, all iterands have. -/
theorem stages (h : ∀ N Q, TotallyProper N.carrier Q → Φ N Q) (hA : Supplies A Φ) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withJoint J A) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (withJoint J A) hγ).eval hK) :=
  PartitionPromise.alternate_stage (hJ.supplies h hA)
    ((supplies_treePoset_totallyProper _ _).mono h) hγ hK

/-- With two iterands `A` and `B`, all iterands satisfy the isomorphism condition. -/
theorem allPic_two {B : CSIterSpec M (aleph2In M.carrier)}
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q) : AllPic (withJointTwo J A B) :=
  allPic_alternate (hJ.supplies_isPicIn hA)
    (supplies_limitSuccMix hB (supplies_treePoset_isPicIn _ _))

/-- What `A`, `B` and all totally proper posets have, all iterands have. -/
theorem stages_two {B : CSIterSpec M (aleph2In M.carrier)}
    (h : ∀ N Q, TotallyProper N.carrier Q → Φ N Q) (hA : Supplies A Φ) (hB : Supplies B Φ)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withJointTwo J A B) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (withJointTwo J A B) hγ).eval hK) :=
  PartitionPromise.alternate_stage (hJ.supplies h hA)
    (supplies_limitSuccMix hB ((supplies_treePoset_totallyProper _ _).mono h)) hγ hK

/-- **The profile of the last model.** Let `2^ℵ₁ > ℵ₂` in the ground model. Consider an iteration
whose iterands satisfy the isomorphism condition, which uses `J` at the limit stages, and which adds
reals and destroys Souslin trees cofinally often. After a last step we have a model with the profile
without Souslin trees and `Q`-sets which is given by the values of the invariants, with either value
of `2^ℵ₁ > 𝔠`. It satisfies `𝔠 = ℵ₂` and has the property provided by `J`. -/
theorem exists_profile (hM : IsGround M.carrier true) {S : CSIterSpec M (aleph2In M.carrier)}
    (hAll : AllPic S) (hSJ : AgreesAtLimits S J) (hr : Cofinally S AddsReal)
    (hd : Cofinally S fun N Q ↦ aleph1In N.carrier = aleph1In M.carrier → DestroysSouslinTrees N Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) {s b d c n B P : Bool}
    (hv : InvariantValues (finalModel hG).carrier s b d c n B P) (power : Bool)
    (hk : power = true ∨ KeptByLastStep Ψ) :
    ∃ N, LastStep (finalModel hG) N ∧ ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier ∧
      (UniverseProfile.withoutTree power s b d c n B P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Ψ N := by
  have hCH := hM.ch
  have hc := hAll.continuumEqAleph2In hCH hG hr
  have hp := hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)
  have hT := hAll.not_existsBinarySouslinTreeIn hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := hd α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ h hβ K hK
      (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩
  have hcell := hv.cell_withoutTree true hc (iff_of_true rfl hp)
  have hΨ := hJ.last S hAll hSJ G hG
  rcases hk with rfl | hk
  · exact ⟨_, .refl, hT, UniverseProfile.holds_withoutTree hcell hT
      fun hQ ↦ hp hQ.powerAleph1EqContinuumIn, hc, hΨ⟩
  · obtain ⟨N, hN, h⟩ := UniverseProfile.exists_withoutTree_of_power power _ hcell hT hc
    exact ⟨N, hN, hT, h, hN.continuumEqAleph2In hc, hk _ _ hN hT hc hΨ⟩

/-- **Steps of towers.** If the iterands of `A` are row preserving, totally proper or have linked
colourings, then in the last model every increasing `ω₁`-tower has two classes of steps which no
set separates. -/
theorem unseparatedStepsIn (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hr : Supplies A fun N Q ↦ RowPreserving N.carrier Q ∨
      FarQSetRows.HasLinkedColouring N.carrier Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (withJoint J A)) G) :
    UnseparatedStepsIn (finalModel hG).carrier := by
  obtain ⟨p, hpM, hp⟩ := FarQSetRows.exists_isCoding M.carrier
  refine FarQSetRows.unseparatedStepsIn_finalModel
    (allPic_souslinFree (hJ.supplies_isPicIn hA)) hCH hpM hp (fun γ hγ K hK ↦ ?_) hG
  rcases hJ.stages (Φ := fun N Q ↦ RowPreserving N.carrier Q ∨
    FarQSetRows.HasLinkedColouring N.carrier Q) (fun _ _ h ↦ .inl h.rowPreserving) hr hγ hK
    with h | h
  exacts [h _, h.rowPreservingFor hp]

end JointIterand

end TopologyByExample.Forcing.FarRelationRows
