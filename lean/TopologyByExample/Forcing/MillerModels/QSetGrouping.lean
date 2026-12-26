/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
public import TopologyByExample.Forcing.JointProfiles.OneBoundInternal
public import TopologyByExample.Forcing.MillerModels.IterationGrouping
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FiniteNorm.Instance
import TopologyByExample.Forcing.JointProfiles.QSetLocalization
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.MillerModels.GoodFamilyGrouping
import all TopologyByExample.Forcing.BoundedQSet.NoSouslin
import all TopologyByExample.Forcing.CreatureModel.Final
import all TopologyByExample.Forcing.CreatureModel.Iteration
import all TopologyByExample.Forcing.CreatureModel.Model
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.CreatureTower.Final
import all TopologyByExample.Forcing.CreatureTower.Model
import all TopologyByExample.Forcing.FiniteNorm.AlternateModel
import all TopologyByExample.Forcing.FiniteNorm.Instance
import all TopologyByExample.Forcing.FiniteNorm.Iterand
import all TopologyByExample.Forcing.JointProfiles.CreatureQSets
import all TopologyByExample.Forcing.LaverAlternation.Iteration
import all TopologyByExample.Forcing.MeasuredModel.Final
import all TopologyByExample.Forcing.MeasuredModel.Rows
import all TopologyByExample.Forcing.RandomGuess.Assembly
import all TopologyByExample.Forcing.RandomGuess.Final
import all TopologyByExample.Forcing.RandomGuess.Model

/-!
# Miller grouping with uncountable `Q`-sets

The iterations which code the subsets of an uncountable set of reals use Miller forcing, Laver
forcing or the forcing with good families at the stages for which the bookkeeping gives the empty
set. We choose a bookkeeping function which gives the empty set at all limit stages. Then these
posets, which are grouping, are used at the limit stages, and Miller grouping holds in the last
model. All values of the profile and localisation below one bound are proved as for any other
bookkeeping function.

The proofs of the profiles repeat those in `Forcing/JointProfiles/CreatureQSets.lean` and
`Forcing/LaverAlternation/Iteration.lean`.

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

/-! ### Bookkeeping -/

/-- The bookkeeping function gives the empty set at limit stages. -/
@[expose] def EmptyAtLimits (M : CTM.{u}) (b : ZFSet.{u}) : Prop :=
  ∀ β ∈ aleph2In M.carrier, IsLimitOrdinal β → ZFSet.pair β ∅ ∈ b

/-- Over a model of GCH there is a bookkeeping function which gives the empty set at limit
stages. -/
theorem exists_limitBook (hGCH : GCHIn M.carrier) :
    ∃ b ∈ M.carrier, IsBookkeeping M b ∧ EmptyAtLimits M b := by
  obtain ⟨b, hb, hbf, hbs, hbe⟩ := CreatureTower.exists_oddBook_empty hGCH
  refine ⟨b, hb, ⟨hbf, fun x hx α hα ↦ ?_⟩, fun β hβ hl ↦ ?_⟩
  · obtain ⟨β, hβ, hαβ, -, h⟩ := hbs x hx α hα
    exact ⟨β, hβ, hαβ, h⟩
  · obtain ⟨x, hx, -⟩ := hbf.2 β hβ
    exact hbe β (mem_evens_of_isLimitOrdinal hβ hl) x hx ▸ hx

section AtLimits

variable {A B R : CSIterSpec M (aleph2In M.carrier)}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- The second iteration is used at the limit stages if these have no task. -/
private theorem atLimits_mix (h : Supplies R Φ) (hB : IsBookkeeping M b) (hl : EmptyAtLimits M b)
    {hS : tasks M b ∈ M.carrier} : AtLimits (mix A R hS) Φ := fun β hβ hβl _ hK ↦
  mix_of_notMem _ h hβ (fun hs ↦
    ((mem_tasks (isFunction_of_isFunc hB.1) hβ (hl β hβ hβl)).mp hs).1 rfl) hK

