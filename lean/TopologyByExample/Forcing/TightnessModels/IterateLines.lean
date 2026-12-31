/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TightnessModels.FreeStages
public import TopologyByExample.Forcing.TightnessModels.SeparateLines
public import TopologyByExample.Forcing.TightnessModels.UniformiseAgreeing

/-!
# Coding forcings for towers which agree with a given tower at the stages without a task

At the stages at which a bookkeeping function gives the empty set we use the coding forcing for a
tower which has the same rows as a tower `B₀` of the ground model at all indices in a closed
unbounded set, or the iterands of another iteration `W`. Every tower in the last model agreeing
with `B₀` admits separation. For rapid gaps these iterands preserve the lines whose marks are
given by `B₀`, if the iterands of `W` do. If the iteration has bounding extensions, then `B₀` stays
a tower with rapid gaps, and there is a uniformising tower in the last model.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerCoding

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open PartitionForcing hiding stagePoset

variable {M : CTM.{u}}

variable {e B₀ b b' : ZFSet.{u}} (he : e ∈ M.carrier) (hB₀ : B₀ ∈ M.carrier)
  (hb' : b' ∈ M.carrier)

/-- The iteration which uses the coding forcings for towers which agree with `B₀`, and the iterands
of `W` at the other stages. -/
@[expose] noncomputable def withLines (W : CSIterSpec M (aleph2In M.carrier))
    (mode : GapDemand := .rapid) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix (lineSpec M he hB₀ hb' mode) W (towerStages_mem hb')

/-- A property of the coding forcings and of the iterands of `W` is supplied by the mixed
iteration. -/
theorem supplies_withLines {W : CSIterSpec M (aleph2In M.carrier)} {mode : GapDemand}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies (lineSpec M he hB₀ hb' mode) Φ)
    (h' : Supplies W Φ) : Supplies (withLines he hB₀ hb' W mode) Φ :=
  supplies_mix _ h h'

/-- The coding forcings for towers together with another iteration can be used at the stages without
a task. -/
theorem isBackdrop_withLines {W : CSIterSpec M (aleph2In M.carrier)} (hW : IsBackdrop W)
    (mode : GapDemand := .rapid) : IsBackdrop (withLines he hB₀ hb' W mode) where
  pic := supplies_withLines he hB₀ hb' (supplies_line_isPicIn M he hB₀ hb' mode) hW.pic
  bounding := supplies_withLines he hB₀ hb'
    (supplies_line_givesBounding M he hB₀ hb' mode) hW.bounding
  small := .mix _ ((isBackdrop_line M he hB₀ hb' mode).small) hW.small

/-- The relation of a tower is not empty. -/
theorem _root_.TopologyByExample.Forcing.BoundedQSet.IsTower.ne_empty {W : Set ZFSet.{u}}
    [TransitiveModel W] {B A : ZFSet.{u}} (h : BoundedQSet.IsTower W (aleph1In W) B A) : B ≠ ∅ := by
  rintro rfl
  have h0 : ∅ ∈ aleph1In W := omega_subset_alephNatIn 1 ZFSet.omega_zero
  obtain ⟨m, hm, h'⟩ := h.2.1 _ h0
  obtain ⟨k, hk, hmk, hkA⟩ := h.2.2.2.1 _ h0 m hm
  exact ZFSet.notMem_empty _ (h' k hk hmk hkA)

/-- If the iterands of `W` preserve the lines whose marks are given by `B₀`, then so do all iterands
of the mixed iteration. -/
theorem supplies_withLines_preservesLines {W : CSIterSpec M (aleph2In M.carrier)}
    {C Ω X : ZFSet.{u}}
    (hX : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], ∀ θ N, PartitionTight.ArithModel W θ N →
      X ∈ N → e ∈ N ∧ rndBinSeqs.{u} ∈ N) (hB₀0 : B₀ ≠ ∅) (hf : IsFunction b')
    (hW : Supplies W fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C Ω B₀ X) :
    Supplies (withLines he hB₀ hb' W) fun N Q ↦
      PartitionTight.PreservesLines N.carrier Q C Ω B₀ X := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  by_cases hs : β ∈ towerStages M b'
  · have h := SameStage.mix_left (A := lineSpec M he hB₀ hb') (B := W) (towerStages_mem hb') hs
    obtain ⟨y, -, hy, h0⟩ := (ZFSet.mem_sep.mp hs).2
    rw [(lineData he hB₀).eval_eq hb' (trans aleph2In_mem hβ) P ho Q
      (h₁.trans (congrFun₂ h.qp _ _)) (h₂.trans (congrFun₂ h.qle _ _))
      (h₃.trans (congrFun₂ h.qone _ _)) hK]
    exact preservesLines_line he hB₀ hb' hX hB₀0 _ (entry_eq hf hy ▸ h0) hK
  · exact (SameStage.mix_right (towerStages_mem hb') hs).eval hW hβ P ho Q h₁ h₂ h₃ K hK

variable {S W : CSIterSpec M (aleph2In M.carrier)} {mode : GapDemand}

/-- If `S` uses the iterands of the mixed iteration at the stages without a task, then every small
set with the element `∅` describes the coding forcing of arbitrarily late stages of `S`. -/
theorem servesLines_of_sameStage (hf : ServesFreeStages M b b')
    (hS : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
      SameStage S (withLines he hB₀ hb' W mode) β) : ServesLines he hB₀ hb' S mode := by
  intro x hx h0 α hα
  obtain ⟨β, hβ, hαβ, hβb, hβb'⟩ := hf.2 x hx α hα
  refine ⟨β, hβ, hαβ, entry_eq hf.1 hβb', fun K hK ↦ ?_⟩
  exact (lineData he hB₀ mode).eval_of_sameStage hb' ((hS β hβ hβb).trans
    (.mix_left (towerStages_mem hb') ((mem_towerStages hf.1 hβ hβb').mpr h0))) hβ hK

/-- A value which omits `∅` schedules the corresponding iterand at arbitrarily late stages
of the iteration with tower forcings. -/
theorem cofinally_of_free_value {e B x : ZFSet.{u}}
    {S W R : CSIterSpec M (aleph2In M.carrier)} (he : e ∈ M.carrier) (hB : B ∈ M.carrier)
    (hb' : b' ∈ M.carrier) (hf : ServesFreeStages M b b')
    (hS : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
      SameStage S (withLines he hB hb' W mode) β)
    (hx : x ∈ PartitionForcing.Small M.carrier) (h0 : ∅ ∉ x)
    (hW : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β x ∈ b' → SameStage W R β)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hR : Supplies R Φ) :
    Cofinally S Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hy, hy'⟩ := hf.2 x hx α hα
  have h : SameStage (withLines he hB hb' W mode) W β :=
    .mix_right (towerStages_mem hb') (mt (mem_towerStages hf.1 hβ hy').mp h0)
  exact ⟨β, hβ, hαβ, fun hβ K hK ↦
    ((hS β hβ hy).trans (h.trans (hW β hβ hy'))).stage hR hβ hK⟩

/-- If `S` uses the iterands of the mixed iteration at the stages without a task, then what `W`
supplies occurs at arbitrarily late stages of `S`. -/
theorem cofinally_of_sameStage_lines (hf : ServesFreeStages M b b')
    (hS : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
      SameStage S (withLines he hB₀ hb' W mode) β)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hW : Supplies W Φ) : Cofinally S Φ := by
  exact cofinally_of_free_value he hB₀ hb' hf hS small_empty (ZFSet.notMem_empty _)
    (fun _ _ _ ↦ .refl _ _) hW

/-! ### The last model -/

/-- Every tower of the last model which agrees with the given one admits separation.
No preservation hypothesis on the ground tower is needed for this step. -/
theorem separatesAgreeingIn_of_servesLines (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : ServesLines he hB₀ hb' S mode) (hcode : IsCode e) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    SeparatesAgreeingIn (M.extend _ hG).carrier B₀ mode := by
  unfold SeparatesAgreeingIn
  rw [iter_aleph1 hprop _ hG]
  exact fun B hB A hA Y hY hBK hAK hYI hT hag ↦
    separates_of_lines he hB₀ hb' hprop hcc hPs hst hcode hG hB hA hY hBK hAK hYI hT (.inr hag)

/-- The same separation principle gives both a Q-set and a uniformising tower.
For rapid gaps old functions should dominate new ones. For arbitrary late cuts it suffices
that the old functions remain unbounded. -/
theorem qSet_uniformisingTower_of_servesLines {A : ZFSet.{u}}
    (E : Setting M.carrier B₀ A e ∅) (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hSm : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : ServesLines E.meme E.memB hb' S mode) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hext : mode.extension M.carrier (M.extend _ hG).carrier) :
    ExistsQSetIn (M.extend _ hG).carrier ∧ ExistsUniformisingTowerIn (M.extend _ hG).carrier := by
  have hsep := separatesAgreeingIn_of_servesLines E.meme E.memB hb' hprop hcc hSm hst E.code hG
  have h1 := iter_aleph1 hprop _ hG
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have F : Setting (M.extend _ hG).carrier B₀ A e ∅ mode :=
    ⟨hsub E.memB, hsub E.memA, hsub E.meme, empty_mem _, E.code,
      h1.symm ▸ E.tower.extend hext⟩
  exact ⟨hsep.existsQSetIn F,
    existsUniformisingTowerIn_of_separatesAgreeing hsep F.memB F.tower⟩

/-- **A uniformising tower in the last model.** The iteration is proper and new functions are
dominated by old ones, and every small set describes the coding forcing of arbitrarily late stages.
-/
theorem existsUniformisingTowerIn_of_servesLines (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : ServesLines he hB₀ hb' S) (hcode : IsCode e) {A : ZFSet.{u}}
    (hT : BoundedQSet.IsTower M.carrier (aleph1In M.carrier) B₀ A) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier)
    (hdom : ∀ f ∈ omegaFunsIn (M.extend _ hG).carrier, ∃ g ∈ omegaFunsIn M.carrier,
      ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n) :
    ExistsUniformisingTowerIn (M.extend _ hG).carrier := by
  refine existsUniformisingTowerIn_of_separatesAgreeing (B₀ := B₀) (A₀ := A) ?_
    (subset_genericExtension _ hG.one_mem hB₀) (h1.symm ▸ hT.extend_of_dominated hdom)
  exact separatesAgreeingIn_of_servesLines he hB₀ hb' hprop hcc hPs hst hcode hG

end TopologyByExample.Forcing.TowerCoding
