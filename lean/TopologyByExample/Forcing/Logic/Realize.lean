/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.ZFC.Basic
public import TopologyByExample.Forcing.Logic.Formula

/-!
# Satisfaction in a class

Truth of a formula in a class `M` of sets under an assignment (`Realize`) and of a sentence
(`Satisfies`), with a simp lemma for every connective. Truth only depends on the values of the free
variables and is compatible with renaming. In a transitive class bounded quantifiers range over the
elements of the bound.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The four-parameter assignment was collected here by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Prepend a value `x` to a variable assignment `ρ : ℕ → ZFSet.{u}` at de Bruijn index `0`,
shifting existing indices up by `1`. -/
def envCons (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => x
  | n + 1 => ρ n

@[simp]
theorem envCons_zero (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : envCons x ρ 0 = x := rfl

@[simp]
theorem envCons_succ (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (n : ℕ) :
    envCons x ρ (n + 1) = ρ n := rfl

theorem envCons_comp_liftMap (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (f : ℕ → ℕ) :
    envCons x ρ ∘ liftMap f = envCons x (ρ ∘ f) := by
  funext n
  cases n <;> rfl

/-- Assign four parameters to variables, repeating the last one at all higher indices. -/
def env4 (a b c d : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons a (envCons b (envCons c fun _ ↦ d))

theorem env4_mem {V : Set ZFSet.{u}} {a b c d : ZFSet.{u}}
    (ha : a ∈ V) (hb : b ∈ V) (hc : c ∈ V) (hd : d ∈ V) : ∀ i, env4 a b c d i ∈ V
  | 0 => ha
  | 1 => hb
  | 2 => hc
  | _ + 3 => hd

/-- Convert a list of sets into a total assignment, padding unused indices with `∅`. -/
def envOfList (l : List ZFSet.{u}) : ℕ → ZFSet.{u} :=
  fun i => l.getD i ∅

@[simp]
theorem envOfList_cons (x : ZFSet.{u}) (l : List ZFSet.{u}) :
    envOfList (x :: l) = envCons x (envOfList l) := by
  funext n
  cases n <;> rfl

/-- Tarski satisfaction of a `ZFFormula` in a class `M : Set ZFSet.{u}` under assignment `ρ`. -/
def Realize (M : Set ZFSet.{u}) : ZFFormula → (ℕ → ZFSet.{u}) → Prop
  | .mem i j, ρ => ρ i ∈ ρ j
  | .eq i j, ρ => ρ i = ρ j
  | .not φ, ρ => ¬ Realize M φ ρ
  | .and φ ψ, ρ => Realize M φ ρ ∧ Realize M ψ ρ
  | .ex φ, ρ => ∃ x ∈ M, Realize M φ (envCons x ρ)

/-- Satisfaction of a sentence (or formula with empty assignment) in `M`. -/
def Satisfies (M : Set ZFSet.{u}) (φ : ZFFormula) : Prop :=
  Realize M φ (fun _ => ∅)

@[simp]
theorem realize_mem (M : Set ZFSet.{u}) (i j : ℕ) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.mem i j) ρ ↔ ρ i ∈ ρ j := Iff.rfl

@[simp]
theorem realize_eq (M : Set ZFSet.{u}) (i j : ℕ) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.eq i j) ρ ↔ ρ i = ρ j := Iff.rfl

@[simp]
theorem realize_not (M : Set ZFSet.{u}) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.not φ) ρ ↔ ¬ Realize M φ ρ := Iff.rfl

@[simp]
theorem realize_and (M : Set ZFSet.{u}) (φ ψ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.and φ ψ) ρ ↔ Realize M φ ρ ∧ Realize M ψ ρ := Iff.rfl

@[simp]
theorem realize_ex (M : Set ZFSet.{u}) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.ex φ) ρ ↔ ∃ x ∈ M, Realize M φ (envCons x ρ) := Iff.rfl

theorem realize_top (M : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) :
    Realize M top ρ := rfl

theorem realize_bot (M : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) :
    ¬ Realize M bot ρ := fun h => h rfl

@[simp]
theorem realize_or (M : Set ZFSet.{u}) (φ ψ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.or ψ) ρ ↔ Realize M φ ρ ∨ Realize M ψ ρ := by
  simp only [ZFFormula.or, realize_not, realize_and]
  tauto

@[simp]
theorem realize_imp (M : Set ZFSet.{u}) (φ ψ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.imp ψ) ρ ↔ (Realize M φ ρ → Realize M ψ ρ) := by
  simp only [ZFFormula.imp, realize_not, realize_and]
  tauto

@[simp]
theorem realize_iff (M : Set ZFSet.{u}) (φ ψ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.iff ψ) ρ ↔ (Realize M φ ρ ↔ Realize M ψ ρ) := by
  simp only [ZFFormula.iff, realize_and, realize_imp]
  tauto

@[simp]
theorem realize_all (M : Set ZFSet.{u}) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M φ.all ρ ↔ ∀ x ∈ M, Realize M φ (envCons x ρ) := by
  simp only [ZFFormula.all, realize_not, realize_ex, not_exists, not_and, not_not]

theorem realize_bex (M : Set ZFSet.{u}) (k : ℕ) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (bex k φ) ρ ↔ ∃ x ∈ M, x ∈ ρ k ∧ Realize M φ (envCons x ρ) := by
  simp [bex]

theorem realize_ball (M : Set ZFSet.{u}) (k : ℕ) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (ball k φ) ρ ↔ ∀ x ∈ M, x ∈ ρ k → Realize M φ (envCons x ρ) := by
  simp [ball, bex]

/-- Reindexing a formula corresponds to precomposing the assignment. -/
@[simp]
theorem realize_reindex (M : Set ZFSet.{u}) (f : ℕ → ℕ) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.reindex f) ρ ↔ Realize M φ (ρ ∘ f) := by
  induction φ generalizing f ρ with
  | mem i j => rfl
  | eq i j => rfl
  | not φ ih => simp [reindex, ih]
  | and φ ψ ih₁ ih₂ => simp [reindex, ih₁, ih₂]
  | ex φ ih =>
    simp only [reindex, realize_ex]
    refine exists_congr fun x => and_congr_right fun _ => ?_
    rw [ih, envCons_comp_liftMap]

