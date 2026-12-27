/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.BoundedQSet.Avoid
public import TopologyByExample.Forcing.CreatureModel.Interface
public import TopologyByExample.Forcing.CreatureQSet.Params
public import TopologyByExample.Forcing.JointProfiles.OneBoundInternal
public import TopologyByExample.Forcing.JointProfiles.QSets
public import TopologyByExample.Forcing.PartitionPromise.Iterand
public import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.JointProfiles.OneBoundModels
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding

/-!
# Localisation below one bound with `𝔡 = ℵ₁ < non(ℳ)` and without partitions

Splitting posets for a family of functions make the reals of the ground model meagre as long as the
family avoids slaloms. They localise functions, they give bounding extensions, and they preserve
Souslin trees. We use them in countable support iterations of length `ω₂` in place of wide trees,
together with posets which add points outside given families of closed sets. In the last models
`𝔡 = ℵ₁ < non(ℳ)`, the space `[0, 1]` is not a union of `ℵ₁` disjoint nonempty closed sets, and
localisation below one bound holds.

* With the forcings for the tasks of a bookkeeping function there is an uncountable `Q`-set.
* With the forcing with promises, over a model of `2^ℵ₁ > ℵ₂`, we have `2^ℵ₁ > 𝔠`, and a collapse
  gives `2^ℵ₁ = 𝔠` without adding an uncountable `Q`-set.

In all cases a Souslin tree remains, or we add iterands which destroy all Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation
open PartitionPromise hiding not_closedPartitionIn_of_avoiding
open PartitionForcing hiding stagePoset

/-! ### Splitting posets in arbitrary iterations -/

namespace CreatureModel.SplittingPoset

variable {M : CTM.{u}} (F : SplittingPoset M)

/-- The iterand localises functions for the classes of widths and bounds of the splitting posets. -/
@[expose] def Localizes (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), CreatureQSet.LocalizesIn F.𝒲 F.𝓑 N.carrier (N.extend Q hH).carrier

/-- The iterand makes the reals of the model meagre if the family still avoids slaloms. -/
@[expose] def MeagreIfAvoiding (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  aleph1In N.carrier = aleph1In M.carrier → CreatureQSet.Avoiding N.carrier F.s' F.x →
    MakesMeagre N Q

variable {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The splitting posets satisfy the isomorphism condition. -/
theorem supplies_isPicIn : Supplies (F.E.spec hb) fun N Q ↦ IsPicIn N.carrier Q :=
  F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.isPicIn N hN hd hg

/-- The splitting posets give bounding extensions. -/
theorem supplies_givesBounding : Supplies (F.E.spec hb) GivesBounding :=
  F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.bounding N hN hd hg

/-- The splitting posets preserve Souslin trees. -/
theorem supplies_preservesSouslin : Supplies (F.E.spec hb) PreservesSouslin :=
  F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.souslin N hN hd hg

/-- The splitting posets localise functions. -/
theorem supplies_localizes : Supplies (F.E.spec hb) F.Localizes :=
  F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.localizes N hN hd hg

/-- The splitting posets make the reals meagre if the family avoids slaloms. -/
theorem supplies_meagreIfAvoiding : Supplies (F.E.spec hb) F.MeagreIfAvoiding :=
  F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.meagre N hN hd hg

/-- The splitting posets can be used at the stages without a task. -/
theorem isBackdrop : IsBackdrop (F.E.spec hb) where
  pic := F.supplies_isPicIn hb
  bounding := F.supplies_givesBounding hb
  small := fun _ _ hcc hs ↦ F.E.names_small hcc hs F.small F.size

/-- Iterands with the slalom property localise functions. -/
theorem supplies_localizes_of_slalom {A : CSIterSpec M (aleph2In M.carrier)}
    (h : SuppliesSlalom A) : Supplies A F.Localizes := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK H hH
  exact localizesIn_of_slalom (V := (M.extend P hK).carrier)
    (subset_genericExtension P hK.one_mem) (h β hβ P ho Q h₁ h₂ h₃ K hK H hH) _ _

variable {F} {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S)
  (hL : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
    F.Localizes (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))

include hAll hL

/-- An iteration whose iterands localise functions localises functions over the ground model. -/
theorem localizesIn_of_stages {β : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S hβ) G) :
    CreatureQSet.LocalizesIn F.𝒲 F.𝓑 M.carrier (M.extend _ hG).carrier :=
  CreatureQSet.localizesIn_iteration F.bound_width F.bound_pow ⟨_, F.bound_P⟩ hAll.proper hL
    (ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)) hβ hG

