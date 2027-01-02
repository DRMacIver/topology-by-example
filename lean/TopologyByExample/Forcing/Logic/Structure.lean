/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Deduction

/-!
# Arbitrary membership structures

A structure has a nonempty domain, genuine equality and a binary relation.
It need not be extensional, well founded, transitive or standard about the
natural numbers. An open formula holds if all assignments satisfy it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- A nonempty first-order structure in the language of set theory. -/
structure MembershipModel where
  /-- The objects of the model. -/
  Domain : Type u
  /-- The model's membership relation. -/
  mem : Domain → Domain → Prop
  /-- First-order domains are nonempty. -/
  nonempty : Nonempty Domain

namespace MembershipModel

variable (M : MembershipModel.{u})

/-- Extend an assignment by one element. -/
def cons {α : Type u} (x : α) (ρ : Nat → α) : Nat → α
  | 0 => x
  | n + 1 => ρ n

@[simp] theorem cons_zero {α : Type u} (x : α) (ρ : Nat → α) : cons x ρ 0 = x := rfl

@[simp] theorem cons_succ {α : Type u} (x : α) (ρ : Nat → α) (i : Nat) :
    cons x ρ (i + 1) = ρ i := rfl

/-- Evaluate a formula in the structure under a variable assignment. -/
def eval (M : MembershipModel.{u}) : ZFFormula → (Nat → M.Domain) → Prop
  | .mem i j, ρ => M.mem (ρ i) (ρ j)
  | .eq i j, ρ => ρ i = ρ j
  | .not φ, ρ => ¬ M.eval φ ρ
  | .and φ ψ, ρ => M.eval φ ρ ∧ M.eval ψ ρ
  | .ex φ, ρ => ∃ x, M.eval φ (cons x ρ)

/-- The formula holds under every assignment. -/
def Holds (φ : ZFFormula) : Prop := ∀ ρ, M.eval φ ρ

/-- All axioms of a theory hold. The theory can include entire schemas. -/
def Models (T : ZFFormula → Prop) : Prop := ∀ φ, T φ → M.Holds φ

/-- The complete theory of the structure, restricted to closed sentences. -/
def theory (φ : ZFFormula) : Prop := φ.IsSentence ∧ M.Holds φ

@[simp] theorem eval_mem (i j : Nat) (ρ : Nat → M.Domain) :
    M.eval (.mem i j) ρ ↔ M.mem (ρ i) (ρ j) := Iff.rfl

@[simp] theorem eval_eq (i j : Nat) (ρ : Nat → M.Domain) :
    M.eval (.eq i j) ρ ↔ ρ i = ρ j := Iff.rfl

@[simp] theorem eval_not (φ : ZFFormula) (ρ : Nat → M.Domain) :
    M.eval (.not φ) ρ ↔ ¬ M.eval φ ρ := Iff.rfl

@[simp] theorem eval_and (φ ψ : ZFFormula) (ρ : Nat → M.Domain) :
    M.eval (.and φ ψ) ρ ↔ M.eval φ ρ ∧ M.eval ψ ρ := Iff.rfl

@[simp] theorem eval_ex (φ : ZFFormula) (ρ : Nat → M.Domain) :
    M.eval (.ex φ) ρ ↔ ∃ x, M.eval φ (cons x ρ) := Iff.rfl

