/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Comparison
public import TopologyByExample.Forcing.Boolean.ChangeGround.Connectives
public import TopologyByExample.Forcing.Boolean.ChangeGround.Transport
public import TopologyByExample.Forcing.Boolean.Reflector.Endpoints
public import TopologyByExample.Forcing.Logic.Assignments

/-!
# The same name codes can give different unbounded truth values

A new subset of a ground set A separates the two Boolean truth
values of an existential formula with checked ground parameters.
Use the atomic choice forcing for A so that every extension is exactly
its ground. The new subset witnesses an existential statement false
in the old ground.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

open TransitiveModel CompleteEmbedding

/-- The first parameter has a subset missing from the second parameter. -/
def missingSubset : ZFFormula := .ex (.and (.subset 0 1) (.not (.mem 0 2)))

theorem realize_missingSubset {M : Set ZFSet.{u}} [TransitiveModel M]
    (ρ : ℕ → ZFSet.{u}) :
    Realize M missingSubset ρ ↔ ∃ x ∈ M, x ⊆ ρ 0 ∧ x ∉ ρ 1 := by
  rw [missingSubset, realize_ex]
  refine exists_congr fun x => and_congr_right fun hx => ?_
  rw [realize_and, ZFFormula.realize_subset TransitiveModel.trans
    (show envCons x ρ 0 ∈ M from hx)]
  rfl

variable {M N : CTM.{u}} {A X : ZFSet.{u}}

theorem atomicChoice_point (ha : A ∈ M.carrier) (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}
    (hm : ∀ n, ρ n ∈ M.carrier) {H : Set ZFSet.{u}}
    (hh : IsGeneric (atomicChoice ha).booleanPoset H) :
    hh.point ((atomicChoice ha).booleanPoset.truthValue φ
      (ρ := check (atomicChoice ha).booleanPoset.one ∘ ρ)
      (fun n => check_mem (atomicChoice ha).booleanPoset.one_mem (hm n))) ↔
    Realize M.carrier φ ρ := by
  let P := (atomicChoice ha).booleanPoset
  have he : val H ∘ (check P.one ∘ ρ) = ρ := funext fun n => val_check hh.one_mem (ρ n)
  rw [P.point_truthValue φ (ρ := check P.one ∘ ρ) _ (fun n => isName_check P.one_mem_P _) hh,
    he, atomicChoice_boolean_extension ha hh]

/-- A sharp failure of truth-value transport outside the bounded fragment.
The old and new positive-poset assignments use the very same name codes. -/
theorem atomicChoice_truth_changes (h : M.carrier ⊆ N.carrier) (ha : A ∈ M.carrier)
    (hm : X ∈ N.carrier) (hx : X ⊆ A) (hn : X ∉ M.carrier) :
    let P := atomicChoice ha
    ∃ ρ : ℕ → ZFSet.{u}, ∃ hr : ∀ n, ρ n ∈ M.carrier,
      (∀ n, IsName P.booleanPoset.P (ρ n)) ∧
      (P.recompletion h).transport (P.booleanPoset.truthValue missingSubset hr) = ⊥ ∧
      (P.over h).booleanPoset.truthValue missingSubset (ρ := ρ) (fun n => h (hr n)) = ⊤ := by
  let P := atomicChoice ha
  let ρ := envCons A (fun _ => powersetIn M.carrier A)
  have hr := envCons_mem ha (ρ := fun _ => powersetIn M.carrier A) (fun _ => powersetIn_mem ha)
  let σ := check P.booleanPoset.one ∘ ρ
  have hs : ∀ n, σ n ∈ M.carrier := fun n => check_mem P.booleanPoset.one_mem (hr n)
  refine ⟨σ, hs, fun _ => isName_check P.booleanPoset.one_mem_P _, ?_, ?_⟩
  · have hb : P.booleanPoset.truthValue missingSubset hs = ⊥ := by
      apply eq_of_point
      intro H hh
      rw [map_bot]
      refine iff_false_intro fun hf => ?_
      have he := (atomicChoice_point ha missingSubset hr hh).mp hf
      obtain ⟨x, hxm, hxa, hxb⟩ := (realize_missingSubset ρ).mp he
      exact hxb ((mem_powersetIn ha).mpr ⟨hxm, hxa⟩)
    rw [hb, map_bot]
  · apply eq_of_point
    intro H hh
    rw [map_top]
    refine iff_true_intro ?_
    have hρ : ∀ n, ρ n ∈ N.carrier := fun n => h (hr n)
    apply (atomicChoice_point (h ha) missingSubset hρ hh).mpr
    exact (realize_missingSubset ρ).mpr
      ⟨X, hm, hx, fun he => hn ((mem_powersetIn ha).mp he).1⟩

end TopologyByExample.Forcing.ForcingPoset
