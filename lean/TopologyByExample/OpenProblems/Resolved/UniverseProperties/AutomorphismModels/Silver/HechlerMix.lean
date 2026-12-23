/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HittingRows.QSetModels
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.TowerModels
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.HittingRows.Models
import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.MillerModels.IterationGrouping
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.HechlerPoset
import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.TrivialGluing.Separable
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.TrivialGluing.Linked
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.Iterand

/-!
# An uncountable `Q`-set with Hechler, Cohen and Silver reals

Over a model of the axiom of constructibility we iterate with countable supports the avoiding
posets, which code the subsets of a set of `ℵ₁` reals of the ground model. At the even stages, which
have no task, we use Cohen forcing on a reaching set and Silver forcing on its complement, and at
the odd stages without a task Hechler forcing. If there are to be no Souslin trees, then we also use
the Souslin trees given by the bookkeeping. In the last model there is an uncountable `Q`-set,
`𝔰 = ℵ₁`, and `𝔟 = cov(ℳ) = non(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`. All iterands preserve the rows used for
escaping pairs, since the avoiding posets and Hechler forcing are `σ`-centred.

* `isTame_mix`: mixtures of tame iterations are tame.
* `hechlerMix`: the iteration at the stages without a task.
* `exists_prepared_qSet_hechler`: the models, with and without Souslin trees.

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

/-! ### Tame iterations -/

/-- Mixtures of tame iterations are tame. -/
theorem isTame_mix {A B : CSIterSpec M (aleph2In M.carrier)} {s : ZFSet.{u}} (hs : s ∈ M.carrier)
    (hA : IsTame A) (hB : IsTame B) : IsTame (mix A B hs) where
  pic := CreatureTower.supplies_mix hs hA.pic hB.pic
  rows := CreatureTower.supplies_mix hs hA.rows hB.rows
  small γ P hcc hP := by
    by_cases h : γ ∈ s
    · simp only [mix, ite_eq_left h]
      exact hA.small γ P hcc hP
    · simp only [mix, ite_eq_right h]
      exact hB.small γ P hcc hP

/-- The iteration of Cohen forcing with nice names for the conditions. -/
noncomputable def niceCohen (M : CTM.{u}) : CSIterSpec M (aleph2In M.carrier) :=
  niceSpec (cohenBounded M) aleph2In_mem isOrdinal_aleph2In

/-- The iterands of Cohen forcing preserve all rows. -/
private theorem supplies_niceCohen_rowPreserving :
    Supplies (niceCohen M) fun N Q ↦ RowPreserving N.carrier Q :=
  supplies_niceSpec _ _ _ fun _ hN ↦ rowPreserving_cohenBounded hN

/-- The iteration of Cohen forcing is tame. -/
theorem isTame_cohen (M : CTM.{u}) : IsTame (niceCohen M) where
  pic := supplies_niceSpec _ _ _ fun _ hN ↦ isPicIn_cohenBounded hN
  rows := supplies_niceCohen_rowPreserving.mono fun _ _ h ↦ h tailRows
  small := fun _ _ hcc hs ↦ niceN_small hcc hs (TreePoset.checkN_mem base_mem)
    checkN_base_small.1 checkN_base_small.2

/-- The iterands of Silver forcing preserve all rows. -/
private theorem supplies_niceSilver_rowPreserving :
    Supplies (niceSilver M) fun N Q ↦ RowPreserving N.carrier Q :=
  supplies_niceSilver_finitelyDecisive.mono fun _ _ h ↦ rowPreserving_of_finitelyDecisive h

/-- The iteration of Silver forcing is tame. -/
theorem isTame_silver (M : CTM.{u}) : IsTame (niceSilver M) where
  pic := supplies_niceSilver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ isPicIn_silver h
  rows := supplies_niceSilver_rowPreserving.mono fun _ _ h ↦ h tailRows
  small := niceSilver_small

/-! ### The iterands at the stages without a task -/

variable {b k T B : ZFSet.{u}}

/-- Cohen forcing on `T` and Silver forcing outside `T`. -/
noncomputable abbrev cohenSilver (hT : T ∈ M.carrier) : CSIterSpec M (aleph2In M.carrier) :=
  mix (niceCohen M) (niceSilver M) hT

/-- Cohen forcing and Silver forcing at the even stages, and Hechler forcing at the odd stages. -/
noncomputable abbrev hechlerMix (hT : T ∈ M.carrier) : CSIterSpec M (aleph2In M.carrier) :=
  alternate (cohenSilver hT) (niceHechler M)

/-- The iteration is tame. -/
theorem isTame_hechlerMix (hT : T ∈ M.carrier) : IsTame (hechlerMix hT) :=
  isTame_mix _ (isTame_mix hT (isTame_cohen M) (isTame_silver M)) (isTame_hechler M)

