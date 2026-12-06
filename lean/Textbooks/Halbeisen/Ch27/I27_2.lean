/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen 27.2: the rank of a node above the stem is never infinite

For an open dense set `D` of Laver conditions, every Laver condition `p`, and every node `t` of `p` that
extends the stem of `p`, the rank `rk^p_D(t)` is an ordinal rather than `∞`. The Lean statement takes
`D` open dense as the hypothesis `IsOpenDense D`, which the book's wording carries, and restricts the
node `t` to lie in `p` and to extend `p.stem`, since the rank is only meaningful on the nodes of `p`.
The value `∞` is the top element `⊤` of `WithTop Ordinal.{0}`. The book's proof is by contradiction,
pruning `p` to a condition on which the rank stays infinite and using density of `D` to reach a
contradiction at the stem of the extension; it is omitted here.

This item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 27.2. For every open dense set `D` of Laver conditions, every Laver condition `p`, and every
node `t` of `p` extending the stem of `p`, the rank `laverRank p D t` is not `∞`. -/
theorem laverRank_ne_top_of_stem_le (D : Set LaverCondition) (hD : IsOpenDense D)
    (p : LaverCondition) (t : List ℕ) (ht : t ∈ p) (hst : InitSeg p.stem t) :
    laverRank p D t ≠ ⊤ := by
  sorry

end Halbeisen
