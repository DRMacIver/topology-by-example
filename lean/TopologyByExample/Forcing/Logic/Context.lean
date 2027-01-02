/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Theory

/-!
# Definable predicates in an arbitrary membership structure

A context describes the accessible coordinates of an assignment. Named
arguments can then be used in binders and when substituting into a
predicate. Parameters are allowed, including in the empty context.
All witnesses are ordinary first-order formulas in the language of
membership. In particular the external powerset of a domain never
serves as the internal powerset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}
variable {X Y : Type u}

/-- Accessible coordinates, with repetitions allowed. -/
abbrev Context (M : MembershipModel.{u}) (X : Type u) := Nat → X → M.Domain

namespace Context

/-- Extend a context by one variable. -/
def bind (Γ : M.Context X) : M.Context (X × M.Domain)
  | 0 => Prod.snd
  | n + 1 => fun p => Γ n p.1

/-- A variable or a parameter. -/
def value (Γ : M.Context X) (x : X) : Nat ⊕ M.Domain → M.Domain
  | .inl i => Γ i x
  | .inr a => a

/-- One free variable, repeated in every coordinate. -/
def one (M : MembershipModel.{u}) : M.Context M.Domain := fun _ => id

/-- Two free variables in argument order. -/
def two (M : MembershipModel.{u}) : M.Context (M.Domain × M.Domain)
  | 0 => Prod.fst
  | _ + 1 => Prod.snd

end Context

/-- A single accessible coordinate or a constant parameter. -/
def Slot (M : MembershipModel.{u}) (Γ : M.Context X) (f : X → M.Domain) : Prop :=
  ∃ v, ∀ x, Γ.value x v = f x

/-- Definability with parameters. The assignment of each free index is
either a single variable of the context or a fixed object of the model. -/
def Form (M : MembershipModel.{u}) (Γ : M.Context X) (P : X → Prop) : Prop :=
  ∃ φ : ZFFormula, ∃ v : Nat → Nat ⊕ M.Domain,
    ∀ x, M.eval φ (Γ.value x ∘ v) ↔ P x

/-- Definability of a class in the model. -/
def ClassDef (M : MembershipModel.{u}) (P : M.Domain → Prop) : Prop :=
  M.Form (.one M) P

/-- Definability of a binary relation in the model. -/
def RelDef (M : MembershipModel.{u}) (R : M.Domain → M.Domain → Prop) : Prop :=
  M.Form (.two M) fun x => R x.1 x.2

variable {Γ : M.Context X} {Δ : M.Context Y} {f g : X → M.Domain} {P Q : X → Prop}

theorem Slot.var (i : Nat) : M.Slot Γ (Γ i) := ⟨.inl i, fun _ => rfl⟩

theorem Slot.param (a : M.Domain) : M.Slot Γ (fun _ => a) := ⟨.inr a, fun _ => rfl⟩

theorem Slot.last : M.Slot Γ.bind Prod.snd := Slot.var 0

theorem Slot.prev (hf : M.Slot Γ f) : M.Slot Γ.bind (fun p => f p.1) := by
  obtain ⟨i | a, h⟩ := hf
  · exact ⟨.inl (i + 1), fun p => h p.1⟩
  · exact ⟨.inr a, fun p => h p.1⟩

namespace Form

/-- Use a formula with an accessible assignment. -/
theorem of_eval (φ : ZFFormula) (ρ : X → Nat → M.Domain)
    (h : ∀ i, M.Slot Γ fun x => ρ x i) :
    M.Form Γ (fun x => M.eval φ (ρ x)) := by
  classical
  let v := fun i => Classical.choose (h i)
  exact ⟨φ, v, fun x => M.eval_congr fun i _ => Classical.choose_spec (h i) x⟩

theorem congr (h : M.Form Γ P) (e : ∀ x, P x ↔ Q x) : M.Form Γ Q := by
  obtain ⟨φ, v, h⟩ := h
  exact ⟨φ, v, fun x => (h x).trans (e x)⟩

theorem comp (h : M.Form Γ P) (r : Y → X)
    (hr : ∀ i, M.Slot Δ (fun y => Γ i (r y))) :
    M.Form Δ (fun y => P (r y)) := by
  obtain ⟨φ, v, h⟩ := h
  refine (of_eval φ (fun y => Γ.value (r y) ∘ v) ?_).congr fun y => h (r y)
  intro i
  simp only [Function.comp_apply]
  cases v i with
  | inl j => exact hr j
  | inr a => exact Slot.param a