/-- If all iterands localise functions and splitting posets occur at arbitrarily late stages, then
`non(ℳ) > ℵ₁` in the last model. -/
theorem not_meagreUniformityEqAleph1In_of_stages (hCH : CHIn M.carrier)
    (hc : Cofinally S F.MeagreIfAvoiding) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
  refine hAll.not_meagreUniformity hCH hG fun α hα ↦ ?_
  obtain ⟨β, hβ, hαβ, h⟩ := hc α hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  have h1 := ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK
  exact h hβ K hK h1 (F.avoiding_extend (subset_genericExtension _ hK.one_mem) h1
    (localizesIn_of_stages hAll hL _ hK))

/-- If all iterands localise functions for the widths and the bounds of the parameters, then
localisation below one bound holds in the last model. -/
theorem oneBoundLocalizationIn_of_stages (h𝒲 : F.𝒲 = CreatureQSet.widths M.carrier)
    (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier) (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    OneBoundLocalizationIn (M.extend _ hG).carrier := by
  have h := localizesIn_of_stages hAll hL (ZFSet.mem_insert _ _) hG
  rw [h𝒲, h𝓑] at h
  exact h.oneBoundLocalizationIn (subset_genericExtension _ hG.one_mem) hCH
    (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG)

end CreatureModel.SplittingPoset

/-! ### With an uncountable `Q`-set -/

/-- **Localisation below one bound with an uncountable `Q`-set and `𝔡 = ℵ₁ < non(ℳ)`, without
partitions, with the profile.** The model is an iteration of the forcings for the tasks, of
splitting posets and of Souslin trees. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_noPartition_splitting (sh : Bool) :
    ∃ (M : CTM.{u}) (D : Ground M.carrier) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ IsBackdrop T ∧
      (withQSet true false false false true false false sh).Holds (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      OneBoundLocalizationIn (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨E⟩ := CreatureQSet.exists_params hCH
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts E)
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book (hM.gch rfl)
  have hf := isFunction_of_isFunc hbf
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  have hR := F.isBackdrop hb
  have hRm := F.supplies_meagreIfAvoiding hb
  obtain ⟨T, hT, hTL, h⟩ : ∃ T, IsBackdrop T ∧ Supplies T F.Localizes ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) ∧
      Cofinally (withTasks D hb T) F.MeagreIfAvoiding := by
    cases sh
    · refine ⟨F.E.spec hb, hR, F.supplies_localizes hb, fun G hG ↦
        ⟨iff_of_false Bool.false_ne_true (not_not_intro (existsSouslinTree_of_stages hM
          (hR.allPic D hb) (fun γ hγ K hK ↦ withTasks_stage D hb
            (supplies_task_preservesSouslin D hb) (F.supplies_preservesSouslin hb) hγ hK) hG)),
          fun α hα ↦ ?_⟩⟩
      obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
      exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ hRm hβ
        (fun hs ↦ ((mem_tasks hf hβ hβb).mp hs).1 rfl) hK⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      refine ⟨_, hR.withTrees hb hk, supplies_withTrees hb hk
        (F.supplies_localizes_of_slalom (supplies_tree_slalom M hk hb)) (F.supplies_localizes hb),
        fun G hG ↦ ⟨iff_of_true rfl (hR.no_souslinTree hb hk D hkf hCH hbf hbs hG),
          fun α hα ↦ ?_⟩⟩
      obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
      refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
      have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hβb).mp h).1 rfl
      have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
      refine hRm β hβ _ rfl _ ?_ ?_ ?_ K hK
      · exact (csIterStageQ_QP _ hβ).trans (by
          simp only [withTasks, withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)
      · exact (csIterStageQ_Qle _ hβ).trans (by
          simp only [withTasks, withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)
      · exact (csIterStageQ_Qone _ hβ).trans (by
          simp only [withTasks, withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, ha, hc, hp, hd⟩ := hT.last_model D hb C (hM.gch rfl) hbf hbs hG
  obtain ⟨htree, hm⟩ := h G hG
  have hAll := hT.allPic D hb
  have hL := fun γ (hγ : γ ∈ aleph2In M.carrier) K hK ↦ withTasks_stage D hb
    (F.supplies_localizes_of_slalom (supplies_task_slalom D hb)) hTL hγ (K := K) hK
  have hn := SplittingPoset.not_meagreUniformityEqAleph1In_of_stages hAll hL hCH hm hG
  exact ⟨M, D, b, hb, T, G, hG, hM, ⟨hbf, hbs⟩, hT,
    (InvariantValues.of_dominating hd (iff_of_true rfl hn) (iff_of_false Bool.false_ne_true
      (not_closedPartitionIn_of_avoiding ha))).holds_withQSet hc hQ
        (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
          (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd)) htree, hc,
    SplittingPoset.oneBoundLocalizationIn_of_stages hAll hL h𝒲 h𝓑 hCH hG⟩

/-! ### Without uncountable `Q`-sets -/

/-- The forcing with promises localises functions. -/
private theorem supplies_promise_localizes {M : CTM.{u}} (F : SplittingPoset M) :
    Supplies (promiseSpec M aleph2In_mem isOrdinal_aleph2In) F.Localizes :=
  F.supplies_localizes_of_slalom
    ((supplies_promise_finitelyDecisive M _ _).mono fun _ _ h _ hH ↦ h.slalom hH)

/-- **Localisation below one bound with a Souslin tree and `𝔡 = ℵ₁ < non(ℳ)`, without partitions,
with the profile.** The model `N` is obtained by a last step from the extension of `M` by the
iteration which alternates the forcing with promises with splitting posets. -/
theorem exists_noPartition_splitting_tree (power : Bool) :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (alternate (promiseSpec M aleph2In_mem isOrdinal_aleph2In)
        (F.E.spec hb)) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  obtain ⟨E⟩ := CreatureQSet.exists_params hCH
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts E)
  have hb := empty_mem M.carrier
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hAll : AllPic (alternate (promiseSpec M hκ ho) (F.E.spec hb)) :=
    allPic_alternate (supplies_promise_isPicIn M hκ ho) (F.supplies_isPicIn hb)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (alternate (promiseSpec M hκ ho)
    (F.E.spec hb)) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hL := fun γ (hγ : γ ∈ aleph2In M.carrier) K hK ↦
    alternate_stage (supplies_promise_localizes F) (F.supplies_localizes hb) hγ (K := K) hK
  have hc := hAll.continuumEqAleph2In hCH hG (supplies_promise_addsReal M hκ ho).cofinally_left
  have hv : InvariantValues (M.extend _ hG).carrier true false false false true false false :=
    .of_dominating (alternate_dominatingNumberEqAleph1In hCH hAll
        (supplies_promise_givesBounding M hκ ho) (F.supplies_givesBounding hb) hG)
      (iff_of_true rfl (SplittingPoset.not_meagreUniformityEqAleph1In_of_stages hAll hL hCH
        (F.supplies_meagreIfAvoiding hb).cofinally_right hG))
      (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding
        ((promiseStages_alternate hκ ho _).avoiding hCH hAll hG)))
  obtain ⟨T, hTM, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hT := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    alternate_stage ((supplies_promise_finitelyDecisive M hκ ho).mono
        fun _ _ ↦ preservesSouslin_of_finitelyDecisive)
      (F.supplies_preservesSouslin hb) hγ hK H hH T
      (subset_genericExtension _ hK.one_mem hTM)) hTM hTS _ (ZFSet.mem_insert _ _) G hG
  obtain ⟨N, hN, h⟩ := exists_withTree_of_power power _ (hv.cell_withTree true hc
    (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl))))
    ⟨T, subset_genericExtension _ hG.one_mem hTM, hT⟩ hc
  exact ⟨M, F, _, hb, G, hG, N, hM, hc, hN, h, hN.continuumEqAleph2In hc,
    hN.sameReals.oneBoundLocalizationIn
      (SplittingPoset.oneBoundLocalizationIn_of_stages hAll hL h𝒲 h𝓑 hCH hG)⟩

