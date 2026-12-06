/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 18.S.support_monotone: the support is monotone along the order

This item remarks that, for conditions `p` and `q` of a product of forcing notions, `p ≤ q` (with `q`
the stronger condition) forces the support of `p` into the support of `q`. The Lean statement uses
`Halbeisen.supportOf` for the support and the pointwise order of the product, and it has one extra
hypothesis: in each factor the smallest condition is the only condition lying below it. This hypothesis
is not in the book. Where the order is antisymmetric it holds automatically, because the smallest condition is below every
condition. For a bare preorder the remark fails: take a factor with two distinct conditions that each lie
below the other, so one of them is below the smallest condition without equalling it; then a product
condition using that element has its support outside the support of the smallest condition. The hypothesis
is therefore flagged as a degenerate-case addition and as a suspected erratum; the reviewer decides.

The product is taken over an arbitrary index type, so the remark is not restricted to non-zero index
cardinals; for an empty index the support is empty and the claim is trivially true.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u v

/-- Halbeisen 18.S.support_monotone. For conditions `p`, `q` of a product of forcing notions, if `p ≤ q`
then the support of `p` is contained in the support of `q`. The hypothesis `hmin` says that in each factor
the smallest condition is the only condition below it (added; see the module docstring). -/
theorem support_monotone {ι : Type u} {P : ι → Type v} [∀ i, Preorder (P i)]
    (hP : ∀ i, ForcingNotion (P i))
    (hmin : ∀ i, ∀ x : P i, x ≤ (hP i).zero → x = (hP i).zero)
    (p q : ∀ i, P i) (hpq : p ≤ q) :
    supportOf hP p ⊆ supportOf hP q := by
  intro i hi
  rw [mem_supportOf_iff] at hi ⊢
  intro hq
  apply hi
  -- `q i` is the smallest condition of its factor, so `p i ≤ q i` puts `p i` below it too.
  exact hmin i (p i) ((hpq i).trans hq.le)

end Halbeisen
