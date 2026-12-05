/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.3: convex polygons in general position

For every positive `n` there is a number `N` such that any `N` points of the plane, no three collinear,
contain `n` points in convex position. The number `N` is a natural number, the points are elements of
`EuclideanSpace ℝ (Fin 2)` forming a finite set `P` with `P.ncard = N`, and "no three collinear" and
"the vertices of a convex polygon" are the glossary notions `NoThreeCollinear` and `IsConvexPolygonVertices`.
The book's proof applies the finite Ramsey theorem (Corollary 4.2) to the orientation of triples; that
proof is not formalized here, and the statement is not yet proved in this formalization.

No parts of the item are deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 4.3. For every positive integer `n` there is `N` such that every set of `N` points in the
Euclidean plane with no three collinear contains `n` points forming the vertices of a convex `n`-gon. -/
theorem exists_convex_polygon_of_no_three_collinear (n : ℕ) (hn : 0 < n) :
    ∃ N : ℕ, ∀ P : Set (EuclideanSpace ℝ (Fin 2)), P.Finite → P.ncard = N → NoThreeCollinear P →
      ∃ Q ⊆ P, Q.ncard = n ∧ IsConvexPolygonVertices Q := by
  sorry

end Halbeisen
