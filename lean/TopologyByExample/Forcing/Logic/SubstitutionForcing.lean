/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingRules

/-!
# Substituting forced equalities in an open formula

Equality at a condition is sufficient. Arguments that choose
local representatives of names can transport arbitrary open
predicates back to the original names.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}

variable {a b x y z : S.Name}

theorem eq.mono (h : S.eq p x y) (hq : P.le q p) : S.eq q x y :=
  (S.regular_eq x y).mono h hq

theorem mem.mono (h : S.mem p x a) (hq : P.le q p) : S.mem q x a :=
  (S.regular_mem x a).mono h hq

theorem eq.symm (h : S.eq p x y) : S.eq p y x := S.eq_symm h

theorem eq.trans (h : S.eq p x y) (k : S.eq p y z) : S.eq p x z := S.eq_trans h k

theorem mem.left (h : S.mem p x a) (he : S.eq p x y) : S.mem p y a :=
  S.subst_mem he (S.eq_refl _ _) h

theorem mem.right (h : S.mem p x a) (he : S.eq p a b) : S.mem p x b :=
  S.subst_mem (S.eq_refl _ _) he h

theorem force.subst (h : S.force p φ ρ) (he : ∀ i, S.eq p (ρ i) (σ i)) : S.force p φ σ := by
  induction φ generalizing p ρ σ with
  | mem i j => exact S.subst_mem (he i) (he j) h
  | eq i j => exact ((he i).symm.trans h).trans (he j)
  | and _ _ ih ik => exact ⟨ih h.1 he, ik h.2 he⟩
  | not _ ih => exact fun q hq hn => h q hq (ih hn (fun i => (he i).symm.mono hq))
  | ex φ ih =>
    intro q hq
    obtain ⟨r, hr, x, hx⟩ := h q hq
    refine ⟨r, hr, x, ih hx ?_⟩
    intro i
    cases i with
    | zero => exact S.eq_refl _ _
    | succ i => exact (he i).mono (P.trans hr hq)

theorem force.replace (h : S.force p φ (cons x ρ)) (he : S.eq p x y) :
    S.force p φ (cons y ρ) := by
  apply h.subst
  intro i
  cases i with
  | zero => exact he
  | succ i => exact S.eq_refl p (ρ i)

theorem force_bex (i : Nat) : S.force p (bex i φ) ρ ↔
    P.DenseBelow p (fun q => ∃ x, S.mem q x (ρ i) ∧ S.force q φ (cons x ρ)) := Iff.rfl

theorem force_bex_intro {i : Nat} (hx : S.mem p x (ρ i)) (h : S.force p φ (cons x ρ)) :
    S.force p (bex i φ) ρ :=
  (force_bex i).mpr fun q hq => ⟨q, P.refl q, x, hx.mono hq, h.mono hq⟩

theorem Forces.allN (h : S.Forces p φ) (n : Nat) : S.Forces p (ZFFormula.allN n φ) := by
  induction n with
  | zero => exact h
  | succ n ih => exact fun _ => force_all.mpr (fun _ => ih _)

end NameModel

end TopologyByExample.Forcing