/-- The third iteration is used at the limit stages if these have neither a task nor a tree. -/
private theorem atLimits_mix_mix (h : Supplies R Φ) (hB : IsBookkeeping M b)
    (hl : EmptyAtLimits M b) {hS : tasks M b ∈ M.carrier} {hS' : tagged M b ∈ M.carrier} :
    AtLimits (mix A (mix B R hS') hS) Φ := by
  intro β hβ hβl K hK
  have hf := isFunction_of_isFunc hB.1
  have hs : β ∉ tasks M b := fun hs ↦ ((mem_tasks hf hβ (hl β hβ hβl)).mp hs).1 rfl
  have ht : β ∉ tagged M b := fun h ↦
    ZFSet.notMem_empty _ ((mem_tagged hf hβ (hl β hβ hβl)).mp h)
  refine h β hβ _ rfl _ ?_ ?_ ?_ K hK
  · exact (csIterStageQ_QP _ hβ).trans (by
      simp only [mix, ite_eq_right hs, ite_eq_right ht]
      rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by
      simp only [mix, ite_eq_right hs, ite_eq_right ht]
      rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by
      simp only [mix, ite_eq_right hs, ite_eq_right ht]
      rfl)

end AtLimits

private theorem supplies_miller_addsGrouping : Supplies (millerIterSpec M) AddsGrouping :=
  supplies_miller.mono fun N _ h ↦ h ▸ addsGrouping_miller N

private theorem supplies_laver_addsGrouping : Supplies (laverIterSpec M) AddsGrouping :=
  supplies_laver.mono fun N _ h ↦ h ▸ addsGrouping_laver N

variable (sh : Bool)

/-! ### Splitting posets and Miller forcing -/

/-- The model of `Forcing.exists_qSet_splitting`, with a bookkeeping function which gives grouping
posets at the limit stages. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_splitting_atLimits :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧
      AtLimits (F.withSplitting hb T) AddsGrouping ∧ F.𝒲 = widths M.carrier ∧
      F.𝓑 = CreatureQSet.Bound M.carrier ∧
      F.IsPartner T ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false true false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨b, hb, hB, hl⟩ := exists_limitBook (hM.gch rfl)
  obtain ⟨T, hT, hg, h⟩ : ∃ T, F.IsPartner T ∧
      AtLimits (F.withSplitting hb T) AddsGrouping ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) ∧
      Cofinally (F.withSplitting hb T) AddsUnbounded := by
    cases sh
    · exact ⟨_, isPartner_miller F, atLimits_mix supplies_miller_addsGrouping hB hl,
        fun G hG ↦ ⟨iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_withSplitting hb hM (isPartner_miller F).toIsLocalizing
          (supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N) hG)),
        cofinally_withSplitting hb supplies_miller_addsUnbounded hB⟩⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hT := isPartner_trees F hb hk
      exact ⟨_, hT, atLimits_mix_mix supplies_miller_addsGrouping hB hl, fun G hG ↦ ⟨iff_of_true rfl
        (no_souslinTree_withTrees hb hk hT.toIsLocalizing hkf hCH hB hG),
        cofinally_withTrees hb hk supplies_miller_addsUnbounded hB⟩⟩
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨htree, hun⟩ := h G hG
  have hd := (hT.allPic hb).not_dominating hCH hG hun
  obtain ⟨hQ, hcov, hn, hbd, hs, hc, hp⟩ := hT.last_model hb (hM.gch rfl) hB.1 hB.2 hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M, F, b, hb, T, G, hG, hM, hB, hg, h𝒲, h𝓑, hT, hc, holds_withQSet ?_ htree hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd)⟩
  constructor <;> simp [withQSet, withTree, *]

/-- Over each countable transitive model there is an iteration of the forcing with good families,
whose iterands add unsplit reals, localize functions and are grouping. -/
private theorem exists_unsplitIteration_addsGrouping (M : CTM.{u}) :
    ∃ U : FiniteNorm.UnsplitIteration M (widths M.carrier) (CreatureQSet.Bound M.carrier),
      Supplies U.T AddsGrouping := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  refine ⟨.ofDescribed (FiniteNorm.fkDescribed M.carrier) (fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small) ht)
    (hasInjectionIn_trans (finSeqs_mem_of_mem hω) hω aleph1In_mem isCountableIn_finSeqs_omega
      (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))
    fun N hN _ _ _ _ ↦ ⟨FiniteNorm.fkPoset_isPicIn, FiniteNorm.fkPoset_almostBounding,
      FiniteNorm.fkPoset_souslin N, FiniteNorm.fkPoset_localizes hN,
      FiniteNorm.fkPoset_addsUnsplit N⟩, ?_⟩
  exact (FiniteNorm.fkDescribed M.carrier).supplies_spec (empty_mem M.carrier)
    fun N _ _ _ _ _ ↦ addsGrouping_fkPoset N

