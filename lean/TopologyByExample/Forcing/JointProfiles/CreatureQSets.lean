/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.Iteration
public import TopologyByExample.Forcing.CreatureTower.Assembly
public import TopologyByExample.Forcing.RandomGuess.LastModel
public import TopologyByExample.Forcing.LaverAlternation.Iteration
public import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FiniteNorm.Instance
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import all TopologyByExample.Forcing.CreatureModel.Final
import all TopologyByExample.Forcing.CreatureModel.Model
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.CreatureTower.Final
import all TopologyByExample.Forcing.CreatureTower.Model
import all TopologyByExample.Forcing.FiniteNorm.AlternateModel
import all TopologyByExample.Forcing.MeasuredModel.Final
import all TopologyByExample.Forcing.MeasuredModel.Rows
import all TopologyByExample.Forcing.RandomGuess.Final
import all TopologyByExample.Forcing.RandomGuess.Model

/-!
# Uncountable `Q`-sets with small covering number and their profiles

The iterations which code the subsets of an uncountable set of reals by splitting posets give models
with an uncountable `Q`-set and `cov(ℳ) = ℵ₁`. The theorems give the ground model, the splitting
posets or coding posets, the bookkeeping, the iterands used at the stages without a task, the
generic filter and the profile together.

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

/-! ### Splitting posets -/

section Splitting

variable {F : SplittingPoset M} (hb : b ∈ M.carrier) (hk : k ∈ M.carrier)
  {R : CSIterSpec M (aleph2In M.carrier)}

/-- The iterands of `R` are used at arbitrarily late stages, also after adding Souslin trees. -/
private theorem cofinally_withTrees {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies R Φ) (hB : IsBookkeeping M b) :
    Cofinally (F.withSplitting hb (withTrees hb hk R)) Φ := by
  intro α hα
  have hf := isFunction_of_isFunc hB.1
  obtain ⟨β, hβ, hαβ, hβb⟩ := hB.2 ∅ small_empty α hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hβb).mp h).1 rfl
  have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
  refine h β hβ _ rfl _ ?_ ?_ ?_ K hK
  · exact (csIterStageQ_QP _ hβ).trans (by
      simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
      rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by
      simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
      rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by
      simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
      rfl)

/-- The iterands of `R` are used at arbitrarily late stages. -/
private theorem cofinally_withSplitting {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies R Φ) (hB : IsBookkeeping M b) : Cofinally (F.withSplitting hb R) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hβb⟩ := hB.2 ∅ small_empty α hα
  exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ h hβ
    (fun hs ↦ ((mem_tasks (isFunction_of_isFunc hB.1) hβ hβb).mp hs).1 rfl) hK⟩

/-- There are no Souslin trees after adding Souslin trees at the stages with a tree. -/
private theorem no_souslinTree_withTrees {G : Set ZFSet.{u}}
    (hT : F.IsLocalizing (withTrees hb hk R))
    (hkf : IsInjection (digits M.carrier) (aleph1In M.carrier) k) (hCH : CHIn M.carrier)
    (hB : IsBookkeeping M b)
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb (withTrees hb hk R))
      (ZFSet.mem_insert _ _)) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  have hf := isFunction_of_isFunc hB.1
  refine not_existsBinarySouslinTreeIn_of_trees hb hk hkf (hT.allPic hb) hCH
    (hT.small_conditions hb hCH) (fun β hβ c hc h0 K hK ↦ ?_) hB.1 hB.2 hG
  have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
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

/-- A Souslin tree of the ground model remains if the iterands of `R` preserve Souslin trees. -/
private theorem existsSouslinTree_withSplitting {G : Set ZFSet.{u}} (hM : IsGround M.carrier false)
    (hT : F.IsLocalizing R) (hS : Supplies R PreservesSouslin)
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb R) (ZFSet.mem_insert _ _)) G) :
    ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  existsSouslinTree_of_stages hM (hT.allPic hb) (fun _ hγ _ hK ↦ F.withSplitting_stage hb
    (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.souslin N hN hd hg) hS hγ hK) hG

end Splitting

variable (sh : Bool)