/-- The iterands preserve the rows used for escaping pairs. -/
theorem hechlerMix_keepsEscape (hT : T ∈ M.carrier) :
    Supplies (hechlerMix hT) fun N Q ↦ KeepsEscape N.carrier Q :=
  CreatureTower.supplies_mix _ (CreatureTower.supplies_mix hT
    (supplies_niceCohen_rowPreserving.mono fun _ _ h ↦ h.keepsEscape)
    (supplies_niceSilver_rowPreserving.mono fun _ _ h ↦ h.keepsEscape))
    (supplies_niceSpec _ _ _ fun _ hN ↦ by
      obtain ⟨e, he, hc⟩ := exists_isCopy_hechler _ _ hN
      exact (sigmaLinkedIn_of_isSigmaCentredIn (hc.isSigmaCentredIn rfl rfl he)).keepsEscape)

/-- The iterands preserve Souslin trees. -/
theorem hechlerMix_preservesSouslin (hT : T ∈ M.carrier) :
    Supplies (hechlerMix hT) PreservesSouslin :=
  CreatureTower.supplies_mix _ (CreatureTower.supplies_mix hT
    (supplies_niceSpec _ _ _ fun _ hN ↦ preservesSouslin_of_countable
      (isPicIn_cohenBounded hN).proper
      ((cohenBounded_P (hV := hN)).symm ▸ isCountableIn_rndBinSeqs))
    supplies_niceSilver_preservesSouslin)
    (supplies_niceSpec _ _ _ fun _ hN ↦ by
      obtain ⟨e, he, hc⟩ := exists_isCopy_hechler _ _ hN
      exact preservesSouslin_of_isSigmaCentredIn (hc.isSigmaCentredIn rfl rfl he))

/-- The avoiding posets preserve the rows used for escaping pairs. -/
theorem supplies_avoid_keepsEscape (hB : B ∈ M.carrier) (hb : b ∈ M.carrier) :
    Supplies (avoidSpec hB hb) fun N Q ↦ KeepsEscape N.carrier Q :=
  (avoidData hB).supplies_spec hb fun _ hN _ _ hc hg ↦ (sigmaLinkedIn_of_isSigmaCentredIn
    (isSigmaCentredIn_poset (hN aleph1In_mem) (hN hB) hc hg)).keepsEscape

/-! ### The last model -/

section Iteration

variable (hB : B ∈ M.carrier) (hb : b ∈ M.carrier) (hT : T ∈ M.carrier)
  {R : CSIterSpec M (aleph2In M.carrier)}

