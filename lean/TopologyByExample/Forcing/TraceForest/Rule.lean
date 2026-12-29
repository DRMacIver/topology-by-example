/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceForest.Ground
public import TopologyByExample.Forcing.TraceForest.Special
public import TopologyByExample.Forcing.FreeTower.Rule
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.Model.Elements

/-!
# A rule for choosing the forest colouring from the tables

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open TreePoset FreeTower FreePoset

private theorem uniform_order : Uniform.{u} fun V _ ρ ↦
    Book.IsCccOrder V (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      (∀ ξ ∈ ρ 0, ZFSet.pair ξ ξ ∈ ρ 1) ∧ (∀ ξ ∈ ρ 0, ZFSet.pair ξ ∅ ∈ ρ 1) ∧
      (∀ ξ ∈ V, ∀ η ∈ V, ∀ ζ ∈ V, ZFSet.pair ξ η ∈ ρ 1 → ZFSet.pair η ζ ∈ ρ 1 →
        ZFSet.pair ξ ζ ∈ ρ 1) ∧
      ∀ A ∈ V, A ⊆ ρ 0 → (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ ∃ z ∈ ρ 0, ZFSet.pair z x ∈ ρ 1 ∧
        ZFSet.pair z y ∈ ρ 1) → IsCountableIn V A := by uform_auto
  refine h.of_iff fun V _ ρ hm ↦ ⟨?_, fun h ↦
    ⟨h.refl, h.top, fun x _ y _ z _ ↦ h.trans x y z, h.ccc⟩⟩
  rintro ⟨hr, ht, htr, hc⟩
  refine ⟨hr, ht, fun a b c hab hbc ↦ ?_, hc⟩
  obtain ⟨ha, hb⟩ := of_pair_mem (trans (hm 1) hab)
  exact htr a ha b hb c (of_pair_mem (trans (hm 1) hbc)).2 hab hbc

private theorem uniform_traces : Uniform.{u} fun _ _ ρ ↦ CountableTraces (ρ 0) (ρ 1) := by
  unfold CountableTraces Meets
  uform_auto

private theorem uniform_assigns : Uniform.{u} fun _ _ ρ ↦ Assigns (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Assigns Meets
  uform_auto

private theorem uniform_covers : Uniform.{u} fun V _ ρ ↦ Covers V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Covers OrderedBelow BoundedAnti Lift
  uform_auto [uniform_thin]

private theorem uniform_special : Uniform.{u} fun V _ ρ ↦ Special V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Special
  uform_auto [uniform_order, uniform_traces, uniform_covers, uniform_assigns]

variable {M : CTM.{u}} {A : ZFSet.{u}}

/-- Specialise a forest admitting partial lifts of all relevant relations. -/
@[expose] def rule (A : ZFSet.{u}) : Book.Rule M := filterRule (fun V _ ↦ Special V) A

theorem Ground.followable (h : Ground M A) : (rule (M := M) A).Followable :=
  followable_filter h.mem uniform_special fun B α hα G hg ↦
    exists_special (h.available B α hα G hg)

end TopologyByExample.Forcing.TraceForest
