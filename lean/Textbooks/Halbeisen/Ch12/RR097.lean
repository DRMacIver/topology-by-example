/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen, Related Result 97: the Halpern–Läuchli Theorem

Related Result 97 of Chapter 12 states the full Halpern–Läuchli Theorem, a dichotomy for a subset of a
finite product of finitely branching trees without leaves. The statement is a claim about the glossary
notions `IsFinitelyBranchingTree`, `IsLeaf`, `productOfTrees`, `IsHKMatrix` and `IsHKDense`, and is kept
as an unproved `def` in the `RelatedResult` namespace, since the item is not proved here.

Two points of translation. First, the book does not say that each tree is non-empty; for an empty tree
the theorem fails (both alternatives are false when some factor is empty and `d ≥ 1`), so the statement
adds the hypothesis that each tree has an element (degenerate case, flagged). Second, the glossary
notion `IsLeaf` does not itself require the tree to be a tree; the finitely-branching-tree hypothesis
supplies that. The informal weak form of the theorem and the generalisations due to Laver and to
Shelah are literature pointers and are not stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 97. The Halpern–Läuchli Theorem: for a finite family of finitely branching
trees of finite sequences of naturals, each non-empty and without leaves, and for any subset `Q` of their
product, either `Q` contains a `(0, k)`-matrix for every `k`, or there is a height `h` such that for every
`k` the complement of `Q` in the product contains an `(h, k)`-matrix. The non-emptiness of each tree is an
added degenerate-case hypothesis (see the module docstring). -/
def RelatedResult.halpern_lauchli_theorem : Prop :=
  ∀ (d : ℕ) (T : Fin d → Set (List ℕ)),
    (∀ i, (T i).Nonempty) →
    (∀ i, IsFinitelyBranchingTree (T i)) →
    (∀ i, ∀ s : List ℕ, ¬ IsLeaf (T i) s) →
    ∀ Q : Set (Fin d → List ℕ), Q ⊆ productOfTrees T →
      (∀ k : ℕ, ∃ A : Fin d → Set (List ℕ), IsHKMatrix T A 0 k ∧ productOfTrees A ⊆ Q) ∨
      (∃ h : ℕ, ∀ k : ℕ, ∃ A : Fin d → Set (List ℕ), IsHKMatrix T A h k ∧
        productOfTrees A ⊆ productOfTrees T \ Q)

end Halbeisen
