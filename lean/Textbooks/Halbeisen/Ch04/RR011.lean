/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen, Related Result 11: applications of Ramsey theory to Banach spaces

The item mentions several applications and states two of them as claims about Banach spaces. The first is the
Brunel–Sucheston theorem on infinite subsequences of normalised basic sequences, recorded for real scalars because
the scalars in the book's statement range over the interval from -1 to 1. The second is Gowers's Dichotomy Theorem,
recorded for real or complex scalars because the book does not fix the scalar field; a subspace in it is an
infinite dimensional closed linear subspace, and the ambient space is assumed infinite dimensional. The notions of basic sequence, unconditional basis, decomposable subspace and hereditary
indecomposability are not in the glossary and are defined locally below, in the form the book's claims need. The
book's parenthetical gloss of hereditary indecomposability is read in its standard form, in which the two pieces of
a decomposition are infinite dimensional. The remaining material (spreading models, the Block Ramsey Theorem, and the
literature pointers) is not stated here. Each claim is a proposition without proof.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 11 (local notion). A sequence in a normed space is a basic sequence when its terms are nonzero and there is a uniform constant
bounding every finite partial sum of an expansion by a constant times any later partial sum of the same expansion. -/
def IsBasicSeq {𝕜 X : Type*} [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X] (x : ℕ → X) : Prop :=
  (∀ n, x n ≠ 0) ∧
    ∃ K : ℝ, ∀ (m n : ℕ) (a : ℕ → 𝕜), m ≤ n →
      ‖∑ k ∈ Finset.range m, a k • x k‖ ≤ K * ‖∑ k ∈ Finset.range n, a k • x k‖

-- LOCAL DEF
/-- Halbeisen, Related Result 11 (local notion). A closed linear subspace `Y` has an unconditional basis when there is a basic sequence of vectors of `Y` whose
closed linear span is `Y`, and whose expansions are unconditionally convergent in the sense that changing the signs
of the coefficients changes the norm of each finite partial sum by at most a fixed factor. -/
def HasUnconditionalBasis {𝕜 X : Type*} [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X]
    (Y : Submodule 𝕜 X) : Prop :=
  ∃ e : ℕ → X, (∀ n, e n ∈ Y) ∧ IsBasicSeq (𝕜 := 𝕜) e ∧
    (Submodule.span 𝕜 (Set.range e)).topologicalClosure = Y ∧
    ∃ C : ℝ, ∀ (m : ℕ) (a s : ℕ → 𝕜), (∀ k, s k = 1 ∨ s k = -1) →
      ‖∑ k ∈ Finset.range m, s k • a k • e k‖ ≤ C * ‖∑ k ∈ Finset.range m, a k • e k‖

-- LOCAL DEF
/-- Halbeisen, Related Result 11 (local notion). A subspace `Z` of a normed space is decomposable when it is the algebraic direct sum of two closed subspaces,
each of which is infinite dimensional. -/
def IsDecomposableSubspace {𝕜 X : Type*} [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X]
    (Z : Submodule 𝕜 X) : Prop :=
  ∃ W V : Submodule 𝕜 X, IsClosed (W : Set X) ∧ IsClosed (V : Set X) ∧ W ≤ Z ∧ V ≤ Z ∧ W ⊔ V = Z ∧
    Disjoint W V ∧ ¬ FiniteDimensional 𝕜 W ∧ ¬ FiniteDimensional 𝕜 V

-- LOCAL DEF
/-- Halbeisen, Related Result 11 (local notion). A closed subspace `Y` is hereditarily indecomposable when no closed subspace of `Y` is decomposable. -/
def IsHereditarilyIndecomposable {𝕜 X : Type*} [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X]
    (Y : Submodule 𝕜 X) : Prop :=
  ∀ Z : Submodule 𝕜 X, IsClosed (Z : Set X) → Z ≤ Y → ¬ IsDecomposableSubspace Z

/-- Halbeisen, Related Result 11, the Brunel–Sucheston theorem for real scalars. Let `x` be an infinite normalised
basic sequence in a real Banach space and let `ε` be a non-increasing sequence of positive reals tending to zero.
Then there is an infinite subsequence `y` of `x` with the following property: for every positive `n`, every
scalars `a_1, …, a_n` in the interval from -1 to 1, and all index tuples of length `n` in which each tuple's
first index is at least `n` when positions are counted from one, the difference between the norms of the two
corresponding combinations of `y` is below `ε n` in absolute value. Lean counts positions from zero, so the first position of
each tuple is `i 0 + 1` and the condition reads `n ≤ i 0 + 1`. The index tuples are the strictly increasing
tuples `i` and `j` of length `n`. The book names its tuples from `i_0` but its sums and sequences count from one;
the one-based reading is the one taken here, and the owner should confirm it. -/
def RelatedResult.brunel_sucheston_subsequence : Prop :=
  ∀ (X : Type u) [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X] (x : ℕ → X) (ε : ℕ → ℝ),
    IsBasicSeq (𝕜 := ℝ) x → (∀ n, ‖x n‖ = 1) → (∀ n, 0 < ε n) → Antitone ε →
    Filter.Tendsto ε Filter.atTop (nhds 0) →
    ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ n : ℕ, 0 < n → ∀ a : Fin n → ℝ, (∀ k, a k ∈ Set.Icc (-1 : ℝ) 1) →
        ∀ i j : Fin n → ℕ, StrictMono i → StrictMono j →
          (∀ hn : 0 < n, n ≤ i ⟨0, hn⟩ + 1) → (∀ hn : 0 < n, n ≤ j ⟨0, hn⟩ + 1) →
            |‖∑ k, a k • x (φ (i k))‖ - ‖∑ k, a k • x (φ (j k))‖| < ε n

/-- Halbeisen, Related Result 11, Gowers's Dichotomy Theorem. Let `X` be a real or complex Banach space of
infinite dimension. Then some closed subspace `Y` of `X`, itself of infinite dimension, admits an unconditional
basis or is hereditarily indecomposable (or both). As usual in Banach space theory, a subspace here is an infinite dimensional closed
linear subspace; without this the zero subspace would witness the claim trivially. The book does not say that the
space is infinite dimensional; we assume it, since a finite dimensional space has no such subspace. -/
def RelatedResult.gowers_dichotomy : Prop :=
  ∀ (𝕜 : Type) [RCLike 𝕜] (X : Type u) [NormedAddCommGroup X] [NormedSpace 𝕜 X] [CompleteSpace X],
    ¬ FiniteDimensional 𝕜 X →
    ∃ Y : Submodule 𝕜 X, IsClosed (Y : Set X) ∧ ¬ FiniteDimensional 𝕜 Y ∧
      (HasUnconditionalBasis Y ∨ IsHereditarilyIndecomposable Y)

end Halbeisen
