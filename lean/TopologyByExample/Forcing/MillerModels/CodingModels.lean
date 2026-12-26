/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
public import TopologyByExample.Forcing.MillerModels.UltraApproximation
public import TopologyByExample.Forcing.MillerModels.UltraPredictor
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.MillerModels.CodeUltra
import TopologyByExample.Forcing.MillerModels.MillerUltraPredictor
import all TopologyByExample.Forcing.MillerModels.QSetGrouping

/-!
# Miller's principles with an uncountable `Q`-set and small nonmeagre sets

We iterate the posets which code the subsets of an uncountable set of reals, Miller forcing and,
optionally, Souslin trees over a model of GCH, with Miller forcing at the limit stages. Each of
these posets preserves P-points and has the Laver property modulo P-points, and Miller forcing adds
a grouping function and a predictor. So Miller reaping, Miller grouping and Miller approximation
hold in the last model, which has an uncountable `Q`-set and `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`.

The proof of the profile repeats that in `Forcing/MillerModels/QSetGrouping.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {b k : ZFSet.{u}}

private theorem supplies_miller_predictor : Supplies (millerIterSpec M) fun N Q ↦
    AddsGrouping N Q ∧ AddsUltraPredictor N Q :=
  supplies_miller.mono fun N _ h ↦ h ▸ ⟨addsGrouping_miller N, addsUltraPredictor_miller N⟩

private theorem supplies_miller_pPoints : Supplies (millerIterSpec M) fun N Q ↦
    PreservesPPoints N Q ∧ HasUltraLaverProperty N Q :=
  supplies_miller.mono fun _ _ h ↦ h ▸ ⟨fun _ hu _ hH ↦ PPointLimit.generates_of_decisions hu
    (fun _ _ h _ ht ↦ MillerPPoint.decisions hu h ht) hH,
    hasLaverProperty_miller.hasUltraLaverProperty⟩

private theorem _root_.TopologyByExample.Forcing.RowHitting.TotallyProper.pPoints {N : CTM.{u}}
    {Q : ForcingPoset N.carrier} (h : RowHitting.TotallyProper N.carrier Q) :
    PreservesPPoints N Q ∧ HasUltraLaverProperty N Q :=
  ⟨h.preservesPPoints, (hasLaverProperty_of_totallyProper h).hasUltraLaverProperty⟩

private theorem supplies_tree_pPoints (hk : k ∈ M.carrier) (hb : b ∈ M.carrier) :
    Supplies (treeSpec M hk hb) fun N Q ↦ PreservesPPoints N Q ∧ HasUltraLaverProperty N Q :=
  (treeData M hk).supplies_spec hb fun N hN c g hc hg ↦ by
    refine RowHitting.TotallyProper.pPoints ?_
    change RowHitting.TotallyProper N.carrier
      (treeStage N.carrier (hN digits_mem) (hN aleph1In_mem) (hN hk) hc hg)
    by_cases h : IsTask N.carrier (aleph1In M.carrier)
        (treeOf N.carrier (digits M.carrier) (aleph1In M.carrier) k c g)
    · rw [treeStage_tree h]
      exact PartitionQSet.totallyProper_souslinTree _ h.2
    · rw [treeStage_one h]
      exact totallyProper_of_subsingleton fun p hp q hq ↦
        (ZFSet.mem_singleton.mp hp).trans (ZFSet.mem_singleton.mp hq).symm

private theorem atStages_coding {D : RandomGuess.CodingGround M} (hb : b ∈ M.carrier)
    {T : CSIterSpec M (aleph2In M.carrier)} (hT : Supplies T fun N Q ↦
      PreservesPPoints N Q ∧ HasUltraLaverProperty N Q) : AtStages (D.spec hb T) fun N Q ↦
        PreservesPPoints N Q ∧ HasUltraLaverProperty N Q := by
  intro γ hγ K hK
  by_cases hs : γ ∈ tasks M b
  · obtain ⟨hN, Y, hY, he⟩ := mix_of_mem _ (RandomGuess.supplies_code D.ground hb) hγ hs hK
    exact (congrArg (fun Q ↦ PreservesPPoints _ Q ∧ HasUltraLaverProperty _ Q) he).mpr
      ⟨RandomGuess.preservesPPoints_codePoset D.ground hN hY,
        RandomGuess.hasUltraLaverProperty_codePoset D.ground hN hY⟩
  · exact mix_of_notMem _ hT hγ hs hK

variable (sh : Bool)

/-- The model of `Forcing.exists_qSet_coding`, with a bookkeeping function which gives Miller
forcing at the limit stages. All iterands preserve P-points and have the Laver property modulo
P-points. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_coding_pPoints :
    ∃ (M : CTM.{u}) (D : RandomGuess.CodingGround M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧
      AtLimits (D.spec hb T) (fun N Q ↦ AddsGrouping N Q ∧ AddsUltraPredictor N Q) ∧
      AtStages (D.spec hb T) (fun N Q ↦ PreservesPPoints N Q ∧ HasUltraLaverProperty N Q) ∧
      D.Companion T ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false false false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := UniverseProfile.exists_codingGround M (hM.gch rfl)
  obtain ⟨b, hb, hB, hl⟩ := exists_limitBook (hM.gch rfl)
  obtain ⟨hbf, hbs⟩ := hB
  have hf := isFunction_of_isFunc hbf
  obtain ⟨T, hT, hg, hpp, h⟩ : ∃ T, D.Companion T ∧
      AtLimits (D.spec hb T) (fun N Q ↦ AddsGrouping N Q ∧ AddsUltraPredictor N Q) ∧
      Supplies T (fun N Q ↦ PreservesPPoints N Q ∧ HasUltraLaverProperty N Q) ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) ∧
      Cofinally (D.spec hb T) AddsUnbounded := by
    cases sh
    · have hT := RandomGuess.companion_miller D
      refine ⟨_, hT, atLimits_mix supplies_miller_predictor ⟨hbf, hbs⟩ hl, supplies_miller_pPoints,
        fun G hG ↦ ⟨iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_of_stages hM (hT.allPic D.ground hb) (fun γ hγ K hK ↦ ?_) hG)),
        fun α hα ↦ ?_⟩⟩
      · have hc := RandomGuess.CodingGround.catching hb hT (ZFSet.mem_insert_of_mem _ hγ) hK
        by_cases hs : γ ∈ tasks M b
        · obtain ⟨hN, Y, hY, he⟩ :=
            mix_of_mem _ (RandomGuess.supplies_code D.ground hb) hγ hs hK
          exact (congrArg (PreservesSouslin _) he).mpr
            (RandomGuess.preservesSouslin_codePoset D.ground hN hY hc)
        · exact (congrArg (PreservesSouslin _) (mix_of_notMem _ supplies_miller hγ hs hK)).mpr
            (preservesSouslin_miller _)
      · obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
        exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ supplies_miller_addsUnbounded hβ
          (fun hs ↦ ((mem_tasks hf hβ hβb).mp hs).1 rfl) hK⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hT := RandomGuess.companion_trees D hb hk
      refine ⟨_, hT, atLimits_mix_mix supplies_miller_predictor ⟨hbf, hbs⟩ hl,
        supplies_withTrees hb hk (supplies_tree_pPoints hk hb) supplies_miller_pPoints,
        fun G hG ↦ ⟨iff_of_true rfl (not_existsBinarySouslinTreeIn_of_trees hb hk hkf
        (hT.allPic D.ground hb) hCH (hT.small_conditions D.ground hb hCH)
        (fun β hβ c hc h0 K hK ↦ ?_) hbf hbs hG), fun α hα ↦ ?_⟩⟩
      · have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
        have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
        refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
        · exact (csIterStageQ_QP _ hβ).trans (by
            simp only [RandomGuess.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
            rfl)
        · exact (csIterStageQ_Qle _ hβ).trans (by
            simp only [RandomGuess.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
            rfl)
        · exact (csIterStageQ_Qone _ hβ).trans (by
            simp only [RandomGuess.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
            rfl)
      · obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
        refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
        have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hβb).mp h).1 rfl
        have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
        refine supplies_miller_addsUnbounded β hβ _ rfl _ ?_ ?_ ?_ K hK
        · exact (csIterStageQ_QP _ hβ).trans (by
            simp only [RandomGuess.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
            rfl)
        · exact (csIterStageQ_Qle _ hβ).trans (by
            simp only [RandomGuess.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
            rfl)
        · exact (csIterStageQ_Qone _ hβ).trans (by
            simp only [RandomGuess.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
            rfl)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨htree, hun⟩ := h G hG
  have hd := (hT.allPic D.ground hb).not_dominating hCH hG hun
  obtain ⟨hQ, hcov, hn, hbd, hs, hc, hp⟩ := RandomGuess.CodingGround.last_model hb hT (hM.gch rfl)
    hbf hbs hG fun h ↦ hd (chIn_implies_dominatingNumberEqAleph1In h)
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M, D, b, hb, T, G, hG, hM, ⟨hbf, hbs⟩, hg, atStages_coding hb hpp, hT, hc,
    holds_withQSet ?_ htree hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd)⟩
  constructor <;> simp [withQSet, withTree, *]

namespace UniverseProfile

/-- Miller reaping, Miller grouping and Miller approximation with `𝔰, 𝔟, cov(ℳ), non(ℳ) = ℵ₁ < 𝔡`,
`𝔠 = ℵ₂` and an uncountable `Q`-set. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_coding_principles : ∃ N : CTM.{u},
    (withQSet true false true false false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier := by
  obtain ⟨M, D, b, hb, T, G, hG, hM, -, hg, hP, hT, hc, h⟩ := exists_qSet_coding_pPoints.{u} sh
  have hAll := hT.allPic D.ground hb
  obtain ⟨U, hu⟩ := exists_pPoint_of_ch hM.ch
  exact ⟨_, h, hc, hu.reaping hM.ch (csIter_isProper _ hAll.proper) hG
      (csIter_generates hAll.proper (fun γ hγ K hK ↦ (hP γ hγ K hK).1) hu _ _ G hG),
    hAll.millerGroupingIn hM.ch (fun β hβ hl K hK ↦ (hg β hβ hl K hK).1) hG,
    hAll.millerApproximationIn_of_pPoints (fun γ hγ K hK ↦ (hP γ hγ K hK).1)
      (fun γ hγ K hK ↦ (hP γ hγ K hK).2) hM.ch (fun β hβ hl K hK ↦ (hg β hβ hl K hK).2) hG⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡 = 𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and a Souslin tree,
with all three of Miller's principles. -/
theorem realised_qSet_coding_principles : ∃ N : CTM.{u},
    (withQSet true false true false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier := exists_qSet_coding_principles false

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡 = 𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set and no Souslin tree,
with all three of Miller's principles. -/
theorem realised_qSet_coding_noSouslin_principles : ∃ N : CTM.{u},
    (withQSet true false true false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier := exists_qSet_coding_principles true

end UniverseProfile

end TopologyByExample.Forcing
