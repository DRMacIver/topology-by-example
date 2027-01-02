/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ChoiceProfiles

/-!
# Relative size in a membership structure

A bound is witnessed by a definable injection on the model's elements.
When graphs can be formed this is equivalent to the graph sentence.
The countable-union principle uses no fixed choice of an enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


/-- The size comparison made inside the model. -/
def Embeds (M : MembershipModel.{u}) (a b : M.Domain) : Prop :=
  ∃ F, M.FunctionOn a F ∧ (∀ x, M.mem x a → ∀ y, F x y → M.mem y b) ∧
    ∀ x, M.mem x a → ∀ z, M.mem z a → ∀ y, F x y → F z y → x = z

/-- `b` consists of all members of members of `a`. -/
def UnionOf (M : MembershipModel.{u}) (a b : M.Domain) : Prop :=
  ∀ x, M.mem x b ↔ ∃ y, M.mem y a ∧ M.mem x y

/-- Smallness is closed under unions of small families, relative to w. -/
def Unions (M : MembershipModel.{u}) (w : M.Domain) : Prop :=
  ∀ a, M.Embeds a w → (∀ x, M.mem x a → M.Embeds x w) →
    ∀ b, M.UnionOf a b → M.Embeds b w

theorem eval_unionOf (i j : Nat) (ρ : Nat → M.Domain) :
    M.eval (unionOf i j) ρ ↔ M.UnionOf (ρ i) (ρ j) := by
  simp only [unionOf, eval_all, eval_iff, eval_mem, eval_bex, cons_zero, cons_succ, UnionOf]

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union]
  [M.Has .powerset] [M.Has .separation] {w : M.Domain}

theorem eval_embedsIn (i j : Nat) (ρ : Nat → M.Domain) :
    M.eval (embedsIn i j) ρ ↔ M.Embeds (ρ i) (ρ j) := by
  simp only [embedsIn, eval_ex, eval_and, eval_isFunc, eval_ball, eval_imp, eval_edge,
    eval_eq, cons_zero, cons_succ]
  constructor
  · rintro ⟨g, hg, h⟩
    exact ⟨_, hg.functionOn, fun _ _ _ he => hg.target he,
      fun x hx z hz y he he' => h _ hx _ hz _ (hg.target he) he he'⟩
  · rintro ⟨F, hf, ht, hinj⟩
    obtain ⟨g, hg, he⟩ := hf.graph ht
    exact ⟨g, hg, fun x hx z hz y _ h k =>
      hinj _ hx _ hz _ ((he x hx y).mp h) ((he z hz y).mp k)⟩

theorem Naturals.profile_unions (hw : M.Naturals w) :
    M.profile .countableUnions ↔ M.Unions w := by
  rw [M.profile_countableUnions, M.holds_iff (φ := countableUnions) rfl (fun _ => w)]
  simp only [countableUnions, eval_ex, eval_and, eval_isNaturalNumbers, eval_all, eval_imp,
    eval_embedsIn, eval_ball, eval_unionOf, cons_zero, cons_succ]
  constructor
  · rintro ⟨u, hu, h⟩
    obtain rfl := hu.unique hw
    exact h
  · exact fun h => ⟨w, hw, h⟩

end TopologyByExample.Forcing.MembershipModel
