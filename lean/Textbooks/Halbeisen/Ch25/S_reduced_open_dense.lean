/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch25

/-!
# Halbeisen 25.S.reduced_open_dense: the reduced Miller conditions are dense

The reduced Miller conditions are the superperfect trees in which every node has either exactly one or
infinitely many immediate successors. The glossary's `Halbeisen.reducedMillerConditions` is this set,
viewed inside Miller forcing, where a stronger condition is a smaller tree.

The book calls this set open dense. Only density is stated here: the set is not upward closed in the
forcing order (the full tree is reduced, while its subtree of sequences beginning with 0 or 1 is a stronger
Miller condition whose root has exactly two immediate successors), and the book's construction of a reduced
subtree proves density only. The book's statement says "open dense"; we state "dense" (logged as an erratum).

Not formalized: the book's remark that, without loss of generality, the Miller conditions may be taken to be
the reduced ones (class DEFERRED_META). It is a claim that the two forcing notions have equivalent generic
extensions, not a claim about the set itself.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 25.S.reduced_open_dense. Every Miller condition is extended, in the forcing order, by a reduced
Miller condition: each superperfect tree contains a reduced superperfect subtree. -/
theorem reducedMillerConditions_isCofinal : IsCofinal reducedMillerConditions := by
  sorry

end Halbeisen