/-- Satisfaction depends only on the assignment at free variables strictly below `φ.freeBound`. -/
theorem realize_congr {M : Set ZFSet.{u}} {φ : ZFFormula} {ρ₁ ρ₂ : ℕ → ZFSet.{u}}
    (h : ∀ i < φ.freeBound, ρ₁ i = ρ₂ i) :
    Realize M φ ρ₁ ↔ Realize M φ ρ₂ := by
  induction φ generalizing ρ₁ ρ₂ with
  | mem i j =>
    have hi := h i (lt_of_lt_of_le (Nat.lt_succ_self i) (le_max_left _ _))
    have hj := h j (lt_of_lt_of_le (Nat.lt_succ_self j) (le_max_right _ _))
    simp [hi, hj]
  | eq i j =>
    have hi := h i (lt_of_lt_of_le (Nat.lt_succ_self i) (le_max_left _ _))
    have hj := h j (lt_of_lt_of_le (Nat.lt_succ_self j) (le_max_right _ _))
    simp [hi, hj]
  | not φ ih =>
    exact not_congr (ih h)
  | and φ ψ ih₁ ih₂ =>
    refine and_congr ?_ ?_
    · exact ih₁ fun i hi => h i (lt_of_lt_of_le hi (le_max_left _ _))
    · exact ih₂ fun i hi => h i (lt_of_lt_of_le hi (le_max_right _ _))
  | ex φ ih =>
    refine exists_congr fun x => and_congr_right fun _ => ih fun i hi => ?_
    cases i with
    | zero => rfl
    | succ i =>
      exact h i (Nat.lt_sub_of_add_lt hi)

/-- A sentence has the same truth value under every assignment. -/
theorem realize_of_isSentence {M : Set ZFSet.{u}} {φ : ZFFormula} (hφ : φ.IsSentence)
    (ρ : ℕ → ZFSet.{u}) : Realize M φ ρ ↔ Satisfies M φ :=
  realize_congr fun _ hi => (Nat.not_lt_zero _ (hφ ▸ hi)).elim

/-- A class `M : Set ZFSet.{u}` is transitive if every element of an element of `M` lies in `M`. -/
def IsTransitiveClass (M : Set ZFSet.{u}) : Prop :=
  ∀ ⦃x y : ZFSet.{u}⦄, x ∈ M → y ∈ x → y ∈ M

theorem realize_bex_of_transitive {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {k : ℕ} {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hk : ρ k ∈ M) :
    Realize M (bex k φ) ρ ↔ ∃ x ∈ ρ k, Realize M φ (envCons x ρ) := by
  rw [realize_bex]
  exact ⟨fun ⟨x, _, hx, hφ⟩ => ⟨x, hx, hφ⟩, fun ⟨x, hx, hφ⟩ => ⟨x, hM hk hx, hx, hφ⟩⟩

end TopologyByExample.Forcing
