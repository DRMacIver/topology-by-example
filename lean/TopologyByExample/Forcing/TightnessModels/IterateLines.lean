/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TightnessModels.FreeStages
public import TopologyByExample.Forcing.TightnessModels.SeparateLines
public import TopologyByExample.Forcing.TightnessModels.UniformisingTowerIn
import TopologyByExample.Forcing.TightnessModels.UniformiseAgreeing
import all TopologyByExample.Forcing.TightnessModels.FreeStages

/-!
# Coding forcings for towers which agree with a given tower at the stages without a task

At the stages at which a bookkeeping function gives the empty set we use the coding forcing for a
tower which has the same rows as a tower `B₀` of the ground model at all indices in a closed
unbounded set, or the iterands of another iteration `W`. These iterands preserve the lines whose
marks are given by `B₀`, if the iterands of `W` do. If the iteration has bounding extensions, then
`B₀` stays a tower, and there is a uniformising tower in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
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
noncomputable def withLines (W : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix (lineSpec M he hB₀ hb') W (towerStages_mem hb')

/-- A property of the coding forcings and of the iterands of `W` is supplied by the mixed
iteration. -/
theorem supplies_withLines {W : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies (lineSpec M he hB₀ hb') Φ)
    (h' : Supplies W Φ) : Supplies (withLines he hB₀ hb' W) Φ := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  by_cases hs : β ∈ towerStages M b'
  · simp only [withLines, mix, ite_eq_left hs] at h₁ h₂ h₃
    exact h β hβ P ho Q h₁ h₂ h₃ K hK
  · simp only [withLines, mix, ite_eq_right hs] at h₁ h₂ h₃
    exact h' β hβ P ho Q h₁ h₂ h₃ K hK

/-- The coding forcings for towers together with another iteration can be used at the stages without
a task. -/
theorem isBackdrop_withLines {W : CSIterSpec M (aleph2In M.carrier)} (hW : IsBackdrop W) :
    IsBackdrop (withLines he hB₀ hb' W) where
  pic := supplies_withLines he hB₀ hb' (supplies_line_isPicIn M he hB₀ hb') hW.pic
  bounding := supplies_withLines he hB₀ hb' (supplies_line_givesBounding M he hB₀ hb') hW.bounding
  small γ P hcc hs := by
    by_cases h : γ ∈ towerStages M b'
    · simp only [withLines, mix, ite_eq_left h]
      exact (isBackdrop_line M he hB₀ hb').small γ P hcc hs
    · simp only [withLines, mix, ite_eq_right h]
      exact hW.small γ P hcc hs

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
  · simp only [withLines, mix, ite_eq_left hs] at h₁ h₂ h₃
    obtain ⟨y, -, hy, h0⟩ := (ZFSet.mem_sep.mp hs).2
    rw [(lineData he hB₀).eval_eq hb' (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK]
    exact preservesLines_line he hB₀ hb' hX hB₀0 _ (entry_eq hf hy ▸ h0) hK
  · simp only [withLines, mix, ite_eq_right hs] at h₁ h₂ h₃
    exact hW β hβ P ho Q h₁ h₂ h₃ K hK

variable {S W : CSIterSpec M (aleph2In M.carrier)}

/-- If `S` uses the iterands of the mixed iteration at the stages without a task, then every small
set with the element `∅` describes the coding forcing of arbitrarily late stages of `S`. -/
theorem servesLines_of_sameStage (hf : ServesFreeStages M b b')
    (hS : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
      SameStage S (withLines he hB₀ hb' W) β) : ServesLines he hB₀ hb' S := by
  intro x hx h0 α hα
  obtain ⟨β, hβ, hαβ, hβb, hβb'⟩ := hf.2 x hx α hα
  refine ⟨β, hβ, hαβ, entry_eq hf.1 hβb', fun K hK ↦ ?_⟩
  have h := (hS β hβ hβb).trans
    (.mix_left (towerStages_mem hb') ((mem_towerStages hf.1 hβ hβb').mpr h0))
  exact (lineData he hB₀).eval_eq hb' (trans aleph2In_mem hβ) _ rfl _
    ((csIterStageQ_QP _ hβ).trans (congrFun₂ h.qp _ _))
    ((csIterStageQ_Qle _ hβ).trans (congrFun₂ h.qle _ _))
    ((csIterStageQ_Qone _ hβ).trans (congrFun₂ h.qone _ _)) hK

/-- If `S` uses the iterands of the mixed iteration at the stages without a task, then what `W`
supplies occurs at arbitrarily late stages of `S`. -/
theorem cofinally_of_sameStage_lines (hf : ServesFreeStages M b b')
    (hS : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage S (withLines he hB₀ hb' W) β)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hW : Supplies W Φ) : Cofinally S Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hβb, hβb'⟩ := hf.2 ∅ small_empty α hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  exact ((hS β hβ hβb).trans (.mix_right (towerStages_mem hb')
    (mt (mem_towerStages hf.1 hβ hβb').mp (ZFSet.notMem_empty _)))).stage hW hβ hK

/-! ### The last model -/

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
  unfold SeparatesAgreeingIn
  rw [h1]
  exact fun B hB A hA Y hY hBK hAK hYI hT hag ↦
    separates_of_lines he hB₀ hb' hprop hcc hPs hst hcode hG hB hA hY hBK hAK hYI hT (.inr hag)

end TopologyByExample.Forcing.TowerCoding
