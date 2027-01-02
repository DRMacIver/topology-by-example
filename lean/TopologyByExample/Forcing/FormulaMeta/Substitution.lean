/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Simultaneous substitution of definable terms

A definable family of arguments can be substituted into any definable
predicate or term, independently of the number of arguments. Use
`DefTerms.cons` to prepend an argument, and `DefTerms.last` for the last
argument of a finite list. A formula uses only finitely many variables,
so no definability of the family as a function of the index is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel


variable {V : Set ZFSet.{u}}

/-- Each coordinate of a change of environment is a definable term. -/
def DefTerms (V : Set ZFSet.{u}) (f : (ℕ → ZFSet.{u}) → ℕ → ZFSet.{u}) : Prop :=
  ∀ i, DefTerm V fun ρ ↦ f ρ i

variable {f : (ℕ → ZFSet.{u}) → ℕ → ZFSet.{u}} {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}

namespace DefTerms

/-- A fixed list of ground parameters is a definable assignment. -/
theorem params {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ V) :
    DefTerms V fun _ ↦ ρ := fun i ↦ DefTerm.const (hρ i)

theorem cons (ht : DefTerm V t) (hf : DefTerms V f) :
    DefTerms V fun ρ ↦ envCons (t ρ) (f ρ) := by
  rintro (_ | i)
  · exact ht
  exact hf i

theorem last (ht : DefTerm V t) : DefTerms V fun ρ _ ↦ t ρ := fun _ ↦ ht

/-- Pass under a binder, leaving the quantified variable fixed. -/
theorem under (hf : DefTerms V f) (hne : V.Nonempty) :
    DefTerms V fun ρ ↦ envCons (ρ 0) (f (fun i ↦ ρ (i + 1))) :=
  cons ⟨fun _ h ↦ h 0, (DefinablePred.eq hne 0 1).of_iff fun _ _ ↦ Iff.rfl⟩
    (fun i ↦ (hf i).shift)

theorem realize (hf : DefTerms V f) (hne : V.Nonempty) (φ : ZFFormula) :
    DefinablePred V fun ρ ↦ Realize V φ (f ρ) := by
  induction φ generalizing f with
  | eq i j => exact Definable2.app (P := Eq) (DefinablePred.eq hne 0 1) (hf i) (hf j)
  | mem i j =>
    exact Definable2.app (P := fun x y ↦ x ∈ y) (DefinablePred.mem hne 0 1) (hf i) (hf j)
  | and _ _ h k => exact (h hf).and (k hf)
  | not _ h => exact (h hf).not
  | ex φ h =>
    exact DefinablePred.ex' (P := fun x ρ ↦ Realize V φ (envCons x (f ρ))) (h (hf.under hne))

end DefTerms

/-- Substitute definable terms for all free variables at once. -/
theorem DefinablePred.substitute {R : (ℕ → ZFSet.{u}) → Prop}
    (h : DefinablePred V R) (hf : DefTerms V f) :
    DefinablePred V fun ρ ↦ R (f ρ) := by
  obtain ⟨φ, σ, hσ, he⟩ := h
  have ht : DefTerms V fun ρ ↦ interleave (f ρ) σ := by
    intro i
    unfold interleave
    by_cases hi : i % 2 = 0
    · simp only [hi, ↓reduceIte]
      exact hf _
    simp only [hi, ↓reduceIte]
    exact .const (hσ _)
  exact (ht.realize ⟨_, hσ 0⟩ φ).of_iff fun ρ hρ ↦ (he _ fun i ↦ (hf i).mem ρ hρ).symm

/-- Composition with a definable family of arguments. -/
theorem DefTerm.substitute (ht : DefTerm V t) (hf : DefTerms V f) :
    DefTerm V fun ρ ↦ t (f ρ) := by
  have hne : V.Nonempty := by
    obtain ⟨_, _, h, _⟩ := ht.graph
    exact ⟨_, h 0⟩
  exact ⟨fun ρ hρ ↦ ht.mem _ fun i ↦ (hf i).mem ρ hρ, ht.graph.substitute (hf.under hne)⟩

end TopologyByExample.Forcing
