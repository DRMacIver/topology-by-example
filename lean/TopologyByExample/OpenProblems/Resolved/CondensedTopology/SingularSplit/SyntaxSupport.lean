/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Syntax
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Atomic supports

The support of a code consists of the atoms reached by descending through its sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Syntax

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B x : ZFSet.{u}}

open Classical in
/-- Use the singleton at an atom and otherwise take the union of the member supports. -/
def suppStep (A x r : ZFSet.{u}) : ZFSet.{u} :=
  if x ∈ A then {x} else ZFSet.sUnion (ran r)

/-- The atoms occurring in a code. -/
def support (A : ZFSet.{u}) := wfRec (suppStep A)

private theorem step_def (ha : A ∈ V) :
    Definable3 V fun x r y ↦ y = suppStep A x r := by
  have e : (fun x r y ↦ y = suppStep A x r) =
      (fun x r y ↦ (x ∈ A ∧ y = {x}) ∨ (x ∉ A ∧ y = ZFSet.sUnion (ran r))) := by
    funext x r y
    by_cases h : x ∈ A <;> simp [suppStep, h]
  rw [e]
  zfdef

private theorem step_mem (A : ZFSet.{u}) (x : ZFSet.{u}) (hx : x ∈ V)
    (r : ZFSet.{u}) (hr : r ∈ V) : suppStep A x r ∈ V := by
  unfold suppStep
  split
  · exact singleton_mem hx
  · exact sUnion_mem (ran_mem hr)

theorem support_mem (ha : A ∈ V) (hx : x ∈ V) : support A x ∈ V :=
  wfRec_mem (step_mem A) (step_def ha) hx

theorem def_support (ha : A ∈ V) :
    Definable2 V fun x y ↦ y = support A x := wfRec_definable (step_mem A) (step_def ha)

theorem ran_graph {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} {y : ZFSet.{u}} :
    y ∈ ran (wfRecGraph G x) ↔ ∃ z ∈ x, y = wfRec G z := by
  rw [mem_ran]
  constructor
  · rintro ⟨a, h⟩
    obtain ⟨z, hz, eq⟩ := mem_wfRecGraph.mp h
    exact ⟨z, hz, (ZFSet.pair_inj.mp eq).2⟩
  · rintro ⟨z, hz, rfl⟩
    exact ⟨z, mem_wfRecGraph.mpr ⟨z, hz, rfl⟩⟩


theorem support_atom (hx : x ∈ A) : support A x = {x} := by
  rw [support, wfRec_eq, suppStep, ite_eq_left hx]

theorem mem_support {t : ZFSet.{u}} (hx : x ∉ A) :
    t ∈ support A x ↔ ∃ z ∈ x, t ∈ support A z := by
  unfold support
  rw [wfRec_eq, suppStep, ite_eq_right hx, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨a, ha, h⟩
    obtain ⟨z, hz, rfl⟩ := ran_graph.mp ha
    exact ⟨z, hz, h⟩
  · rintro ⟨z, hz, h⟩
    exact ⟨_, ran_graph.mpr ⟨z, hz, rfl⟩, h⟩

theorem support_sub (A x : ZFSet.{u}) : support A x ⊆ A := by
  induction x using ZFSet.inductionOn with | _ x ih
  intro y hy
  by_cases h : x ∈ A
  · rw [support_atom h, ZFSet.mem_singleton] at hy
    exact hy.symm ▸ h
  obtain ⟨z, hz, ht⟩ := (mem_support h).mp hy
  exact ih z hz ht

theorem countable_ran_graph {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (h : wfRecGraph G x ∈ V) (hx : x ∈ V) (hc : IsCountableIn V x) :
    IsCountableIn V (ran (wfRecGraph G x)) := by
  obtain ⟨hf, hd, _⟩ := wfRecGraph_props G x
  exact isCountableIn_ran hx hc h (hd ▸ hf.isFunc_dom_ran)

theorem support_countable (ha : A ∈ V) (hx : x ∈ W V A) :
    IsCountableIn V (support A x) := by
  induction x using ZFSet.inductionOn with | _ x ih
  have hv := trans (W_mem ha) hx
  by_cases h : x ∈ A
  · rw [support_atom h]
    exact isCountableIn_singleton hv
  obtain ⟨hc, hs⟩ := (cases_mem ha hx).resolve_left h
  have hg := wfRecGraph_mem (step_mem A) (step_def ha) hv
  rw [support, wfRec_eq, suppStep, ite_eq_right h]
  refine isCountableIn_sUnion_of_isCountableIn (ran_mem hg)
    (countable_ran_graph hg hv hc) ?_
  intro t ht
  obtain ⟨z, hz, rfl⟩ := ran_graph.mp ht
  exact ih z hz (hs hz)


/-- All atoms resist confusion with sets formed by the countable subset rule. -/
def Large (V : Set ZFSet.{u}) (A : ZFSet.{u}) : Prop :=
  ∀ a ∈ A, ¬ IsCountableIn V a

theorem support_down {y : ZFSet.{u}} (hx : x ∉ A) (hy : y ∈ x) :
    support A y ⊆ support A x := fun _ h ↦ (mem_support hx).mpr ⟨y, hy, h⟩

theorem W_restrict (ha : A ∈ V) (hb : B ∈ V) (hx : x ∈ W V A)
    (h : support A x ⊆ B) : x ∈ W V B := by
  induction x using ZFSet.inductionOn with | _ x ih
  by_cases ht : x ∈ A
  · exact atom_mem hb (h (by rw [support_atom ht]; simp))
  exact of_countable hb (trans (W_mem ha) hx) (countable_of_not_atom ha hx ht)
    fun y hy ↦ ih y hy (subset_of_not_atom ha hx ht hy) (fun _ hz ↦ h (support_down ht hy hz))

theorem support_le (hb : B ∈ V) (hs : B ⊆ A) (ht : Large V A) (hx : x ∈ W V B) :
    support A x ⊆ B := by
  induction x using ZFSet.inductionOn with | _ x ih
  intro a ha
  by_cases h : x ∈ A
  · rw [support_atom h, ZFSet.mem_singleton] at ha
    subst a
    exact (cases_mem hb hx).resolve_right (fun hc ↦ ht _ h hc.1)
  obtain ⟨y, hy, hh⟩ := (mem_support h).mp ha
  have hh' : x ∉ B := fun he ↦ h (hs he)
  exact ih y hy (subset_of_not_atom hb hx hh' hy) hh

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Syntax