/-- The model of `Forcing.exists_qSet_unsplit`, with a bookkeeping function which gives grouping
posets at the limit stages. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_unsplit_atLimits :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧
      AtLimits (F.withSplitting hb T) AddsGrouping ∧ F.𝒲 = widths M.carrier ∧
      F.𝓑 = CreatureQSet.Bound M.carrier ∧
      F.IsLocalizing T ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet false false true false true false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨U, hUg⟩ : ∃ U : FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑, Supplies U.T AddsGrouping :=
    h𝒲 ▸ h𝓑 ▸ exists_unsplitIteration_addsGrouping M
  obtain ⟨b, hb, hB, hl⟩ := exists_limitBook (hM.gch rfl)
  have hU := U.supplies.mono fun _ _ h ↦ h.unsplit
  obtain ⟨T, hT, hg, h⟩ : ∃ T, FiniteNorm.IsCompanion F T ∧
      AtLimits (F.withSplitting hb T) AddsGrouping ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) ∧
      Cofinally (F.withSplitting hb T) FiniteNorm.AddsUnsplit := by
    cases sh
    · have hT := FiniteNorm.isCompanion_unsplit U
      exact ⟨_, hT, atLimits_mix hUg hB hl,
        fun G hG ↦ ⟨iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_withSplitting hb hM hT.toIsLocalizing
          (U.supplies.mono fun _ _ h ↦ h.souslin) hG)), cofinally_withSplitting hb hU hB⟩⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hT := FiniteNorm.isCompanion_trees U hb hk
      exact ⟨_, hT, atLimits_mix_mix hUg hB hl, fun G hG ↦ ⟨iff_of_true rfl
        (no_souslinTree_withTrees hb hk hT.toIsLocalizing hkf hCH hB hG),
        cofinally_withTrees hb hk hU hB⟩⟩
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨htree, hun⟩ := h G hG
  obtain ⟨hQ, hcov, hbd, hs, hc, hp⟩ := hT.last_model hb (hM.gch rfl) hB.1 hB.2 hun hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M, F, b, hb, T, G, hG, hM, hB, hg, h𝒲, h𝓑, hT.toIsLocalizing, hc,
    holds_withQSet ?_ htree hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd)⟩
  constructor <;> simp [withQSet, withTree, *]

/-- The model of `Forcing.exists_qSet_coding`, with a bookkeeping function which gives grouping
posets at the limit stages. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_coding_atLimits :
    ∃ (M : CTM.{u}) (D : RandomGuess.CodingGround M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧
      AtLimits (D.spec hb T) AddsGrouping ∧ D.Companion T ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false false false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := UniverseProfile.exists_codingGround M (hM.gch rfl)
  obtain ⟨b, hb, hB, hl⟩ := exists_limitBook (hM.gch rfl)
  obtain ⟨hbf, hbs⟩ := hB
  have hf := isFunction_of_isFunc hbf
  obtain ⟨T, hT, hg, h⟩ : ∃ T, D.Companion T ∧ AtLimits (D.spec hb T) AddsGrouping ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) ∧
      Cofinally (D.spec hb T) AddsUnbounded := by
    cases sh
    · have hT := RandomGuess.companion_miller D
      refine ⟨_, hT, atLimits_mix supplies_miller_addsGrouping ⟨hbf, hbs⟩ hl,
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
      refine ⟨_, hT, atLimits_mix_mix supplies_miller_addsGrouping ⟨hbf, hbs⟩ hl,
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
  refine ⟨M, D, b, hb, T, G, hG, hM, ⟨hbf, hbs⟩, hg, hT, hc, holds_withQSet ?_ htree hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd)⟩
  constructor <;> simp [withQSet, withTree, *]

