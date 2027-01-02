/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Foundations.Steps

/-!
# Regression tests for density and local names

A forced existential has no witnessing name at the root, and the membership of
a fixed name is undecided. This example needs no choice of set-theory background.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open TopologyByExample.Forcing
open MembershipModel

namespace TopologyByExample.Foundations.Tests.Fork

variable {P : ForcingOrder} {S : NameModel P} {p q r : P.Condition} {x y a : S.Name}

example (hq : P.le q p) (hr : P.le r q) (hx : S.mem p x a) (e : S.eq p x y) :
    S.mem p x a ∧ S.mem q y a ∧ S.mem r y a := by
  carry_forcing hq with [hx, e] as [hxq, eqy]
  have hy := hxq.left eqy
  carry_forcing hr with [hy] as [hyr]
  fail_if_success have _ : x = y := e
  exact ⟨hx, hy, hyr⟩

example (hq : P.le q p) (hr : P.le r q) (hx : S.mem p x a) : S.mem r x a := by
  carry_forcing (P.trans hr hq) with [hx]
  exact hx

example (_hq : P.le q p) (no : ¬ S.mem p x a) : ¬ S.mem p x a := by
  fail_if_success carry_forcing _hq with [no]
  exact no

example (d : P.DenseBelow p fun t => S.mem t x a) : S.mem p x a :=
  (S.regular_mem x a).of_dense d

/-- Two incompatible extensions of the root. -/
def order : ForcingOrder where
  Condition := Option Bool
  nonempty := ⟨none⟩
  le q p := p = none ∨ q = p
  refl _ := Or.inr rfl
  trans := by
    rintro r q p hr (h | rfl)
    · exact .inl h
    · exact hr

/-- The two possible witnesses are visible on opposite branches. -/
def model : NameModel order where
  Name := Bool
  nonempty := ⟨false⟩
  eq _ a b := a = b
  mem p a _ := p = some a
  regular_eq := fun _ _ => ⟨fun h _ => h, fun hd => hd.exists.choose_spec.2⟩
  regular_mem := by
    intro x y
    constructor
    · rintro p q rfl (h | rfl)
      · contradiction
      · rfl
    · intro p hd
      cases p with
      | none =>
        obtain ⟨r, hr, e⟩ := hd (some (!x)) (.inl rfl)
        rcases hr with h | h
        · contradiction
        · have hx : (!x) = x := Option.some.inj (h.symm.trans e)
          cases x <;> contradiction
      | some a =>
        obtain ⟨r, hr, e⟩ := hd (some a) (order.refl _)
        rcases hr with h | h
        · contradiction
        · exact h.symm.trans e
  eq_refl := fun _ _ => rfl
  eq_symm := Eq.symm
  eq_trans := Eq.trans
  subst_mem := by rintro _ _ _ _ _ rfl rfl h; exact h

theorem forcedExistential : model.Forces none (.ex (.mem 0 0)) := by
  intro ρ q _
  cases q with
  | none => exact ⟨some true, .inl rfl, true, rfl⟩
  | some x => exact ⟨some x, order.refl _, x, rfl⟩

theorem noTopWitness : ¬ ∃ x, model.mem none x x := by
  rintro ⟨_, h⟩
  contradiction

theorem undecided : ¬ model.force none (.mem 0 0) (fun _ => true) ∧
    ¬ model.force none (.not (.mem 0 0)) (fun _ => true) := by
  constructor
  · intro e
    change none = some true at e
    contradiction
  · exact fun e => e (some true) (.inl rfl) rfl



/-- Truth on just one branch fails to imply truth at the root. -/
theorem branch_only : model.mem (some true) true true ∧ ¬ model.mem none true true :=
  ⟨rfl, by intro h; contradiction⟩

/-- The negative of a forcing judgment need not survive strengthening. -/
theorem failure_not_persistent :
    ¬ ∀ (p q : order.Condition), order.le q p → ¬ model.mem p true true →
      ¬ model.mem q true true :=
  fun h => h none (some true) (.inl rfl) branch_only.2 branch_only.1

end TopologyByExample.Foundations.Tests.Fork
