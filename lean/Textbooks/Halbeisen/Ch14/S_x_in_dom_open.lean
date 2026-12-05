/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.S.x_in_dom_open: the sets of finite partial functions whose domain contains a point are open

Item 14.S.x_in_dom_open is an unnumbered example in the main text of Chapter 14. It says that, in the poset of
finite partial functions `Fn(I, J)` ordered by inclusion, the set of conditions whose domain contains a fixed
point `x ∈ I` is open. The Lean poset is `FnPoset I J` with the order from the Chapter 14 glossary, which is the
book's order (`FnPoset.le_iff_dom_subset_and_restrict` states the two clauses). Openness is Mathlib's
`IsUpperSet`, the upward closure of the forcing order. The statement is for arbitrary sets `I` and `J`, so it is
universe-polymorphic. Nothing is deferred and no hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u v

/-- Halbeisen 14.S.x_in_dom_open. For a fixed point `x` of `I`, the finite partial functions from `I` to `J`
whose domain contains `x` form an open subset of the forcing poset `Fn(I, J)`. -/
theorem fnPoset_mem_dom_isUpperSet {I : Type u} {J : Type v} (x : I) :
    IsUpperSet {p : FnPoset I J | x ∈ p.dom} := by
  intro p q hpq hp
  exact ((FnPoset.le_iff_dom_subset_and_restrict p q).1 hpq).1 hp

end Halbeisen