/-- **An uncountable `Q`-set with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`, with the profile.** The model
is an iteration of splitting posets, of Miller forcing and of Souslin trees. All iterands localize
functions for the widths and the bounds of the parameters. The argument says whether there are no
Souslin trees. -/
theorem exists_qSet_splitting :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ F.𝒲 = widths M.carrier ∧
      F.𝓑 = CreatureQSet.Bound M.carrier ∧
      F.IsPartner T ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false true false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨b, hb, hB⟩ : ∃ b ∈ M.carrier, IsBookkeeping M b := by
    obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book (hM.gch rfl)
    exact ⟨b, hb, hbf, hbs⟩
  obtain ⟨T, hT, h⟩ : ∃ T, F.IsPartner T ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) ∧
      Cofinally (F.withSplitting hb T) AddsUnbounded := by
    cases sh
    · exact ⟨_, isPartner_miller F, fun G hG ↦ ⟨iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_withSplitting hb hM (isPartner_miller F).toIsLocalizing
          (supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N) hG)),
        cofinally_withSplitting hb supplies_miller_addsUnbounded hB⟩⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hT := isPartner_trees F hb hk
      exact ⟨_, hT, fun G hG ↦ ⟨iff_of_true rfl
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
  refine ⟨M, F, b, hb, T, G, hG, hM, hB, h𝒲, h𝓑, hT, hc, holds_withQSet ?_ htree hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd)⟩
  constructor <;> simp [withQSet, withTree, *]

/-- **An uncountable `Q`-set with `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with the profile.** The model is an
iteration of splitting posets, of iterands which add unsplit reals and of Souslin trees. All
iterands localize functions for the widths and the bounds of the parameters. The argument says
whether there are no Souslin trees. -/
theorem exists_qSet_unsplit :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ F.𝒲 = widths M.carrier ∧
      F.𝓑 = CreatureQSet.Bound M.carrier ∧
      F.IsLocalizing T ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet false false true false true false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨U⟩ : Nonempty (FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑) :=
    h𝒲 ▸ h𝓑 ▸ FiniteNorm.nonempty_unsplitIteration M
  obtain ⟨b, hb, hB⟩ : ∃ b ∈ M.carrier, IsBookkeeping M b := by
    obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book (hM.gch rfl)
    exact ⟨b, hb, hbf, hbs⟩
  have hU := U.supplies.mono fun _ _ h ↦ h.unsplit
  obtain ⟨T, hT, h⟩ : ∃ T, FiniteNorm.IsCompanion F T ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) ∧
      Cofinally (F.withSplitting hb T) FiniteNorm.AddsUnsplit := by
    cases sh
    · have hT := FiniteNorm.isCompanion_unsplit U
      exact ⟨_, hT, fun G hG ↦ ⟨iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_withSplitting hb hM hT.toIsLocalizing
          (U.supplies.mono fun _ _ h ↦ h.souslin) hG)), cofinally_withSplitting hb hU hB⟩⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hT := FiniteNorm.isCompanion_trees U hb hk
      exact ⟨_, hT, fun G hG ↦ ⟨iff_of_true rfl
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
  refine ⟨M, F, b, hb, T, G, hG, hM, hB, h𝒲, h𝓑, hT.toIsLocalizing, hc, holds_withQSet ?_ htree hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd)⟩
  constructor <;> simp [withQSet, withTree, *]

/-! ### Splitting posets along a tower -/

