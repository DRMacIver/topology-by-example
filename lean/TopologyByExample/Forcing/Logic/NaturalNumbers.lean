/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Fragments

/-!
# The natural numbers without Foundation

Use the least inductive set. No external recursion principle for all
its members is assumed. Induction is available for predicates definable
in the structure. This also works if its natural numbers are nonstandard.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

/-- The empty object. -/
def IsZero (M : MembershipModel.{u}) (e : M.Domain) : Prop := ∀ x, ¬ M.mem x e

/-- Ordinal successor, specified by its elements. -/
def Next (M : MembershipModel.{u}) (x y : M.Domain) : Prop :=
  ∀ z, M.mem z y ↔ z = x ∨ M.mem z x

/-- An inductive set. -/
structure Inductive (M : MembershipModel.{u}) (a : M.Domain) : Prop where
  zero : ∃ e, M.mem e a ∧ M.IsZero e
  step : ∀ x, M.mem x a → ∃ y, M.mem y a ∧ M.Next x y

/-- The least inductive set. -/
structure Naturals (M : MembershipModel.{u}) (w : M.Domain) : Prop extends M.Inductive w where
  least : ∀ a, M.Inductive a → ∀ x, M.mem x w → M.mem x a

variable {x y z w e : M.Domain}

theorem IsZero.unique [M.Has .extensionality] (h : M.IsZero x) (k : M.IsZero y) : x = y :=
  ext fun z => ⟨fun hz => (h z hz).elim, fun hz => (k z hz).elim⟩

theorem Next.unique [M.Has .extensionality] (h : M.Next x y) (k : M.Next x z) : y = z :=
  ext fun a => (h a).trans (k a).symm

theorem Naturals.unique [M.Has .extensionality] (h : M.Naturals x) (k : M.Naturals y) : x = y :=
  ext fun z => ⟨h.least y k.toInductive z, k.least x h.toInductive z⟩

theorem Inductive.mem_zero [M.Has .extensionality] (h : M.Inductive w) (he : M.IsZero e) :
    M.mem e w := by
  obtain ⟨_, hx, hx'⟩ := h.zero
  exact hx'.unique he ▸ hx

theorem Inductive.mem_next [M.Has .extensionality] (h : M.Inductive w) (hx : M.mem x w)
    (hy : M.Next x y) : M.mem y w := by
  obtain ⟨_, hz, hz'⟩ := h.step x hx
  exact hz'.unique hy ▸ hz

theorem eval_isEmpty (i : Nat) (ρ : Nat → M.Domain) :
    M.eval (isEmpty i) ρ ↔ M.IsZero (ρ i) := by
  simp only [isEmpty, bot, top, eval_ball, eval_not, eval_eq]
  exact ⟨fun h x hx => h x hx trivial, fun h x hx => (h x hx).elim⟩

theorem eval_isSucc (i j : Nat) (ρ : Nat → M.Domain) :
    M.eval (isSucc i j) ρ ↔ M.Next (ρ i) (ρ j) := by
  simp only [isSucc, subset, eval_and, eval_ball, eval_mem, eval_or, eval_eq,
    cons_zero, cons_succ]
  constructor
  · rintro ⟨hx, hs, ht⟩ z
    exact ⟨ht z, fun h => h.elim (fun e => e.symm ▸ hx) (hs z)⟩
  · intro h
    exact ⟨(h _).mpr (.inl rfl), fun _ hx => (h _).mpr (.inr hx), fun z => (h z).mp⟩

theorem eval_isInductiveSet (i : Nat) (ρ : Nat → M.Domain) :
    M.eval (isInductiveSet i) ρ ↔ M.Inductive (ρ i) := by
  simp only [isInductiveSet, eval_and, eval_ball, eval_bex, eval_isEmpty, eval_isSucc,
    cons_zero, cons_succ]
  exact ⟨fun h => ⟨h.1, h.2⟩, fun h => ⟨h.zero, h.step⟩⟩

