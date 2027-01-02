/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Arithmetic.Choice
public import TopologyByExample.Axioms.CichonDiagram

/-!
# Domination and localisation inside a family of reals

After a bounding extension the old functions may still dominate.
Small families of old functions may even be captured by old
slaloms, without a corresponding assertion for all functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OldReals

open PartitionTight TransitiveModel Cardinal Filter

/-- The family contains graphs of a dominating family and of slaloms
localising each of its subfamilies of size at most the first uncountable
cardinal. Graphs are coded by the pairing function. -/
structure Basis (D : Set (Set ℕ)) : Prop where
  /-- Allow arithmetic definitions with parameters in the family. -/
  closed : ArithClosed D
  /-- Domination by old functions. -/
  dominates : ∀ g : ℕ → ℕ, ∃ f : ℕ → ℕ, Ar D (fun p : ℕ × ℕ ↦ f p.1 = p.2) ∧
    ∀ᶠ n in atTop, g n ≤ f n
  /-- Capture by an old slalom. -/
  localizes : ∀ A : Set (ℕ → ℕ), #A ≤ ℵ₁ → (∀ f ∈ A, Ar D (fun p : ℕ × ℕ ↦ f p.1 = p.2)) →
    ∃ S : ℕ → Finset ℕ, Ar D (fun p : ℕ × ℕ ↦ p.2 ∈ S p.1) ∧
      (∀ n, (S n).card ≤ n + 1) ∧ ∀ f ∈ A, ∀ᶠ n in atTop, f n ∈ S n

/-- One slalom in a transitive model. -/
def LocalizesIn (V : Set ZFSet.{u}) (A T : ZFSet.{u}) : Prop :=
  T ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
  (∀ n ∈ ZFSet.omega, ∃ s ∈ V, s ⊆ ZFSet.omega ∧ HasInjectionIn V s (insert n n) ∧
    ∀ k ∈ ZFSet.omega, ZFSet.pair n k ∈ T ↔ k ∈ s) ∧
  ∀ f ∈ A, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n → ZFSet.pair n (apply f n) ∈ T

end TopologyByExample.Forcing.OldReals