/-- An iteration of Laver forcing and splitting posets which keeps all Souslin trees of the first
model and uses Laver forcing at the limit stages. -/
private theorem exists_alternation_souslin_atLimits (hGCH : GCHIn M.carrier)
    (F : SplittingPoset M) :
    ∃ S, LaverAlternation.IsAlternation F S ∧ AtLimits S AddsGrouping ∧
      ∀ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W → ∀ G
      (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
        IsBinarySouslinTreeIn (M.extend _ hG).carrier W := by
  obtain ⟨b, hb, hB, hl⟩ := exists_limitBook hGCH
  obtain ⟨hbf, hbs⟩ := hB
  have hT := LaverAlternation.isLocalizing_laver F
  refine ⟨F.withSplitting hb (laverIterSpec M), LaverAlternation.isAlternation hT hb hGCH hbf hbs
    (supplies_laver.mono fun _ _ h _ ↦ .laver h) (fun β hβ hβb K hK ↦ mix_of_notMem _
      supplies_laver hβ (fun hs ↦ ((mem_tasks (isFunction_of_isFunc hbf) hβ hβb).mp hs).1 rfl) hK),
    atLimits_mix supplies_laver_addsGrouping ⟨hbf, hbs⟩ hl, fun W hW hWT G hG ↦ ?_⟩
  exact souslin_iteration_of_step (hT.allPic hb).proper (fun γ hγ K hK H hH hTK ↦
    F.withSplitting_stage hb (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.souslin N hN hd hg)
      (supplies_laver.mono fun N _ h ↦ h ▸ LaverAlternation.preservesSouslin_laver N) hγ hK H hH W
        (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _ (ZFSet.mem_insert _ _) G hG

/-- An iteration of Laver forcing, splitting posets and Souslin trees with no Souslin tree in the
last model, which uses Laver forcing at the limit stages. -/
private theorem exists_alternation_noSouslin_atLimits (hGCH : GCHIn M.carrier)
    (F : SplittingPoset M) :
    ∃ S, LaverAlternation.IsAlternation F S ∧ AtLimits S AddsGrouping ∧
      ∀ G (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
      ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hB, hl⟩ := exists_limitBook hGCH
  obtain ⟨hbf, hbs⟩ := hB
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hf := isFunction_of_isFunc hbf
  have hT := LaverAlternation.isLocalizing_laverTrees F hb hk
  refine ⟨F.withSplitting hb (withTrees hb hk (laverIterSpec M)),
    LaverAlternation.isAlternation hT hb hGCH hbf hbs
    (supplies_withTrees hb hk ((treeData M hk).supplies_spec hb fun N hN c g hc hg _ ↦ ?_)
      (supplies_laver.mono fun _ _ h _ ↦ .laver h)) (fun β hβ hβb K hK ↦ ?_),
    atLimits_mix_mix supplies_laver_addsGrouping ⟨hbf, hbs⟩ hl, fun G hG ↦
    not_existsBinarySouslinTreeIn_of_trees hb hk hkf (hT.allPic hb) hCH
      (hT.small_conditions hb hCH) (fun β hβ c hc h0 K hK ↦ ?_) hbf hbs hG⟩
  · by_cases h : IsTask N.carrier (aleph1In M.carrier)
        (treeOf N.carrier (digits M.carrier) (aleph1In M.carrier) k c g)
    · exact .tree (treeOf_mem (hN digits_mem) (hN aleph1In_mem) (hN hk) hc hg) h.2
        (treeStage_tree (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk) (hc := hc)
          (hg := hg) h)
    · exact .one (treeStage_one (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk)
        (hc := hc) (hg := hg) h)
  · have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hβb).mp h).1 rfl
    have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
    refine supplies_laver β hβ _ rfl _ ?_ ?_ ?_ K hK
    · exact (csIterStageQ_QP _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
        rfl)
    · exact (csIterStageQ_Qle _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
        rfl)
    · exact (csIterStageQ_Qone _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
        rfl)
  · have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
    have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
    refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
    · exact (csIterStageQ_QP _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
        rfl)
    · exact (csIterStageQ_Qle _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
        rfl)
    · exact (csIterStageQ_Qone _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
        rfl)

/-- The model of `Forcing.exists_qSet_measured`, with a bookkeeping function which gives grouping
posets at the limit stages. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_measured_atLimits :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (S : CSIterSpec M (aleph2In M.carrier))
      (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ LaverAlternation.IsAlternation F S ∧
      AtLimits S AddsGrouping ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true true true false true true false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨U, D, F, s, hs, hD, hF⟩ := MeasuredModel.exists_isMeasured hCH
  obtain ⟨S, hS, hg, hT⟩ : ∃ S, LaverAlternation.IsAlternation F S ∧
      AtLimits S AddsGrouping ∧ ∀ G
      (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
        (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
    cases sh
    · obtain ⟨W, hW, hWT⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
      obtain ⟨S, hS, hg, hT⟩ := exists_alternation_souslin_atLimits (hM.gch rfl) F
      exact ⟨S, hS, hg, fun G hG ↦ iff_of_false Bool.false_ne_true (not_not_intro
        ⟨W, subset_genericExtension _ hG.one_mem hW, hT W hW hWT G hG⟩)⟩
    · obtain ⟨S, hS, hg, hT⟩ := exists_alternation_noSouslin_atLimits (hM.gch rfl) F
      exact ⟨S, hS, hg, fun G hG ↦ iff_of_true rfl (hT G hG)⟩
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M S (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hs, hBo⟩ := MeasuredModel.splitting_and_borel UniverseProfile.splittingKeeps hCH hD hF
    hS hG
  obtain ⟨hQ, hcov, hb, hd, hn, hc, hp⟩ := hS.last G hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M, F, S, G, hG, hM, hS, hg, hc, holds_withQSet ?_ (hT G hG) hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov)⟩
  constructor <;> simp [withQSet, withTree, *]

/-! ### The profiles with Miller grouping -/

namespace UniverseProfile

/-- Miller grouping with `𝔰, 𝔟, cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, an uncountable `Q`-set and
localisation below one bound. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_splitting_grouping : ∃ N : CTM.{u},
    (withQSet true false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier := by
  obtain ⟨M, F, b, hb, T, G, hG, hM, -, hg, h𝒲, h𝓑, hT, hc, h⟩ :=
    exists_qSet_splitting_atLimits.{u} sh
  exact ⟨_, h, hc, hT.toIsLocalizing.oneBoundLocalizationIn h𝒲 h𝓑 hM.ch hb hG,
    (hT.allPic hb).millerGroupingIn hM.ch hg hG⟩

/-- Miller grouping with `𝔟, cov(ℳ) = ℵ₁` and `𝔰, 𝔡, non(ℳ) > ℵ₁`, an uncountable `Q`-set and
localisation below one bound. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_unsplit_grouping : ∃ N : CTM.{u},
    (withQSet false false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier := by
  obtain ⟨M, F, b, hb, T, G, hG, hM, -, hg, h𝒲, h𝓑, hT, hc, h⟩ :=
    exists_qSet_unsplit_atLimits.{u} sh
  exact ⟨_, h, hc, hT.oneBoundLocalizationIn h𝒲 h𝓑 hM.ch hb hG,
    (hT.allPic hb).millerGroupingIn hM.ch hg hG⟩

/-- Miller grouping with `𝔰, 𝔟, cov(ℳ), non(ℳ) = ℵ₁ < 𝔡` and an uncountable `Q`-set. The argument
says whether there are no Souslin trees. -/
theorem exists_qSet_coding_grouping : ∃ N : CTM.{u},
    (withQSet true false true false false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨M, D, b, hb, T, G, hG, hM, -, hg, hT, hc, h⟩ := exists_qSet_coding_atLimits.{u} sh
  exact ⟨_, h, hc, (hT.allPic D.ground hb).millerGroupingIn hM.ch hg hG⟩

/-- Miller grouping with `𝔰, cov(ℳ) = ℵ₁` and `𝔟, 𝔡, non(ℳ) > ℵ₁`, Borel's conjecture and an
uncountable `Q`-set. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_measured_grouping : ∃ N : CTM.{u},
    (withQSet true true true false true true false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨M, F, S, G, hG, hM, hS, hg, hc, h⟩ := exists_qSet_measured_atLimits.{u} sh
  exact ⟨_, h, hc, hS.allPic.millerGroupingIn hM.ch hg hG⟩

end UniverseProfile

end TopologyByExample.Forcing