/-- The iteration is prepared, if it agrees with the given one at the stages without a task. -/
private theorem prepared (hCH : CHIn M.carrier) (hBe : SplitsFreeStages M b)
    (h1 : Reaching M.carrier T) (h2 : Reaching M.carrier (aleph2In M.carrier \ T))
    (hR : IsTame R) (hRk : Supplies R fun N Q ↦ KeepsEscape N.carrier Q)
    (hRs : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
      SameStage (withAvoid hB hb R) (hechlerMix hT) β)
    {G : Set ZFSet.{u}} (hG : IsGeneric (last (withAvoid hB hb R)) G) :
    Prepared (withAvoid hB hb R) hG := by
  have := (M.extend _ hG).model
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have key {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
      (h : CountablyBounded (M.extend _ hG).carrier ξ) :
      SameStage (withAvoid hB hb R) (cohenSilver hT) ξ := by
    have he := mem_evens_of_isLimitOrdinal hξ (isLimitOrdinal_of_countablyBounded
      (isOrdinal_aleph2In.mem hξ) (hsub (TransitiveModel.trans aleph2In_mem hξ)) h)
    exact (hRs ξ hξ (hBe.even ξ he hξ)).trans (.mix_left _ he)
  refine ⟨hR.allPic hB hb, hCH, fun γ hγ K hK ↦ withAvoid_stage hB hb
    (Φ := fun N Q ↦ KeepsEscape N.carrier Q) (supplies_avoid_keepsEscape hB hb) hRk hγ hK,
    _, _, h2, h1, fun ξ hξ hξT h ↦ ?_, fun ξ hξ hξT h ↦ ?_⟩
  · exact ((key hξ h).trans (.mix_right _ (ZFSet.mem_sdiff.mp hξT).2)).stage supplies_niceSilver
      hξ _
  · exact ((key hξ h).trans (.mix_left _ hξT)).stage (Φ := Separable)
      (supplies_niceSpec _ _ _ fun _ hN ↦ separable_cohenBounded hN) hξ _

end Iteration

/-- **An uncountable `Q`-set with `𝔰 = ℵ₁` and `𝔟 = cov(ℳ) = ℵ₂` in the last model of a prepared
iteration.** There are models with and without Souslin trees; in both `𝔠 = 2^ℵ₁ = ℵ₂`, and every
`ω`-hitting family has an `ω`-hitting subfamily of size at most `ℵ₁`. -/
theorem exists_prepared_qSet_hechler (sh : Bool) :
    ∃ (M : CTM.{u}) (S : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (last S) G), Prepared S hG ∧
        ContinuumEqAleph2In (M.extend _ hG).carrier ∧ SmallHittingIn (M.extend _ hG).carrier ∧
        (withQSet true true true true true false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false :=
    ⟨hD, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  have hCH := hM.ch
  obtain ⟨b, hb, hBk, hBe⟩ := exists_splitsFreeStages hGCH
  obtain ⟨x, i, B, hx⟩ := Avoid.exists_codes (N := M.carrier)
  have hB := hx.B_mem
  obtain ⟨T, hT, h1, h2⟩ := exists_reaching_split (diamondStatIn_of_satisfies_axL hL)
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hR := isTame_hechlerMix hT
  have hRk := hechlerMix_keepsEscape hT
  have hf := isFunction_of_isFunc hBk.1
  have hfree {R : CSIterSpec M (aleph2In M.carrier)}
      (hRs : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage R (hechlerMix hT) β) :
      ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
        SameStage (withAvoid hB hb R) (hechlerMix hT) β := fun β hβ h ↦
    (SameStage.mix_right _ fun hs ↦ ((mem_tasks hf hβ h).mp hs).1 rfl).trans (hRs β hβ h)
  have key {R : CSIterSpec M (aleph2In M.carrier)} (hR : IsTame R)
      (hRk : Supplies R fun N Q ↦ KeepsEscape N.carrier Q)
      (hRs : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage R (hechlerMix hT) β)
      {G : Set ZFSet.{u}} (hG : IsGeneric (last (withAvoid hB hb R)) G)
      (hTr : sh ↔ ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
      Prepared (withAvoid hB hb R) hG ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
        SmallHittingIn (M.extend _ hG).carrier ∧
        (withQSet true true true true true false false sh).Holds (M.extend _ hG).carrier := by
    have hAll := hR.allPic hB hb
    have hco := (hBe.cofinally (hfree hRs)).2
    obtain ⟨hQ, hc, hs, hsm⟩ := hR.last_model hB hb hx hCH hBk.1 hBk.2 hG
    have hbd := hAll.not_bounding hCH hG (hco AddsDominating
      (supplies_niceSpec _ _ _ fun _ hN ↦ addsDominating_hechler _ _ hN))
    have hcov := hAll.not_meagreCovering hCH hG (hco AddsCohen
      (supplies_niceSpec _ _ _ fun _ hN ↦ addsCohen_hechler _ _ hN))
    have hv : InvariantValues (M.extend _ hG).carrier true true true true true false false :=
      .of_large (iff_of_true rfl hs) (iff_of_true rfl hbd) (iff_of_true rfl hcov)
        (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd))
        (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd)
        (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)
    exact ⟨prepared hB hb hT hCH hBe h1 h2 hR hRk (hfree hRs) hG, hc, hsm, hv.holds_withQSet hc hQ
      (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) hTr⟩
  cases sh with
  | false =>
    obtain ⟨G, hG, -⟩ := exists_generic M (last (withAvoid hB hb (hechlerMix hT)))
      (ForcingPoset.one_mem_P _)
    exact ⟨M, _, G, hG, key hR hRk (fun _ _ _ ↦ ⟨rfl, rfl, rfl⟩) hG
      (iff_of_false Bool.false_ne_true (not_not_intro (existsSouslinTree_of_stages hM
        (hR.allPic hB hb) (fun γ hγ K hK ↦ withAvoid_stage hB hb
          (supplies_avoid_preservesSouslin hB hb) (hechlerMix_preservesSouslin hT) hγ hK) hG)))⟩
  | true =>
    obtain ⟨G, hG, -⟩ := exists_generic M
      (last (withAvoid hB hb (withTrees hb hk (hechlerMix hT)))) (ForcingPoset.one_mem_P _)
    exact ⟨M, _, G, hG, key (hR.withTrees hb hk) (withTrees_keepsEscape hb hk hRk)
      (fun _ hβ h ↦ sameStage_withTrees hb hk hBk hβ h) hG
      (iff_of_true rfl (hR.no_souslinTree hB hb hk hkf hCH hBk.1 hBk.2 hG))⟩

end TopologyByExample.Forcing.BranchingTower