/-- **Localisation below one bound with Souslin's hypothesis and `𝔡 = ℵ₁ < non(ℳ)`, without
partitions, with the profile.** The forcing with promises is used at limit stages, splitting posets
at the other even stages, and the poset destroying Souslin trees at the odd stages. The model `N` is
obtained by a last step from the extension of `M`. -/
theorem exists_noPartition_splitting_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (souslinFree
        (limitMix (promiseSpec M aleph2In_mem isOrdinal_aleph2In) (F.E.spec hb)))
          (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  obtain ⟨E⟩ := CreatureQSet.exists_params hCH
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts E)
  have hb := empty_mem M.carrier
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hAll : AllPic (souslinFree (limitMix (promiseSpec M hκ ho) (F.E.spec hb))) :=
    allPic_souslinFree (supplies_limitMix (supplies_promise_isPicIn M hκ ho)
      (F.supplies_isPicIn hb))
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree
    (limitMix (promiseSpec M hκ ho) (F.E.spec hb))) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have hL := fun γ (hγ : γ ∈ aleph2In M.carrier) K hK ↦
    alternate_stage (supplies_limitMix (supplies_promise_localizes F) (F.supplies_localizes hb))
      (F.supplies_localizes_of_slalom ((supplies_treePoset_totallyProper hκ ho).mono
        fun _ _ h _ hH ↦ slalom_of_totallyProper h hH)) hγ (K := K) hK
  have hc := hAll.continuumEqAleph2In hCH hG (supplies_promise_addsReal M hκ ho).cofinally_limit
  have hS := hAll.not_existsBinarySouslinTreeIn hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ :=
      (supplies_treePoset_destroys (M := M) hκ ho).cofinally_right
        (A := limitMix (promiseSpec M hκ ho) (F.E.spec hb)) α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ h hβ K hK
      (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩
  have hv : InvariantValues (M.extend _ hG).carrier true false false false true false false :=
    .of_dominating (alternate_dominatingNumberEqAleph1In hCH hAll
        (supplies_limitMix (supplies_promise_givesBounding M hκ ho) (F.supplies_givesBounding hb))
        (supplies_treePoset_givesBounding _ _) hG)
      (iff_of_true rfl (SplittingPoset.not_meagreUniformityEqAleph1In_of_stages hAll hL hCH
        (F.supplies_meagreIfAvoiding hb).cofinally_nonlimit hG))
      (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding
        ((promiseStages_limitMix hκ ho _ _).avoiding hCH hAll hG)))
  obtain ⟨N, hN, h⟩ := exists_withoutTree_of_power power _ (hv.cell_withoutTree true hc
    (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)))) hS hc
  exact ⟨M, F, _, hb, G, hG, N, hM, hc, hN, h, hN.continuumEqAleph2In hc,
    hN.sameReals.oneBoundLocalizationIn
      (SplittingPoset.oneBoundLocalizationIn_of_stages hAll hL h𝒲 h𝓑 hCH hG)⟩