/-- **An uncountable `Q`-set with Borel's conjecture and `cov(ℳ) = ℵ₁ < 𝔰, 𝔟, non(ℳ)`, with the
profile.** The model is an iteration of splitting posets along a tower, of Miller forcing and of
Souslin trees. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_borel :
    ∃ (M : CTM.{u}) (D : Params M.carrier) (F : CreatureTower.SplittingAlong D) (b : ZFSet.{u})
      (hb : b ∈ M.carrier) (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (F.iter hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ CreatureTower.SplittingAlong.IsPartner T ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet false true true false true true false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D, ⟨F⟩⟩ := UniverseProfile.exists_splittingAlong M (hM.gch rfl)
  obtain ⟨b, hb, hbf, hbs, hbe⟩ := CreatureTower.exists_oddBook_empty (hM.gch rfl)
  have hB : IsBookkeeping M b := ⟨hbf, fun x hx α hα ↦
    let ⟨β, hβ, hαβ, _, h⟩ := hbs x hx α hα
    ⟨β, hβ, hαβ, h⟩⟩
  obtain ⟨T, hT, htree⟩ : ∃ T, CreatureTower.SplittingAlong.IsPartner T ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (F.iter hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
    cases sh
    · have hT := CreatureTower.SplittingAlong.isPartner_miller (M := M)
      obtain ⟨W, hW, hWT⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
      exact ⟨_, hT, fun G hG ↦ iff_of_false Bool.false_ne_true (not_not_intro
        ⟨W, subset_genericExtension _ hG.one_mem hW, hT.preserves_souslin hb
          (supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N) hG hW hWT⟩)⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hf := isFunction_of_isFunc hbf
      have hT := CreatureTower.SplittingAlong.isPartner_trees hb hk
      refine ⟨_, hT, fun G hG ↦ iff_of_true rfl (not_existsBinarySouslinTreeIn_of_trees hb hk hkf
        (hT.allPic hb) hCH (hT.small_conditions hb hCH) (fun β hβ c hc h0 K hK ↦ ?_) hB.1 hB.2 hG)⟩
      have he : β ∉ evens (aleph2In M.carrier) := fun he ↦
        ZFSet.notMem_empty _ (hbe β he c hc ▸ h0)
      have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
      have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
      refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
      · exact (csIterStageQ_QP _ hβ).trans (by
          simp only [CreatureTower.SplittingAlong.iter, CreatureTower.towerIter,
            CreatureTower.SplittingAlong.oddSpec, withTrees, mix, ite_eq_right he,
            ite_eq_right hs, ite_eq_left ht]
          rfl)
      · exact (csIterStageQ_Qle _ hβ).trans (by
          simp only [CreatureTower.SplittingAlong.iter, CreatureTower.towerIter,
            CreatureTower.SplittingAlong.oddSpec, withTrees, mix, ite_eq_right he,
            ite_eq_right hs, ite_eq_left ht]
          rfl)
      · exact (csIterStageQ_Qone _ hβ).trans (by
          simp only [CreatureTower.SplittingAlong.iter, CreatureTower.towerIter,
            CreatureTower.SplittingAlong.oddSpec, withTrees, mix, ite_eq_right he,
            ite_eq_right hs, ite_eq_left ht]
          rfl)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (F.iter hb T) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hBo, hcov, hn, hbd, hs, hc, hp⟩ := hT.last_model hb (hM.gch rfl) hbf hbs hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M, D, F, b, hb, T, G, hG, hM, hB, hT, hc, holds_withQSet ?_ (htree G hG) hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov)⟩
  constructor <;> simp [withQSet, withTree, *]

/-! ### Coding posets which preserve random guesses -/

/-- **An uncountable `Q`-set with `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with the profile.** The model
is an iteration of coding posets, of Miller forcing and of Souslin trees. The argument says whether
there are no Souslin trees. -/
theorem exists_qSet_coding :
    ∃ (M : CTM.{u}) (D : RandomGuess.CodingGround M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ D.Companion T ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false false false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := UniverseProfile.exists_codingGround M (hM.gch rfl)
  obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book (hM.gch rfl)
  have hf := isFunction_of_isFunc hbf
  obtain ⟨T, hT, h⟩ : ∃ T, D.Companion T ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) ∧
      Cofinally (D.spec hb T) AddsUnbounded := by
    cases sh
    · have hT := RandomGuess.companion_miller D
      refine ⟨_, hT, fun G hG ↦ ⟨iff_of_false Bool.false_ne_true (not_not_intro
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
      refine ⟨_, hT, fun G hG ↦ ⟨iff_of_true rfl (not_existsBinarySouslinTreeIn_of_trees hb hk hkf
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
  refine ⟨M, D, b, hb, T, G, hG, hM, ⟨hbf, hbs⟩, hT, hc, holds_withQSet ?_ htree hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd)⟩
  constructor <;> simp [withQSet, withTree, *]

/-! ### Measured creatures -/

/-- **An uncountable `Q`-set with Borel's conjecture and `𝔰 = cov(ℳ) = ℵ₁ < 𝔟, 𝔡, non(ℳ)`, with the
profile.** The model is an iteration of splitting posets with measured creatures, of Laver forcing
and of Souslin trees. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_measured :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (S : CSIterSpec M (aleph2In M.carrier))
      (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ LaverAlternation.IsAlternation F S ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true true true false true true false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨U, D, F, s, hs, hD, hF⟩ := MeasuredModel.exists_isMeasured hCH
  obtain ⟨S, hS, hT⟩ : ∃ S, LaverAlternation.IsAlternation F S ∧ ∀ G
      (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
        (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
    cases sh
    · obtain ⟨W, hW, hWT⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
      obtain ⟨S, hS, hT⟩ := LaverAlternation.exists_alternation_souslin (hM.gch rfl) F
      exact ⟨S, hS, fun G hG ↦ iff_of_false Bool.false_ne_true (not_not_intro
        ⟨W, subset_genericExtension _ hG.one_mem hW, hT W hW hWT G hG⟩)⟩
    · obtain ⟨S, hS, hT⟩ := LaverAlternation.exists_alternation_noSouslin (hM.gch rfl) F
      exact ⟨S, hS, fun G hG ↦ iff_of_true rfl (hT G hG)⟩
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M S (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hs, hBo⟩ := MeasuredModel.splitting_and_borel UniverseProfile.splittingKeeps hCH hD hF
    hS hG
  obtain ⟨hQ, hcov, hb, hd, hn, hc, hp⟩ := hS.last G hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M, F, S, G, hG, hM, hS, hc, holds_withQSet ?_ (hT G hG) hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov)⟩
  constructor <;> simp [withQSet, withTree, *]

end TopologyByExample.Forcing
