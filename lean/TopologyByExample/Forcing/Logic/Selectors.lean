/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Relations

/-!
# Choice functions and definable selectors

The equivalent formulations here avoid coding ordered pairs during
construction of a selector. A definability hypothesis does real work.
An arbitrary external selector need not give any object in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

/-- Choice of a member of each set in an arbitrary set of nonempty sets. -/
def Selects (M : MembershipModel.{u}) : Prop :=
  ∀ a, (∀ x, M.mem x a → ∃ y, M.mem y x) →
    ∃ F, M.FunctionOn a F ∧ ∀ x, M.mem x a → ∀ y, F x y → M.mem y x

/-- A relation from the first set to the second with at least one possible
value at each argument. -/
def Total (M : MembershipModel.{u}) (a b : M.Domain)
    (R : M.Domain → M.Domain → Prop) : Prop :=
  ∀ x, M.mem x a → ∃ y, M.mem y b ∧ R x y

/-- Every definable total relation on a rectangle has a selector. -/
def SelectsOn (M : MembershipModel.{u}) (a b : M.Domain) : Prop :=
  ∀ R, M.RelDef R → M.Total a b R →
    ∃ F, M.FunctionOn a F ∧ ∀ x, M.mem x a → ∀ y, F x y → M.mem y b ∧ R x y

variable [M.Has .pairing] [M.Has .extensionality]

theorem eval_totalOn (i j k : Nat) (ρ : Nat → M.Domain) :
    M.eval (totalOn i j k) ρ ↔ M.Total (ρ i) (ρ j) (fun x y => M.mem (M.pair x y) (ρ k)) := by
  simp only [totalOn, eval_ball, eval_bex, eval_edge, cons_zero, cons_succ, Total]

theorem selects_of_choice (h : M.profile .choice) : M.Selects := by
  intro a ha
  have hp := (M.profile_choice.mp h) (fun _ => a)
  rw [choiceFunctions, eval_all] at hp
  specialize hp a
  simp only [eval_imp, eval_ball, eval_ex, eval_mem, eval_and, eval_isFunc, eval_bex, eval_pair,
    cons_zero, cons_succ] at hp
  obtain ⟨g, b, hg, hf⟩ := hp ha
  refine ⟨_, hg.functionOn, fun x hx y hy => ?_⟩
  obtain ⟨z, hz, _, he, rfl⟩ := hf x hx
  exact (hg.functionOn.unique hx he hy) ▸ hz

variable [M.Has .union] [M.Has .powerset] [M.Has .separation]

theorem choice_of_selects (h : M.Selects) : M.profile .choice := by
  apply M.profile_choice.mpr
  intro ρ
  simp only [choiceFunctions, eval_all, eval_imp, eval_ball, eval_ex, eval_mem,
    eval_and, eval_isFunc, eval_bex, eval_pair, cons_zero, cons_succ]
  intro a ha
  obtain ⟨F, hf, he⟩ := h a ha
  obtain ⟨b, hb⟩ := union_exists a
  obtain ⟨g, hg, hfg⟩ := hf.graph (b := b) fun x hx y hy =>
    (hb y).mpr ⟨x, hx, he x hx y hy⟩
  refine ⟨g, b, hg, fun x hx => ?_⟩
  obtain ⟨y, hy⟩ := hf.total x hx
  exact ⟨y, he x hx y hy, _, (hfg x hx y).mpr hy, rfl⟩

theorem profile_selects : M.profile .choice ↔ M.Selects :=
  ⟨selects_of_choice, choice_of_selects⟩

theorem eval_choiceOn (i j : Nat) (ρ : Nat → M.Domain) :
    M.eval (choiceOn i j) ρ ↔ M.SelectsOn (ρ i) (ρ j) := by
  simp only [choiceOn, eval_all, eval_imp, eval_totalOn, eval_ex, eval_and, eval_isFunc,
    eval_ball, eval_bex, eval_edge, cons_zero, cons_succ]
  constructor
  · intro h R hd ht
    obtain ⟨r, hr⟩ := hd.code (ρ i) (ρ j)
    obtain ⟨g, hg, he⟩ := h r fun x hx => by
      obtain ⟨y, hy, hxy⟩ := ht x hx
      exact ⟨y, hy, (hr.edge x y).mpr ⟨hx, hy, hxy⟩⟩
    refine ⟨_, hg.functionOn, fun x hx y hy => ?_⟩
    obtain ⟨z, hz, hz', hs⟩ := he x hx
    have eq : z = y := hg.functionOn.unique hx hz' hy
    subst z
    exact ⟨hz, ((hr.edge x y).mp hs).2.2⟩
  · intro h r ht
    obtain ⟨F, hf, ht⟩ := h _ (.edge r) ht
    obtain ⟨g, hg, he⟩ := hf.graph (b := ρ j) fun x hx y hy => (ht x hx y hy).1
    refine ⟨g, hg, fun x hx => ?_⟩
    obtain ⟨y, hy⟩ := hf.total x hx
    exact ⟨y, (ht x hx y hy).1, (he x hx y).mpr hy, (ht x hx y hy).2⟩

end TopologyByExample.Forcing.MembershipModel
