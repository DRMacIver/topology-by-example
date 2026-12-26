/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Logic

/-!
# Substituting terms into a uniform formula

A uniform tuple can change every free variable at once. Passing below
a quantifier shifts all the old terms and keeps the new variable. This
gives the substitution rule for relations of any arity, including
relations whose interpretation depends on the current universe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel


open TreePoset CaptureFormula

variable {f : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ℕ → ZFSet.{u}}
  {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- An environment of uniform terms. -/
def CaptureFormula.Terms
    (f : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ℕ → ZFSet.{u}) : Prop :=
  ∀ i, Term fun V _ ρ ↦ f V ρ i

namespace CaptureFormula.Terms

theorem cons (ht : Term t) (hf : Terms f) :
    Terms fun V _ ρ ↦ envCons (t V ρ) (f V ρ) := by
  rintro (_ | i)
  · exact ht
  exact hf i

theorem last (ht : Term t) : Terms fun V _ ρ _ ↦ t V ρ := fun _ ↦ ht

theorem under (hf : Terms f) :
    Terms fun V _ ρ ↦ envCons (ρ 0) (f V (fun i ↦ ρ (i + 1))) :=
  cons (.var 0) (fun i ↦ (hf i).shift)

theorem realize (hf : Terms f) (φ : ZFFormula) :
    Uniform fun V _ ρ ↦ Realize V φ (f V ρ) := by
  induction φ generalizing f with
  | eq i j => exact CaptureFormula.eq (hf i) (hf j)
  | mem i j => exact CaptureFormula.mem (hf i) (hf j)
  | and _ _ h k => exact (h hf).and (k hf)
  | not _ h => exact (h hf).not
  | ex φ h =>
    exact CaptureFormula.ex (A := fun V _ x ρ ↦ Realize V φ (envCons x (f V ρ))) (h hf.under)

end CaptureFormula.Terms

/-- Apply one uniformly defined relation to an arbitrary family of terms. -/
theorem TreePoset.Uniform.substitute
    {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (h : Uniform P) (hf : Terms f) : Uniform fun V _ ρ ↦ P V (f V ρ) := by
  obtain ⟨φ, he⟩ := h
  exact (hf.realize φ).of_iff fun V _ ρ hρ ↦ he V _ fun i ↦ (hf i).mem V ρ hρ

/-- Composition of a term with a uniform family of arguments. -/
theorem CaptureFormula.Term.substitute (ht : Term t) (hf : Terms f) :
    Term fun V _ ρ ↦ t V (f V ρ) :=
  ⟨fun V _ ρ hρ ↦ ht.mem V _ fun i ↦ (hf i).mem V ρ hρ, ht.graph.substitute hf.under⟩

end TopologyByExample.Forcing