/-! ### The six profiles -/

namespace UniverseProfile

/-- The profile of `realised_noPartition_uniformity_power` (if `power` is true) or of
`realised_noPartition_uniformity`, with localisation below one bound. -/
theorem exists_noPartition_uniformity_localization (power : Bool) : ∃ N : CTM.{u},
    (withTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, b, hb, G, hG, N, -, -, -, h⟩ := exists_noPartition_splitting_tree.{u} power
  exact ⟨N, h⟩

/-- The profile of `realised_noSouslin_noPartition_uniformity`, with localisation below one
bound. -/
theorem exists_noPartition_uniformity_noTree_localization (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, b, hb, G, hG, N, -, -, -, h⟩ := exists_noPartition_splitting_noTree.{u} power
  exact ⟨N, h⟩

/-- An uncountable `Q`-set with `𝔡 = ℵ₁ < non(ℳ)`, without partitions, with localisation below one
bound. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_noPartition_uniformity_localization (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false false false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, D, b, hb, T, G, hG, -, -, -, h⟩ := exists_qSet_noPartition_splitting.{u} sh
  exact ⟨_, h⟩

assert_standard_axioms exists_noPartition_uniformity_localization
assert_standard_axioms exists_noPartition_uniformity_noTree_localization
assert_standard_axioms exists_qSet_noPartition_uniformity_localization

end UniverseProfile

end TopologyByExample.Forcing
