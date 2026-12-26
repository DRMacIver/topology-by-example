/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Specification

/-!
# Serving the signed stages

The hypotheses on traces and localization in a proper prefix give
both kinds of guides. Tree guides may select any prescribed node.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Rule

open Germ Program TreePoset Levels CaptureFormula

variable {Ω π A r s q w E Q c k Z Y δ J D : ZFSet.{u}}

variable {N : Device.{u}} {U b T R : ZFSet.{u}}

open CaptureTraces

variable {H j C W t η a : ZFSet.{u}}

open CreatureQSet CaptureGuides CaptureStart CaptureFrame

variable {M O : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel O]

namespace Spec

variable (s : Spec M S X A)

variable {k α : ZFSet.{u}} (h : Base V X S) (F : Frame V S X (tests V X S))
  (hs : Stored V S (tests V X S)) (hcc : TraceCCC V X)
  (hmv : M ⊆ V) (h₁ : aleph1In V = aleph1In M)
  (he : tests V X S = generated V S A) (hl : Localizes M V S (tests V X S)) (hj : j ∈ V)

include h F hs hcc hmv h₁ he hl hj

theorem serve_tree (ht : CaptureGuides.Levels V (aleph1In V) π)
    (hη : η ∈ aleph1In V) (hα : α ∈ aleph1In V) (hk : k ∈ ZFSet.omega) :
    ∃ R ∈ V, Family V S (tests V X S) (aleph1In V) π inhabited (restrict R (aleph1In V)) ∧
      HasLists M V S (tests V X S) (aleph1In V) (restrict R (aleph1In V)) ∧
      ({k} : ZFSet.{u}) ∈ apply R α ∧ treeAux s.device V R s.key j π η := by
  have hη' := trans aleph1In_mem hη
  have hJ := apply_mem (hmv s.rows) (pair_mem hj (apply_mem (hmv s.vertices) hη'))
  obtain ⟨R, hr, hh, hL, h₀, hz⟩ := Levels.tree_at h F hs hcc hmv hl (hmv s.num) s.accurate
    hJ (hmv s.vertices) (h₁.symm ▸ s.distinct) ht hα hk
  exact ⟨_, hr, hh, hL, h₀, (s.tree_read hmv h₁ he hj hη').mpr hz⟩

theorem serve_fan (hv : s.params.Valid V) (hw : W ∈ V) (ht : t ∈ V) :
    ∃ R ∈ V, NodeFilter M V S (tests V X S) (apply R ∅) ∧ fanAux s.device V R s.key j W t := by
  have hJ := apply_mem (hmv s.rows) (pair_mem hj ht)
  have hi : IsInjection (aleph1In V) X s.w := h₁.symm ▸ s.distinct
  by_cases hp : ZFSet.IsFunc ZFSet.omega ZFSet.omega W
  · obtain ⟨R, hr, hh, hp', hz⟩ := Levels.prediction h F hs hcc hmv hl (hmv s.num)
      s.accurate hJ (hmv s.vertices) hi (s.base.recode.mono hmv h₁) (hmv s.base.num)
      s.base.inj (mem_omegaFunsIn.mpr ⟨hw, hp⟩)
    exact ⟨_, hr, hh, (s.fan_read hmv h₁ he hj ht).mpr
      ⟨hz, fun _ ↦ hp', fun hn ↦ (hn hp).elim⟩⟩
  obtain ⟨R, hr, hh, hc, hz⟩ := Levels.columns h F hs hcc hmv hl (hmv s.num)
    s.accurate hJ (hmv s.vertices) hi (CaptureSmall.data hmv s.letters hv hw)
  exact ⟨_, hr, hh, (s.fan_read hmv h₁ he hj ht).mpr
    ⟨hz, fun he ↦ (hp he).elim, fun _ ↦ hc⟩⟩

end Spec

end Rule

end TopologyByExample.Forcing.CaptureSmall
