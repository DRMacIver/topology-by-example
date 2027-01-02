/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Pairs

/-!
# Internal functions and definable relations

An internally definable single-valued total relation on a set has a
graph when its values are bounded by a set. This direction uses
Pairing, Union, Power Set, Separation and Extensionality. There is no
appeal to Replacement, Foundation or Choice. The converse needs only
Pairing and Extensionality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

/-- A definable relation with exactly one value at each point of the domain.
Values at points outside the domain are irrelevant. -/
structure FunctionOn (M : MembershipModel.{u}) (a : M.Domain)
    (F : M.Domain → M.Domain → Prop) : Prop where
  definable : M.RelDef F
  total : ∀ x, M.mem x a → ∃ y, F x y
  unique : ∀ {x y z}, M.mem x a → F x y → F x z → y = z

variable [M.Has .pairing] [M.Has .extensionality]

/-- A set coding the restriction of a relation to a rectangle. -/
def Codes (M : MembershipModel.{u}) [M.Has .pairing] (a b g : M.Domain)
    (R : M.Domain → M.Domain → Prop) : Prop :=
  ∀ p, M.mem p g ↔ ∃ x, M.mem x a ∧ ∃ y, M.mem y b ∧ R x y ∧ p = M.pair x y

/-- An internal function with prescribed domain and target. -/
structure Graph (M : MembershipModel.{u}) [M.Has .pairing] (a b g : M.Domain) : Prop where
  proper : ∀ p, M.mem p g → ∃ x, M.mem x a ∧ ∃ y, M.mem y b ∧ p = M.pair x y
  total : ∀ x, M.mem x a → ∃ y, M.mem y b ∧ M.mem (M.pair x y) g
  unique : ∀ {x y z}, M.mem x a → M.mem y b → M.mem z b →
    M.mem (M.pair x y) g → M.mem (M.pair x z) g → y = z

variable {a b g : M.Domain} {R F : M.Domain → M.Domain → Prop}

omit [M.Has .extensionality] in
theorem Codes.edge (h : M.Codes a b g R) (x y) :
    M.mem (M.pair x y) g ↔ M.mem x a ∧ M.mem y b ∧ R x y := by
  rw [h]
  constructor
  · rintro ⟨x', hx, y', hy, ht, e⟩
    obtain ⟨rfl, rfl⟩ := pair_injective e
    exact ⟨hx, hy, ht⟩
  · rintro ⟨hx, hy, ht⟩
    exact ⟨x, hx, y, hy, ht, rfl⟩

omit [M.Has .extensionality] in
theorem Graph.target (h : M.Graph a b g) {x y} (he : M.mem (M.pair x y) g) : M.mem y b := by
  obtain ⟨_, _, _, hy, e⟩ := h.proper _ he
  exact (pair_injective e).2.symm ▸ hy

theorem Graph.functionOn (h : M.Graph a b g) :
    M.FunctionOn a (fun x y => M.mem (M.pair x y) g) where
  definable := .edge g
  total x hx := let ⟨y, _, hy⟩ := h.total x hx; ⟨y, hy⟩
  unique hx he hd := h.unique hx (h.target he) (h.target hd) he hd

theorem eval_edge (i j k : Nat) (ρ : Nat → M.Domain) :
    M.eval (edge i j k) ρ ↔ M.mem (M.pair (ρ j) (ρ k)) (ρ i) := by
  simp only [edge, eval_bex, eval_pair, cons_succ, cons_zero]
  exact ⟨fun ⟨_, hp, rfl⟩ => hp, fun hp => ⟨_, hp, rfl⟩⟩

