/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Layout
public import TopologyByExample.Forcing.FormulaMeta.Parameters
import TopologyByExample.Forcing.Capture.Frame.Formula.Membership
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# The action on early bits

A change acts at exactly the stages of the bits it toggles. Since the
blocks are disjoint, composing changes toggles precisely the symmetric
difference of the two sets of stages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open TreePoset CaptureFormula

/-- The set of early stages toggled by a change. -/
def changes (O f g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ i ∈ O, ∃ n ∈ ZFSet.omega,
    β = apply f (ZFSet.pair i n) ∧ Toggle g i n) O

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Layout.{u}}
  {O f g h i n β : ZFSet.{u}}

theorem changes_mem (ho : O ∈ V) (hf : f ∈ V) (hg : g ∈ V) : changes O f g ∈ V :=
  sep_mem_of_definable (by unfold Toggle; zfdef) ho

theorem term_changes : Term.{u} fun _ _ ρ ↦ changes (ρ 0) (ρ 1) (ρ 2) := by
  refine Term.of_mem (fun _ _ _ h ↦ changes_mem (h 0) (h 1) (h 2)) ?_
  simp only [changes, ZFSet.mem_sep, Toggle]
  uform_auto

theorem notMem_changes_empty : β ∉ changes O f ∅ := by
  rintro h
  obtain ⟨-, _, -, _, -, -, ht⟩ := ZFSet.mem_sep.mp h
  exact toggle_empty ht

theorem Layout.Valid.change (hd : D.Valid O) (hi : i ∈ O) (hn : n ∈ ZFSet.omega) :
    apply D.stage (ZFSet.pair i n) ∈ changes O D.stage g ↔ Toggle g i n := by
  have hx := ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
  refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr
    ⟨apply_mem_codomain hd.stage.1 hx, i, hi, n, hn, rfl, h⟩⟩
  obtain ⟨-, j, hj, m, hm, e, ht⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
    (hd.stage.apply_inj hx (ZFSet.pair_mem_prod.mpr ⟨hj, hm⟩) e)
  exact ht

theorem Layout.Valid.change_mix (hd : D.Valid O) :
    β ∈ changes O D.stage (mix g h) ↔ ¬ (β ∈ changes O D.stage g ↔ β ∈ changes O D.stage h) := by
  by_cases e : ∃ i ∈ O, ∃ n ∈ ZFSet.omega, β = apply D.stage (ZFSet.pair i n)
  · obtain ⟨i, hi, n, hn, rfl⟩ := e
    simp only [hd.change hi hn, toggle_mix]
  have hn (g) : β ∉ changes O D.stage g := by
    intro he
    obtain ⟨-, i, hi, n, hn, h, -⟩ := ZFSet.mem_sep.mp he
    exact e ⟨_, hi, _, hn, h⟩
  simp only [hn, iff_self, not_true_eq_false]

end TopologyByExample.Forcing.MixedTower.Orbit
