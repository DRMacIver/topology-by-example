/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# A complex of cochains on pairs of simplices

Over the field of two elements the usual differential on the tensor product
anticommutes with the sum of the identity and the transposition. We use their sum
and keep track of upper bounds on the total degree of cochains.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate

/-- The coefficient field. -/
abbrev F := ZMod 2

/-- A mod-two chain complex given by homogeneous free generators. -/
structure Complex (I : Type) where
  /-- Dimension of each generator. -/
  deg : I → ℕ
  /-- Boundary of each generator. -/
  bd : I → (I →₀ F)
  /-- Boundaries lower degree by one. -/
  lower : ∀ i j, bd i j ≠ 0 → deg j + 1 = deg i
  /-- The second boundary vanishes. -/
  sq : ∀ i, Finsupp.linearCombination F bd (bd i) = 0

namespace Complex

variable {I : Type} (C : Complex I)

/-- A patch contains the boundaries of all its generators. -/
def Closed (s : Set I) : Prop := ∀ i ∈ s, ∀ j, C.bd i j ≠ 0 → j ∈ s

/-- Ordinary coboundary. -/
def d (f : I → F) (i : I) : F := Finsupp.linearCombination F f (C.bd i)

/-- Coboundary on pairs, with the additional transposition terms. -/
def delta (K : I → I → F) (i j : I) : F :=
  C.d (fun x ↦ K x j) i + C.d (K i) j + K i j + K j i

/-- Injectivity of the external square on bounded cohomology classes for finite
families of patches of the specified kind. -/
def Detects (Good : Set I → Prop) : Prop :=
  ∀ (Q : Finset (Set I)), (∀ s ∈ Q, Good s) →
    ∀ (f : I → F) (K : I → I → F) (q : ℕ), (∀ i, q < C.deg i → f i = 0) →
      (∀ s ∈ Q, ∀ i ∈ s, C.d f i = 0) →
      (∀ s ∈ Q, ∀ i ∈ s, ∀ j ∈ s, f i * f j = C.delta K i j) →
      ∃ t : I → F, ∀ s ∈ Q, ∀ i ∈ s, f i = C.d t i

/-- Every bounded cocycle on a family of squares is a square up to a coboundary,
with a uniform allowance for the increase in filtration. -/
def Splits (Q : Finset (Set I)) (b : ℕ) : Prop :=
  ∀ (Φ : I → I → F) (q : ℕ), (∀ i j, q < C.deg i + C.deg j → Φ i j = 0) →
    (∀ s ∈ Q, ∀ i ∈ s, ∀ j ∈ s, C.delta Φ i j = 0) →
    ∃ (f : I → F) (K : I → I → F),
      (∀ i, q + b < 2 * C.deg i → f i = 0) ∧
      (∀ i j, q + b < C.deg i + C.deg j → K i j = 0) ∧
      (∀ s ∈ Q, ∀ i ∈ s, C.d f i = 0) ∧
      (∀ s ∈ Q, ∀ i ∈ s, ∀ j ∈ s, Φ i j = f i * f j + C.delta K i j)

end Complex

end TopologyByExample.OpenProblems.Schauder.Tate