@[simp] theorem eval_imp (φ ψ : ZFFormula) (ρ : Nat → M.Domain) :
    M.eval (φ.imp ψ) ρ ↔ (M.eval φ ρ → M.eval ψ ρ) :=
  ⟨fun h hp => Classical.byContradiction fun hn => h ⟨hp, hn⟩,
    fun h h' => h'.2 (h h'.1)⟩

@[simp] theorem eval_iff (φ ψ : ZFFormula) (ρ : Nat → M.Domain) :
    M.eval (φ.iff ψ) ρ ↔ (M.eval φ ρ ↔ M.eval ψ ρ) := by
  simp only [ZFFormula.iff, eval_and, eval_imp]
  exact ⟨fun h => ⟨h.1, h.2⟩, fun h => ⟨h.mp, h.mpr⟩⟩

@[simp] theorem eval_or (φ ψ : ZFFormula) (ρ : Nat → M.Domain) :
    M.eval (φ.or ψ) ρ ↔ M.eval φ ρ ∨ M.eval ψ ρ :=
  ⟨fun h => Classical.or_iff_not_imp_left.mpr fun h₁ =>
    Classical.byContradiction fun h₂ => h ⟨h₁, h₂⟩,
    fun h hn => h.elim hn.1 hn.2⟩

@[simp] theorem eval_all (φ : ZFFormula) (ρ : Nat → M.Domain) :
    M.eval φ.all ρ ↔ ∀ x, M.eval φ (cons x ρ) :=
  ⟨fun h x => Classical.byContradiction fun hn => h ⟨x, hn⟩,
    fun h ⟨x, hn⟩ => hn (h x)⟩

theorem eval_ball (i : Nat) (φ : ZFFormula) (ρ : Nat → M.Domain) :
    M.eval (ball i φ) ρ ↔ ∀ x, M.mem x (ρ i) → M.eval φ (cons x ρ) :=
  ⟨fun h x hx => Classical.byContradiction fun hn => h ⟨x, hx, hn⟩,
    fun h ⟨x, hx, hn⟩ => hn (h x hx)⟩

theorem eval_bex (i : Nat) (φ : ZFFormula) (ρ : Nat → M.Domain) :
    M.eval (bex i φ) ρ ↔ ∃ x, M.mem x (ρ i) ∧ M.eval φ (cons x ρ) := Iff.rfl

/-- Renaming free variables amounts to precomposing the assignment. -/
theorem eval_reindex (φ : ZFFormula) (f : Nat → Nat) (ρ : Nat → M.Domain) :
    M.eval (φ.reindex f) ρ ↔ M.eval φ (ρ ∘ f) := by
  induction φ generalizing ρ f with
  | mem _ _ => rfl
  | eq _ _ => rfl
  | not φ ih => exact not_congr (ih f ρ)
  | and φ ψ ih ik => exact and_congr (ih f ρ) (ik f ρ)
  | ex φ ih =>
    refine exists_congr fun x => ?_
    have he : cons x ρ ∘ liftMap f = cons x (ρ ∘ f) := by
      funext n
      cases n <;> rfl
    exact (ih (liftMap f) (cons x ρ)).trans (by rw [he])

/-- Evaluation only depends on the free variables. -/
theorem eval_congr {φ : ZFFormula} {ρ σ : Nat → M.Domain}
    (h : ∀ i < φ.freeBound, ρ i = σ i) : M.eval φ ρ ↔ M.eval φ σ := by
  induction φ generalizing ρ σ with
  | mem i j | eq i j =>
    simp only [freeBound] at h
    have hi := h i (by omega)
    have hj := h j (by omega)
    simp only [eval_mem, eval_eq, hi, hj]
  | not _ ih => exact not_congr (ih h)
  | and φ ψ ih ik =>
    simp only [freeBound] at h
    exact and_congr (ih fun i hi => h i (by omega)) (ik fun i hi => h i (by omega))
  | ex φ ih =>
    simp only [freeBound] at h
    refine exists_congr fun x => ih fun i hi => ?_
    cases i with
    | zero => rfl
    | succ i => exact h i (by omega)

theorem holds_iff {φ : ZFFormula} (hs : φ.IsSentence) (ρ : Nat → M.Domain) :
    M.Holds φ ↔ M.eval φ ρ :=
  ⟨fun h => h ρ, fun h _ => (M.eval_congr fun _ hi =>
    (Nat.not_lt_zero _ (hs ▸ hi)).elim).mp h⟩

theorem holds_not {φ : ZFFormula} (hs : φ.IsSentence) : M.Holds (.not φ) ↔ ¬ M.Holds φ := by
  obtain ⟨x⟩ := M.nonempty
  exact (M.holds_iff (φ := .not φ) hs (fun _ => x)).trans
    (not_congr (M.holds_iff hs _).symm)

theorem holds_and (φ ψ : ZFFormula) : M.Holds (.and φ ψ) ↔ M.Holds φ ∧ M.Holds ψ :=
  ⟨fun h => ⟨fun ρ => (h ρ).1, fun ρ => (h ρ).2⟩, fun h ρ => ⟨h.1 ρ, h.2 ρ⟩⟩

end MembershipModel

end TopologyByExample.Forcing
