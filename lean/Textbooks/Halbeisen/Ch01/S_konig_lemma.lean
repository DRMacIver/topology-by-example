/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.konig_lemma: König's Lemma

This item states König's Lemma: an infinite rooted tree in which every vertex has only finitely many
neighbours has a branch from its root that is infinite. The tree is a `Halbeisen.RootedTree` on a vertex
type `V`, "infinite" is Mathlib's `Infinite V`, and "finitely branching" is `RootedTree.IsFinitelyBranching`.
The branch is `Halbeisen.IsInfiniteBranch`, a sequence of vertices starting at the root whose consecutive
vertices are adjacent and in which no edge occurs twice. The vertex type is arbitrary, so the statement is
universe-polymorphic.

The proof is not formalized here (proofs follow in a later stage). The item's discussion of the naive
construction of the branch, and of the infinite pigeonhole principle and the choice principle needed for
it, is commentary and is not a separate claim, so nothing from it is stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 1.S.konig_lemma. If the vertex type of a rooted tree is infinite and every vertex has
finitely many neighbours, then some infinite branch of the tree starts at the root. -/
theorem konig_lemma {V : Type u} [Infinite V] (T : RootedTree V)
    (hT : T.IsFinitelyBranching) :
    ∃ b : ℕ → V, IsInfiniteBranch T.graph T.root b := by
  sorry

end Halbeisen
