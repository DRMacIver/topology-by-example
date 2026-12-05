/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.n_star_paths: paths in complete graphs and n*

The item asserts that n* is a count of simple routes between two vertices of a complete graph with
n + 2 vertices, where the route may not revisit a vertex. The Lean statement reads "path" as a walk with
no repeated vertex (Mathlib's `SimpleGraph.Walk.IsPath`), and quantifies over every ordered pair of
distinct endpoints, which is the reading the item's wording admits; the count is the same for every such
pair. The graph is Mathlib's `SimpleGraph.completeGraph` on `Fin (n + 2)`, and the count is stated as a
cardinal via `Cardinal.mk`, with `nStar` the glossary's value of n*. The Chapter 5 glossary has no graph
notion, so Mathlib's `SimpleGraph` is used directly.

Not formalized: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 5.S.n_star_paths. For `n ∈ ω`, and any two distinct vertices `a` and `b` of the complete
graph on `n + 2` vertices, the number of paths (walks with no repeated vertex) from `a` to `b` is `n*`. -/
theorem completeGraph_card_isPath_walk_eq_nStar (n : ℕ) (a b : Fin (n + 2)) (hab : a ≠ b) :
    Cardinal.mk {p : (SimpleGraph.completeGraph (Fin (n + 2))).Walk a b // p.IsPath} =
      (nStar n : Cardinal.{0}) := by
  sorry

end Halbeisen