theorem eval_isFunc (i j k : Nat) (ρ : Nat → M.Domain) :
    M.eval (isFunc i j k) ρ ↔ M.Graph (ρ i) (ρ j) (ρ k) := by
  simp only [isFunc, eval_and, eval_ball, eval_bex, eval_pair, eval_imp, eval_eq,
    cons_zero, cons_succ]
  constructor
  · rintro ⟨hp, he⟩
    refine ⟨hp, fun x hx => ?_, fun {x y z} hx hy hz hy' hz' => ?_⟩
    · obtain ⟨y, hy, ⟨_, ht, rfl⟩, _⟩ := he x hx
      exact ⟨y, hy, ht⟩
    · obtain ⟨w, _, _, hu⟩ := he x hx
      exact (hu _ hy ⟨_, hy', rfl⟩).trans (hu _ hz ⟨_, hz', rfl⟩).symm
  · intro h
    refine ⟨h.proper, fun x hx => ?_⟩
    obtain ⟨y, hy, he⟩ := h.total x hx
    refine ⟨y, hy, ⟨_, he, rfl⟩, ?_⟩
    rintro z hz ⟨_, ht, rfl⟩
    exact h.unique hx hz hy ht he

variable [M.Has .union] [M.Has .powerset] [M.Has .separation]

omit [M.Has .extensionality] [M.Has .powerset] [M.Has .separation] in
theorem binary_union (a b : M.Domain) : M.Rep (fun x => M.mem x a ∨ M.mem x b) := by
  refine (union_exists (M.upair a b)).congr fun x => ?_
  constructor
  · rintro ⟨y, hy, hx⟩
    rcases (mem_upair a b y).mp hy with rfl | rfl
    · exact .inl hx
    · exact .inr hx
  · rintro (ha | hb)
    · exact ⟨a, (mem_upair _ _ _).mpr (.inl rfl), ha⟩
    · exact ⟨b, (mem_upair _ _ _).mpr (.inr rfl), hb⟩

theorem RelDef.code (hd : M.RelDef R) (a b : M.Domain) : ∃ g, M.Codes a b g R := by
  obtain ⟨s, hs⟩ := binary_union a b
  obtain ⟨t, ht⟩ := powerset_exists s
  obtain ⟨u, hu⟩ := powerset_exists t
  have hd' : M.ClassDef fun p =>
      ∃ x, M.mem x a ∧ ∃ y, M.mem y b ∧ R x y ∧ p = M.pair x y := by
    apply Form.ex
    apply Form.and (Form.mem .last (.param a))
    apply Form.ex
    exact (Form.mem .last (.param b)).and ((hd.app (.prev .last) .last).and
      (Form.pair (.prev .last) .last (.prev (.prev .only))))
  refine (separate u hd').congr fun p => ⟨And.right, fun hp => ⟨?_, hp⟩⟩
  obtain ⟨x, hx, y, hy, _, rfl⟩ := hp
  have hxs := (hs x).mpr (.inl hx)
  have hys := (hs y).mpr (.inr hy)
  refine (hu _).mpr fun q hq => (ht _).mpr fun z hz => ?_
  rcases (mem_upair _ _ q).mp hq with rfl | rfl
  · rcases (mem_upair _ _ z).mp hz with rfl | rfl <;> exact hxs
  · rcases (mem_upair _ _ z).mp hz with rfl | rfl
    · exact hxs
    · exact hys

theorem FunctionOn.graph (h : M.FunctionOn a F)
    (ht : ∀ x, M.mem x a → ∀ y, F x y → M.mem y b) :
    ∃ g, M.Graph a b g ∧ ∀ x, M.mem x a → ∀ y, M.mem (M.pair x y) g ↔ F x y := by
  obtain ⟨g, hg⟩ := h.definable.code a b
  have he (x) (hx : M.mem x a) (y) : M.mem (M.pair x y) g ↔ F x y :=
    (hg.edge x y).trans ⟨fun e => e.2.2, fun f => ⟨hx, ht x hx y f, f⟩⟩
  refine ⟨g, ⟨?_, ?_, ?_⟩, he⟩
  · intro p hp
    obtain ⟨x, hx, y, hy, _, eq⟩ := (hg p).mp hp
    exact ⟨x, hx, y, hy, eq⟩
  · intro x hx
    obtain ⟨y, hy⟩ := h.total x hx
    exact ⟨y, ht x hx y hy, (he x hx y).mpr hy⟩
  · intro x y z hx _ _ hy hz
    exact h.unique hx ((he x hx y).mp hy) ((he x hx z).mp hz)

end TopologyByExample.Forcing.MembershipModel
