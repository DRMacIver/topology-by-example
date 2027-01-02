/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Parameters

/-!
# Interpreting one membership relation in another

Replacing the primitive relation by a definable predicate translates
all classes and relations, including those in the schemas. Mutually
definable relations thus yield the same definable predicates with
parameters. The underlying domain and equality are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

/-- Well-founded membership is sufficient for Foundation. -/
theorem foundation_of_wf {M : MembershipModel.{u}} (h : WellFounded M.mem) :
    M.Holds zfcFoundation := by
  intro ρ
  simp only [zfcFoundation, eval_all, eval_imp, eval_ex, eval_bex, eval_not,
    eval_mem, cons_zero, cons_succ]
  rintro a ⟨x, hx⟩
  induction x using h.induction with
  | h x ih =>
    by_cases hp : ∃ z, M.mem z a ∧ M.mem z x
    · obtain ⟨z, hz, hzx⟩ := hp
      exact ih z hzx hz
    exact ⟨x, hx, hp⟩

/-- A self-singleton refutes Foundation and passes the usual transitivity
test for ordinals. This is why the presentations of Choice are distinct. -/
theorem self_singleton {M : MembershipModel.{u}} {x : M.Domain}
    (h : ∀ y, M.mem y x ↔ y = x) :
    ¬ M.Holds zfcFoundation ∧ M.eval (isOrdinal 0) (fun _ => x) := by
  have hx := (h x).mpr rfl
  constructor
  · intro hf
    have he := hf (fun _ => x)
    rw [zfcFoundation, eval_all] at he
    specialize he x
    rw [eval_imp, eval_ex, eval_bex] at he
    obtain ⟨y, hy, hn⟩ := he ⟨x, hx⟩
    have : y = x := (h y).mp hy
    subst y
    exact hn ⟨x, hx, hx⟩
  · simp only [isOrdinal, isTransitive, subset, eval_and, eval_ball, eval_mem,
      cons_zero, cons_succ]
    constructor
    · intro y hy
      rw [(h y).mp hy]
      exact fun _ hm => hm
    · intro y hy
      rw [(h y).mp hy]
      intro z hz
      rw [(h z).mp hz]
      exact fun _ hm => hm

/-- Relabel the right side of membership only. -/
abbrev twist (M : MembershipModel.{u}) (f : M.Domain → M.Domain) : MembershipModel.{u} where
  Domain := M.Domain
  mem x y := M.mem x (f y)
  nonempty := M.nonempty

/-- Keep the domain and replace the membership relation. -/
abbrev withRelation (M : MembershipModel.{u}) (R : M.Domain → M.Domain → Prop) :
    MembershipModel.{u} where
  Domain := M.Domain
  mem := R
  nonempty := M.nonempty

variable {R : M.Domain → M.Domain → Prop} {X : Type u} {Γ : M.Context X}

theorem RelDef.eval (hr : M.RelDef R) (φ : ZFFormula) (ρ : X → Nat → M.Domain)
    (hs : ∀ i, M.Slot Γ (fun x => ρ x i)) :
    M.Form Γ (fun x => (M.withRelation R).eval φ (ρ x)) := by
  induction φ generalizing X with
  | mem i j => exact hr.app (hs i) (hs j)
  | eq i j => exact Form.eq (hs i) (hs j)
  | not φ ih => exact (ih ρ hs).not
  | and φ ψ ih ik => exact (ih ρ hs).and (ik ρ hs)
  | ex φ ih =>
    simp only [eval_ex]
    apply Form.ex
    exact ih (Γ := Γ.bind) (fun p : X × M.Domain => cons p.2 (ρ p.1)) fun
      | 0 => .last
      | i+1 => (hs i).prev

theorem Form.interpret {P : X → Prop} (hr : M.RelDef R)
    (h : (M.withRelation R).Form Γ P) : M.Form Γ P := by
  obtain ⟨φ, v, h⟩ := h
  refine (hr.eval φ (fun x => @Context.value (M.withRelation R) X Γ x ∘ v) ?_).congr h
  intro i
  refine ⟨v i, fun _ => ?_⟩
  simp only [Function.comp_apply]
  cases v i <;> rfl

theorem RelDef.interpret {P : M.Domain → M.Domain → Prop} (hr : M.RelDef R)
    (h : (M.withRelation R).RelDef P) : M.RelDef P :=
  Form.interpret (Γ := .two M) hr h

theorem ClassDef.interpret {P : M.Domain → Prop} (hr : M.RelDef R)
    (h : (M.withRelation R).ClassDef P) : M.ClassDef P :=
  Form.interpret (Γ := .one M) hr h

/-- The graph of a definable operation can be substituted in the first argument. -/
theorem RelDef.pre {f : M.Domain → M.Domain} (h : M.RelDef R)
    (hf : M.RelDef fun x y => f x = y) : M.RelDef (fun x y => R (f x) y) := by
  refine (hf.exists h).congr fun x y => ?_
  constructor
  · rintro ⟨_, rfl, hy⟩
    exact hy
  · exact fun hy => ⟨_, rfl, hy⟩

theorem RelDef.post {f : M.Domain → M.Domain} (h : M.RelDef R)
    (hf : M.RelDef fun x y => f x = y) : M.RelDef (fun x y => R x (f y)) :=
  (h.swap.pre hf).swap

end TopologyByExample.Forcing.MembershipModel
