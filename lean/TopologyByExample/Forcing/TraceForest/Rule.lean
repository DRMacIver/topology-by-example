/-
Copyright (c) 2026 David R. MacIver, 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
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
The extension was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open TreePoset FreeTower FreePoset Sorted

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

theorem uniform_special : Uniform.{u} fun V _ ρ ↦ Special V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Special
  uform_auto [uniform_order, uniform_traces, uniform_covers, uniform_assigns]

variable {M : CTM.{u}} {A : ZFSet.{u}}

/-- Specialise a forest admitting partial lifts of all relevant relations. -/
@[expose] def rule (A : ZFSet.{u}) : Book.Rule M := filterRule (fun V _ ↦ Special V) A

theorem Ground.followable (h : Ground M A) : (rule (M := M) A).Followable :=
  followable_filter h.mem uniform_special fun B α hα G hg ↦
    exists_special (h.available B α hα G hg)

private def HasSort (V : Set ZFSet.{u}) (R O w : ZFSet.{u}) :=
  SomeSet WithSort V (FSBook.env R O w)

open TreePoset in
private theorem uniform_sortedSpecial :
    Uniform.{u} fun V _ ρ ↦ SortedSpecial V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have hu : Uniform.{u} fun V _ ρ ↦
      HasSort V (ρ 0) (ρ 1) (ρ 2) :=
    (Uniform.of_pure pureFormula_withSort.ex).of_iff fun _ _ _ _ ↦ Iff.rfl
  refine uniform_special.and ?_
  change Uniform fun V _ ρ ↦ HasSort V (ρ 0) (aleph1In V) ZFSet.omega
  uform_auto [hu]

/-- At any stage, request specialisation and a sorting of the chosen order. -/
@[expose] def sortedRule (A : ZFSet.{u}) : Book.Rule M := filterRule (fun V _ ↦ SortedSpecial V) A

theorem Ground.followable_sorted (h : Ground M A) : (sortedRule (M := M) A).Followable :=
  followable_filter h.mem uniform_sortedSpecial fun B α hα G hg ↦
    exists_sortedSpecial (h.available B α hα G hg)

end TopologyByExample.Forcing.TraceForest
