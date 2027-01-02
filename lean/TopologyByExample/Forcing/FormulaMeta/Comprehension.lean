/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Membership
public import TopologyByExample.Forcing.FormulaMeta.Lib
public import TopologyByExample.Forcing.FormulaMeta.Apply
public import TopologyByExample.Forcing.Model.Image
public import TopologyByExample.Forcing.FormulaMeta.Tactic
public import TopologyByExample.Forcing.Logic.Assignments
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# Set comprehension as a uniform term

The same formula supplies the proof that the set exists in each model
and the test for membership. This includes predicates that use the model's
own powerset operation. The bound variable goes in slot zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FormulaMeta

open TransitiveModel TreePoset CaptureFormula

/-- Separation by a uniform predicate gives a uniform term. -/
@[zf_term] theorem term_sep {Δ : Set ZFSet.{u} → Prop}
    {t : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    {P : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], (ℕ → ZFSet.{u}) → ZFSet.{u} → Prop}
    (ht : TermOver Δ t) (hp : UniformOver Δ fun V _ ρ ↦ P V (fun i ↦ ρ (i + 1)) (ρ 0)) :
    TermOver Δ fun V _ ρ ↦ ZFSet.sep (fun x ↦ P V ρ x) (t V ρ) := by
  refine TermOver.of_mem ?_ (((mem (.var 0) ht.shift).and hp).of_iff
    fun _ _ _ _ ↦ ZFSet.mem_sep.symm)
  intro V hV ρ hρ
  obtain ⟨φ, hφ⟩ := hp
  have htV := ht.mem V ρ hρ
  have he : ZFSet.sep (fun x ↦ Realize V φ (envCons x ρ)) (t V ρ) =
      ZFSet.sep (fun x ↦ P V ρ x) (t V ρ) := by
    ext x
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right fun hx ↦ hφ V _ (envCons_mem (trans htV hx) hρ)
  exact he ▸ sep_mem (φ := φ) hρ htV

/-- Replacement by a uniform term, including terms depending on bound variables. -/
@[zf_term] theorem term_imageOf {Δ : Set ZFSet.{u} → Prop}
    {t : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    {F : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u}}
    (ht : TermOver Δ t) (hf : TermOver Δ fun V _ ρ ↦ F V (fun i ↦ ρ (i + 1)) (ρ 0)) :
    TermOver Δ fun V _ ρ ↦ imageOf (t V ρ) (F V ρ) := by
  have h : UniformOver Δ fun V _ ρ ↦ ∃ x ∈ t V (fun i ↦ ρ (i + 1)),
      ρ 0 = F V (fun i ↦ ρ (i + 1)) x := by
    apply bex ht.shift
    exact hf.graph.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 2)
  refine TermOver.of_mem ?_ (h.of_iff fun _ _ _ _ ↦ mem_imageOf.symm)
  intro V _ ρ hρ
  have h : DefTerm V fun η ↦ imageOf (t V η) (F V η) :=
    DefTerm.imageOf (F := fun x η ↦ F V η x) (ht.defTerm V) (hf.defTerm V)
  exact h.mem ρ hρ

end TopologyByExample.Forcing.FormulaMeta