theorem mem (hf : M.Slot Γ f) (hg : M.Slot Γ g) :
    M.Form Γ (fun x => M.mem (f x) (g x)) := by
  obtain ⟨v, hv⟩ := hf
  obtain ⟨w, hw⟩ := hg
  exact ⟨.mem 0 1, cons v (fun _ => w), fun x => by
    simp only [eval_mem, Function.comp_apply, cons_zero, cons_succ, hv, hw]⟩

theorem eq (hf : M.Slot Γ f) (hg : M.Slot Γ g) :
    M.Form Γ (fun x => f x = g x) := by
  obtain ⟨v, hv⟩ := hf
  obtain ⟨w, hw⟩ := hg
  exact ⟨.eq 0 1, cons v (fun _ => w), fun x => by
    simp only [eval_eq, Function.comp_apply, cons_zero, cons_succ, hv, hw]⟩

theorem not (h : M.Form Γ P) : M.Form Γ (fun x => ¬ P x) := by
  obtain ⟨φ, v, h⟩ := h
  exact ⟨.not φ, v, fun x => not_congr (h x)⟩

theorem and (h : M.Form Γ P) (k : M.Form Γ Q) : M.Form Γ (fun x => P x ∧ Q x) := by
  obtain ⟨φ, v, h⟩ := h
  obtain ⟨ψ, w, k⟩ := k
  let t := fun i : Nat => if i % 2 = 0 then v (i / 2) else w (i / 2)
  refine ⟨.and (φ.reindex (fun i => 2*i)) (ψ.reindex (fun i => 2*i+1)), t, fun x => ?_⟩
  rw [eval_and, eval_reindex, eval_reindex]
  refine and_congr (Iff.trans (M.eval_congr ?_) (h x))
    (Iff.trans (M.eval_congr ?_) (k x))
  · intro i _
    simp [t]
  · intro i _
    simp [t, show ∀ i : Nat, (2*i+1)/2 = i from by intro i; omega]

theorem imp (h : M.Form Γ P) (k : M.Form Γ Q) : M.Form Γ (fun x => P x → Q x) :=
  (h.and k.not).not.congr fun _ =>
    ⟨fun hn hp => Classical.byContradiction fun hnq => hn ⟨hp, hnq⟩,
      fun hi hc => hc.2 (hi hc.1)⟩

theorem iff (h : M.Form Γ P) (k : M.Form Γ Q) : M.Form Γ (fun x => P x ↔ Q x) :=
  ((h.imp k).and (k.imp h)).congr fun _ => ⟨fun t => ⟨t.1, t.2⟩, fun t => ⟨t.mp, t.mpr⟩⟩

theorem or (h : M.Form Γ P) (k : M.Form Γ Q) : M.Form Γ (fun x => P x ∨ Q x) :=
  (h.not.imp k).congr fun _ => Classical.or_iff_not_imp_left.symm

theorem ex {R : X → M.Domain → Prop}
    (h : M.Form Γ.bind (fun p => R p.1 p.2)) : M.Form Γ (fun x => ∃ y, R x y) := by
  obtain ⟨φ, v, h⟩ := h
  let w := fun i => Sum.map Nat.pred id (v i)
  let r := fun i => match v i with
    | .inl 0 => 0
    | _ => i + 1
  refine ⟨.ex (φ.reindex r), w, fun x => ?_⟩
  rw [eval_ex]
  refine exists_congr fun y => ?_
  rw [eval_reindex]
  refine Iff.trans (M.eval_congr ?_) (h (x, y))
  intro i _
  simp only [Function.comp_apply, w, r]
  rcases e : v i with (_ | _) | _ <;> simp [e, Context.value, Context.bind]

theorem all {R : X → M.Domain → Prop}
    (h : M.Form Γ.bind (fun p => R p.1 p.2)) : M.Form Γ (fun x => ∀ y, R x y) :=
  (ex (R := fun x y => ¬ R x y) h.not).not.congr fun _ =>
    ⟨fun hn y => Classical.byContradiction fun hc => hn ⟨y, hc⟩,
      fun ha ⟨y, hy⟩ => hy (ha y)⟩

end Form

theorem ClassDef.app {R : M.Domain → Prop} (h : M.ClassDef R) (hf : M.Slot Γ f) :
    M.Form Γ (fun x => R (f x)) :=
  Form.comp (Γ := .one M) h f (fun _ => hf)

theorem RelDef.app {R : M.Domain → M.Domain → Prop} (h : M.RelDef R)
    (hf : M.Slot Γ f) (hg : M.Slot Γ g) : M.Form Γ (fun x => R (f x) (g x)) :=
  Form.comp (Γ := .two M) (P := fun x => R x.1 x.2) h (fun x => (f x, g x))
    (fun | 0 => hf | _ + 1 => hg)

end TopologyByExample.Forcing.MembershipModel