theorem eval_isNaturalNumbers (i : Nat) (ρ : Nat → M.Domain) :
    M.eval (isNaturalNumbers i) ρ ↔ M.Naturals (ρ i) := by
  simp only [isNaturalNumbers, subset, eval_and, eval_all, eval_imp, eval_isInductiveSet,
    eval_ball, eval_mem, cons_zero, cons_succ]
  exact ⟨fun h => ⟨h.1, h.2⟩, fun h => ⟨h.toInductive, h.least⟩⟩

theorem profile_infinity : M.profile .infinity ↔ ∃ a, M.Inductive a := by
  have hρ (ρ : Nat → M.Domain) : M.eval inductiveInfinity ρ ↔ ∃ a, M.Inductive a :=
    exists_congr fun a => eval_isInductiveSet 0 (cons a ρ)
  obtain ⟨d⟩ := M.nonempty
  constructor
  · exact fun h => (hρ _).mp (h _ rfl (fun _ => d))
  · rintro h _ rfl ρ
    exact (hρ _).mpr h

theorem classDef_inductive (M : MembershipModel.{u}) : M.ClassDef M.Inductive :=
  (Form.of_eval (Γ := .one M) (isInductiveSet 0) (fun x _ => x) (fun _ => .only)).congr
    fun x => eval_isInductiveSet 0 (fun _ => x)

theorem exists_naturals [M.Has .infinity] [M.Has .separation] [M.Has .extensionality] :
    ∃ w, M.Naturals w := by
  obtain ⟨a, ha⟩ := (profile_infinity (M := M)).mp Has.holds
  have hd : M.ClassDef (fun x => ∀ b, M.Inductive b → M.mem x b) := by
    apply Form.all
    exact ((classDef_inductive M).app .last).imp (Form.mem (.prev .only) .last)
  obtain ⟨w, hw⟩ := separate a hd
  refine ⟨w, ⟨?_, ?_⟩, fun b hb x hx => ((hw x).mp hx).2 b hb⟩
  · obtain ⟨e, he, he'⟩ := ha.zero
    exact ⟨e, (hw e).mpr ⟨he, fun _ hb => hb.mem_zero he'⟩, he'⟩
  · intro x hx
    obtain ⟨hxa, hxb⟩ := (hw x).mp hx
    obtain ⟨y, hy, hy'⟩ := ha.step x hxa
    exact ⟨y, (hw y).mpr ⟨hy, fun b hb => hb.mem_next (hxb b hb) hy'⟩, hy'⟩

theorem Naturals.induction [M.Has .separation] (h : M.Naturals w) {P : M.Domain → Prop}
    (hd : M.ClassDef P) (hz : ∀ x, M.IsZero x → P x)
    (hs : ∀ x, M.mem x w → P x → ∀ y, M.Next x y → P y) : ∀ x, M.mem x w → P x := by
  obtain ⟨a, ha⟩ := separate w hd
  have hi : M.Inductive a := by
    constructor
    · obtain ⟨e, he, he'⟩ := h.zero
      exact ⟨e, (ha e).mpr ⟨he, hz e he'⟩, he'⟩
    · intro x hx
      obtain ⟨hxw, hpx⟩ := (ha x).mp hx
      obtain ⟨y, hy, hy'⟩ := h.step x hxw
      exact ⟨y, (ha y).mpr ⟨hy, hs x hxw hpx y hy'⟩, hy'⟩
  exact fun x hx => ((ha x).mp (h.least a hi x hx)).2

theorem Naturals.zero_or_mem [M.Has .separation] [M.Has .extensionality]
    (h : M.Naturals w) (he : M.IsZero e) (hx : M.mem x w) : x = e ∨ M.mem e x := by
  have hd : M.ClassDef (fun z => z = e ∨ M.mem e z) :=
    (Form.eq .only (.param e)).or (Form.mem (.param e) .only)
  refine h.induction hd (fun _ hz => .inl (hz.unique he)) ?_ x hx
  intro z _ hz y hy
  exact .inr ((hy e).mpr (hz.imp_left Eq.symm))

end TopologyByExample.Forcing.MembershipModel
