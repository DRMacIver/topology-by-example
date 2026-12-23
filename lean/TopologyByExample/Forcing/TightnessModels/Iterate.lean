/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SilverModels.FreeStages
public import TopologyByExample.Forcing.TightnessModels.SeparateTowers
public import TopologyByExample.Forcing.TightnessModels.UniformisingTowerIn
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TightnessModels.UniformiseIn

/-!
# Coding forcings for towers at the stages without a task

One bookkeeping function gives two: the first gives the tasks of an iteration, and at the stages at
which its value is empty the second gives every small set. At those stages we use the coding forcing
for the tower which the second function describes, or the iterands of another iteration `W`. If the
iteration has bounding extensions, then a tower of the ground model stays a tower, and all sets of
indices can be separated for all towers of the last model. So there is a uniformising tower in the
last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerCoding

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open PartitionForcing hiding stagePoset

variable {M : CTM.{u}}

/-! ### Two bookkeeping functions -/

/-- The second bookkeeping function gives all small sets at arbitrarily late stages at which the
first one gives the empty set. -/
@[expose] def ServesFreeStages (M : CTM.{u}) (b b' : ZFSet.{u}) : Prop :=
  IsFunction b' ∧ ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
    ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β ∅ ∈ b ∧ ZFSet.pair β x ∈ b'

/-- Over a model of GCH there is a bookkeeping function together with a second one for the stages
at which the first one gives the empty set. -/
theorem exists_servesFreeStages (hGCH : GCHIn M.carrier) :
    ∃ b ∈ M.carrier, ∃ b' ∈ M.carrier, IsBookkeeping M b ∧ ServesFreeStages M b b' := by
  obtain ⟨c, hc, hcf, hcs⟩ := PartitionForcing.exists_book hGCH
  have hcF := isFunction_of_isFunc hcf
  have h2 := aleph2In_mem (M := M.carrier)
  have hS := small_mem (V := M.carrier)
  have h0 := empty_mem M.carrier
  obtain ⟨b, hb, hbf, hbs⟩ := exists_selector_of_definable
    (P := fun β y ↦ (∃ z ∈ PartitionForcing.Small M.carrier, ZFSet.pair β (ZFSet.pair y z) ∈ c) ∨
      (y = ∅ ∧ ∀ y' ∈ PartitionForcing.Small M.carrier, ∀ z ∈ PartitionForcing.Small M.carrier,
        ZFSet.pair β (ZFSet.pair y' z) ∉ c)) h2 hS (by zfdef) fun β _ ↦ by
      by_cases h : ∃ y ∈ PartitionForcing.Small M.carrier, ∃ z ∈ PartitionForcing.Small M.carrier,
        ZFSet.pair β (ZFSet.pair y z) ∈ c
      · obtain ⟨y, hy, hz⟩ := h
        exact ⟨y, hy, .inl hz⟩
      · exact ⟨∅, small_empty, .inr ⟨rfl, fun y hy z hz hyz ↦ h ⟨y, hy, z, hz, hyz⟩⟩⟩
  obtain ⟨b', hb', hbf', hbs'⟩ := exists_selector_of_definable
    (P := fun β z ↦ (∃ y ∈ PartitionForcing.Small M.carrier, ZFSet.pair β (ZFSet.pair y z) ∈ c) ∨
      (z = ∅ ∧ ∀ y ∈ PartitionForcing.Small M.carrier, ∀ z' ∈ PartitionForcing.Small M.carrier,
        ZFSet.pair β (ZFSet.pair y z') ∉ c)) h2 hS (by zfdef) fun β _ ↦ by
      by_cases h : ∃ y ∈ PartitionForcing.Small M.carrier, ∃ z ∈ PartitionForcing.Small M.carrier,
        ZFSet.pair β (ZFSet.pair y z) ∈ c
      · obtain ⟨y, hy, z, hz, hyz⟩ := h
        exact ⟨z, hz, .inl ⟨y, hy, hyz⟩⟩
      · exact ⟨∅, small_empty, .inr ⟨rfl, fun y hy z hz hyz ↦ h ⟨y, hy, z, hz, hyz⟩⟩⟩
  have hF := isFunction_of_isFunc hbf
  have hF' := isFunction_of_isFunc hbf'
  have key {y z α : ZFSet.{u}} (hy : y ∈ PartitionForcing.Small M.carrier)
      (hz : z ∈ PartitionForcing.Small M.carrier) (hα : α ∈ aleph2In M.carrier) :
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β y ∈ b ∧ ZFSet.pair β z ∈ b' := by
    obtain ⟨β, hβ, hαβ, h⟩ := hcs _ (small_pair hy hz) α hα
    refine ⟨β, hβ, hαβ, ?_, ?_⟩
    · have hv := pair_apply_mem hF ((dom_eq_of_isFunc hbf).symm ▸ hβ)
      rcases hbs β hβ with ⟨z', -, h'⟩ | ⟨-, h'⟩
      · exact (ZFSet.pair_inj.mp (hcF.2 _ _ _ h' h)).1 ▸ hv
      · exact (h' y hy z hz h).elim
    · have hv := pair_apply_mem hF' ((dom_eq_of_isFunc hbf').symm ▸ hβ)
      rcases hbs' β hβ with ⟨y', -, h'⟩ | ⟨-, h'⟩
      · exact (ZFSet.pair_inj.mp (hcF.2 _ _ _ h' h)).2 ▸ hv
      · exact (h' y hy z hz h).elim
  refine ⟨b, hb, b', hb', ⟨hbf, fun x hx α hα ↦ ?_⟩, hF', fun x hx α hα ↦ key small_empty hx hα⟩
  obtain ⟨β, hβ, hαβ, h, -⟩ := key hx small_empty hα
  exact ⟨β, hβ, hαβ, h⟩

/-! ### The iterands -/

/-- The stages at which the bookkeeping gives a set with the element `∅`. -/
noncomputable def towerStages (M : CTM.{u}) (b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ y ∈ ran b, ZFSet.pair β y ∈ b ∧ ∅ ∈ y) (aleph2In M.carrier)

/-- The set of the stages for towers belongs to the model. -/
theorem towerStages_mem {b : ZFSet.{u}} (hb : b ∈ M.carrier) : towerStages M b ∈ M.carrier := by
  have hr := ran_mem hb
  have h0 := empty_mem M.carrier
  exact sep_mem_of_definable (by zfdef) aleph2In_mem

/-- Membership in the set of the stages for towers. -/
theorem mem_towerStages {b β c : ZFSet.{u}} (hf : IsFunction b) (hβ : β ∈ aleph2In M.carrier)
    (hc : ZFSet.pair β c ∈ b) : β ∈ towerStages M b ↔ ∅ ∈ c := by
  refine (ZFSet.mem_sep.trans (and_iff_right hβ)).trans ⟨?_, fun h ↦
    ⟨c, mem_ran.mpr ⟨β, hc⟩, hc, h⟩⟩
  rintro ⟨y, -, hy, h⟩
  exact hf.2 _ _ _ hy hc ▸ h

variable {e b b' : ZFSet.{u}} (he : e ∈ M.carrier) (hb' : b' ∈ M.carrier)

/-- The iteration which uses the coding forcings for towers, and the iterands of `W` at the other
stages. -/
noncomputable def withTowers (W : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix (towerSpec M he hb') W (towerStages_mem hb')

/-- A property of the coding forcings and of the iterands of `W` is supplied by the mixed
iteration. -/
theorem supplies_withTowers {W : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies (towerSpec M he hb') Φ)
    (h' : Supplies W Φ) : Supplies (withTowers he hb' W) Φ := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  by_cases hs : β ∈ towerStages M b'
  · simp only [withTowers, mix, ite_eq_left hs] at h₁ h₂ h₃
    exact h β hβ P ho Q h₁ h₂ h₃ K hK
  · simp only [withTowers, mix, ite_eq_right hs] at h₁ h₂ h₃
    exact h' β hβ P ho Q h₁ h₂ h₃ K hK

/-- The coding forcings for towers together with another iteration can be used at the stages without
a task. -/
theorem isBackdrop_withTowers {W : CSIterSpec M (aleph2In M.carrier)} (hW : IsBackdrop W) :
    IsBackdrop (withTowers he hb' W) where
  pic := supplies_withTowers he hb' (supplies_tower_isPicIn M he hb') hW.pic
  bounding := supplies_withTowers he hb' (supplies_tower_givesBounding M he hb') hW.bounding
  small γ P hcc hs := by
    by_cases h : γ ∈ towerStages M b'
    · simp only [withTowers, mix, ite_eq_left h]
      exact (isBackdrop_tower M he hb').small γ P hcc hs
    · simp only [withTowers, mix, ite_eq_right h]
      exact hW.small γ P hcc hs

variable {S W : CSIterSpec M (aleph2In M.carrier)}

/-- If `S` uses the iterands of the mixed iteration at the stages without a task, then every small
set with the element `∅` describes the coding forcing of arbitrarily late stages of `S`. -/
theorem servesTowers_of_sameStage (hf : ServesFreeStages M b b')
    (hS : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
      SameStage S (withTowers he hb' W) β) : ServesTowers he hb' S := by
  intro x hx h0 α hα
  obtain ⟨β, hβ, hαβ, hβb, hβb'⟩ := hf.2 x hx α hα
  refine ⟨β, hβ, hαβ, entry_eq hf.1 hβb', fun K hK ↦ ?_⟩
  have h := (hS β hβ hβb).trans
    (.mix_left (towerStages_mem hb') ((mem_towerStages hf.1 hβ hβb').mpr h0))
  exact (towerData he).eval_eq hb' (trans aleph2In_mem hβ) _ rfl _
    ((csIterStageQ_QP _ hβ).trans (congrFun₂ h.qp _ _))
    ((csIterStageQ_Qle _ hβ).trans (congrFun₂ h.qle _ _))
    ((csIterStageQ_Qone _ hβ).trans (congrFun₂ h.qone _ _)) hK

/-- If `S` uses the iterands of the mixed iteration at the stages without a task, then what `W`
supplies occurs at arbitrarily late stages of `S`. -/
theorem cofinally_of_sameStage (hf : ServesFreeStages M b b')
    (hS : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage S (withTowers he hb' W) β)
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
theorem existsUniformisingTowerIn_of_servesTowers (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : ServesTowers he hb' S) (hcode : IsCode e) {B A : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hT : BoundedQSet.IsTower M.carrier (aleph1In M.carrier) B A) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier)
    (hdom : ∀ f ∈ omegaFunsIn (M.extend _ hG).carrier, ∃ g ∈ omegaFunsIn M.carrier,
      ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n) :
    ExistsUniformisingTowerIn (M.extend _ hG).carrier := by
  refine existsUniformisingTowerIn_of_separates (B₀ := B) (A₀ := A) ?_
    (subset_genericExtension _ hG.one_mem hB) (h1.symm ▸ hT.extend_of_dominated hdom)
  unfold SeparatesTowersIn
  rw [h1]
  exact fun B hB A hA Y hY hBK hAK hYI hT ↦
    separates_of_towers he hb' hprop hcc hPs hst hcode hG hB hA hY hBK hAK hYI hT

end TopologyByExample.Forcing.TowerCoding
