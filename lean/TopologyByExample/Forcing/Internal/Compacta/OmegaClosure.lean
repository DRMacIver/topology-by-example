/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Closure
public import TopologyByExample.Forcing.Internal.BasicFormula
import TopologyByExample.Forcing.FormulaMeta.InModel
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Definability.Choice

/-!
# Closure under countable subsets

The union of the closures of all countable subsets is already closed under
taking closures of countable subsets. A failure of countable tightness can
therefore be witnessed by a nonclosed subset with this property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}

namespace Space.Part

variable (A : S.Part) {x : ZFSet.{u}}

/-- The closure of each countable subset stays inside the set. -/
def OmegaClosed : Prop :=
  ∀ B ∈ powersetIn M A.val, IsCountableIn M B → ∀ x ∈ S.carrier,
    Adherent S.opens B x → x ∈ A.val

/-- The union of the closures of all countable subsets in the model. -/
def omegaClosure : S.Part where
  val := ZFSet.sep (fun x ↦ ∃ B ∈ powersetIn M A.val,
    IsCountableIn M B ∧ Adherent S.opens B x) S.carrier
  mem := by in_model
  subset := ZFSet.sep_subset

theorem mem_omegaClosure : x ∈ A.omegaClosure.val ↔ x ∈ S.carrier ∧
    ∃ B ∈ powersetIn M A.val, IsCountableIn M B ∧ Adherent S.opens B x :=
  by simp only [omegaClosure, ZFSet.mem_sep]

theorem subset_omegaClosure : A ⊆ A.omegaClosure := by
  intro x hx
  have hm := trans A.mem hx
  have hs : ({x} : ZFSet.{u}) ⊆ A.val :=
    fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hx
  exact A.mem_omegaClosure.mpr ⟨A.subset hx, _,
    (mem_powersetIn A.mem).mpr ⟨singleton_mem hm, hs⟩, isCountableIn_singleton hm,
    fun _ _ h ↦ ⟨x, ZFSet.mem_singleton.mpr rfl, h⟩⟩

theorem omegaClosed_omegaClosure : A.omegaClosure.OmegaClosed := by
  intro C hc hcount x hx ha
  obtain ⟨hm, hs⟩ := (mem_powersetIn A.omegaClosure.mem).mp hc
  obtain ⟨f, hf, hg, he⟩ := exists_selector_of_definable
    (P := fun y B ↦ IsCountableIn M B ∧ Adherent S.opens B y)
    hm (powersetIn_mem A.mem) (by in_model)
    fun _ h ↦ (A.mem_omegaClosure.mp (hs h)).2
  have hr := ran_subset_of_isFunc hg
  refine A.mem_omegaClosure.mpr ⟨hx, _, (mem_powersetIn A.mem).mpr
    ⟨sUnion_mem (ran_mem hf), ?_⟩,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hf) (isCountableIn_ran hm hcount hf hg) ?_, ?_⟩
  · intro z hz
    obtain ⟨B, hb, hz⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_powersetIn A.mem).mp (hr hb)).2 hz
  · intro B hb
    rw [mem_ran_iff (isFunction_of_isFunc hg), dom_eq_of_isFunc hg] at hb
    obtain ⟨y, hy, rfl⟩ := hb
    exact (he y hy).1
  · intro U hu hxu
    obtain ⟨y, hy, hyu⟩ := ha U hu hxu
    obtain ⟨z, hz, hzu⟩ := (he y hy).2 U hu hyu
    exact ⟨z, ZFSet.mem_sUnion.mpr ⟨_, apply_mem_ran_of_isFunc hg hy, hz⟩, hzu⟩

end Space.Part

/-- A failure of countable tightness gives a point just outside an ω-closed set. -/
theorem exists_omegaClosed_of_not_countablyTight (h : ¬ CountablyTight M S.carrier S.opens) :
    ∃ A : S.Part, A.OmegaClosed ∧ ∃ x ∈ A.closure.val, x ∉ A.val := by
  unfold CountablyTight at h
  push Not at h
  obtain ⟨E, he, x, hx, ha, hn⟩ := h
  let D := S.part he
  refine ⟨D.omegaClosure, D.omegaClosed_omegaClosure, x,
    D.omegaClosure.mem_closure_val.mpr ⟨hx, ha.mono D.subset_omegaClosure⟩, fun h ↦ ?_⟩
  obtain ⟨-, B, hb, hc, ha⟩ := D.mem_omegaClosure.mp h
  exact hn B hb hc ha

end TopologyByExample.Forcing.Internal
