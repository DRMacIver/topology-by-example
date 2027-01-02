/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Context

/-!
# Definable classes and binary relations with parameters

The context interface and ordinary evaluation at a parameter tuple
describe the same classes and relations. This gives the entry point
for Separation, Replacement and Collection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

variable {P : M.Domain → Prop} {R : M.Domain → M.Domain → Prop}

theorem Slot.only : M.Slot (.one M) id := Slot.var 0

theorem Slot.fst : M.Slot (.two M) Prod.fst := Slot.var 0

theorem Slot.snd : M.Slot (.two M) Prod.snd := Slot.var 1

theorem ClassDef.of_eval (φ : ZFFormula) (ρ : Nat → M.Domain) :
    M.ClassDef (fun x => M.eval φ (cons x ρ)) :=
  Form.of_eval φ _ (fun | 0 => Slot.only | n + 1 => Slot.param (ρ n))

theorem RelDef.of_eval (φ : ZFFormula) (ρ : Nat → M.Domain) :
    M.RelDef (fun x y => M.eval φ (cons x (cons y ρ))) :=
  Form.of_eval φ _ (fun | 0 => Slot.fst | 1 => Slot.snd | n + 2 => Slot.param (ρ n))

theorem ClassDef.formula (h : M.ClassDef P) :
    ∃ φ ρ, ∀ x, M.eval φ (cons x ρ) ↔ P x := by
  obtain ⟨φ, v, h⟩ := h
  obtain ⟨d⟩ := M.nonempty
  let ρ := fun i => Sum.elim (fun _ => d) id (v i)
  let r := fun i => Sum.elim (fun _ => 0) (fun _ => i + 1) (v i)
  refine ⟨φ.reindex r, ρ, fun x => ?_⟩
  rw [eval_reindex]
  refine Iff.trans (M.eval_congr ?_) (h x)
  intro i _
  simp only [Function.comp_apply, ρ, r]
  cases e : v i <;> simp [e, Context.one, Context.value]

theorem RelDef.formula (h : M.RelDef R) :
    ∃ φ ρ, ∀ x y, M.eval φ (cons x (cons y ρ)) ↔ R x y := by
  obtain ⟨φ, v, h⟩ := h
  obtain ⟨d⟩ := M.nonempty
  let ρ := fun i => Sum.elim (fun _ => d) id (v i)
  let r := fun i => Sum.elim (fun | 0 => 0 | _ + 1 => 1) (fun _ => i + 2) (v i)
  refine ⟨φ.reindex r, ρ, fun x y => ?_⟩
  rw [eval_reindex]
  refine Iff.trans (M.eval_congr ?_) (h (x, y))
  intro i _
  simp only [Function.comp_apply, ρ, r]
  rcases e : v i with (_ | _) | _ <;> simp [e, Context.two, Context.value]

theorem ClassDef.congr {Q : M.Domain → Prop}
    (h : M.ClassDef P) (e : ∀ x, P x ↔ Q x) : M.ClassDef Q :=
  Form.congr h e

theorem RelDef.congr {Q : M.Domain → M.Domain → Prop}
    (h : M.RelDef R) (e : ∀ x y, R x y ↔ Q x y) : M.RelDef Q :=
  Form.congr (Γ := .two M) (P := fun x => R x.1 x.2) (Q := fun x => Q x.1 x.2) h fun x => e x.1 x.2

theorem RelDef.mem (M : MembershipModel.{u}) : M.RelDef M.mem :=
  Form.mem .fst .snd

theorem RelDef.eq (M : MembershipModel.{u}) : M.RelDef Eq :=
  Form.eq .fst .snd

theorem RelDef.swap (h : M.RelDef R) : M.RelDef (fun y x => R x y) :=
  h.app .snd .fst

theorem RelDef.left (h : M.RelDef R) (a : M.Domain) : M.ClassDef (R a) :=
  h.app (.param a) .only

theorem RelDef.right (h : M.RelDef R) (a : M.Domain) : M.ClassDef (fun x => R x a) :=
  h.app .only (.param a)

theorem RelDef.exists {S : M.Domain → M.Domain → Prop} (h : M.RelDef R) (k : M.RelDef S) :
    M.RelDef (fun x z => ∃ y, R x y ∧ S y z) := by
  unfold RelDef
  apply Form.ex
  exact (h.app (.prev .fst) .last).and (k.app .last (.prev .snd))

/-- The elements satisfying this predicate form an object of the model. -/
def Rep (M : MembershipModel.{u}) (P : M.Domain → Prop) : Prop :=
  ∃ a, ∀ x, M.mem x a ↔ P x

theorem Rep.definable (h : M.Rep P) : M.ClassDef P := by
  obtain ⟨a, ha⟩ := h
  exact ((RelDef.mem M).right a).congr ha

theorem Rep.congr {Q : M.Domain → Prop} (h : M.Rep P) (e : ∀ x, P x ↔ Q x) : M.Rep Q :=
  let ⟨a, ha⟩ := h
  ⟨a, fun x => (ha x).trans (e x)⟩

theorem rep_mem (a : M.Domain) : M.Rep (fun x => M.mem x a) := ⟨a, fun _ => Iff.rfl⟩

end TopologyByExample.Forcing.MembershipModel
