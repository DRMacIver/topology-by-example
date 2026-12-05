/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.S.x_in_dom_dense: the finite partial functions defined at a point are dense

Item 14.S.x_in_dom_dense is an unnumbered example in the main text of Chapter 14. It says that, in the poset of
finite partial functions `Fn(I, J)` ordered by inclusion, the set of conditions whose domain contains a fixed
point `x ∈ I` is dense. The Lean poset is `FnPoset I J` with the order from the Chapter 14 glossary, which is the
book's order (`FnPoset.le_iff_dom_subset_and_restrict` states the two clauses). Density is Mathlib's `IsCofinal`.

Degenerate-case hypothesis: the book ignores the case where `J` is empty. Then the only condition is the empty
function, which is defined at no point, so the set is empty while the poset is not, and the claim fails. The
statement therefore assumes that `J` is nonempty. The openness half of the example is a separate item.

Nothing else is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u v

/-- Halbeisen 14.S.x_in_dom_dense. For a fixed point `x` of `I`, when `J` is nonempty, the finite partial
functions from `I` to `J` whose domain contains `x` are dense in the forcing poset `Fn(I, J)`. -/
theorem fnPoset_mem_dom_isCofinal {I : Type u} {J : Type v} (hJ : Nonempty J) (x : I) :
    IsCofinal {p : FnPoset I J | x ∈ p.dom} := by
  sorry

end Halbeisen
