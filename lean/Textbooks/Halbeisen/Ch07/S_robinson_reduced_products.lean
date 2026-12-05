/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.robinson_reduced_products: alternating products of Robinson's rotations are not the identity

The item states, as an exercise, that a product of powers of the rotations `φ_1, …, φ_4` of Robinson's
group is never the identity, provided the powers are non-zero integers and consecutive factors use
different rotations. The Lean statement takes a number `k ≥ 1` of factors, a family `p : Fin k → ℤ` of
non-zero exponents, and a family `i : Fin k → ℕ` of indices with values in `{1, 2, 3, 4}`. The book's
indices `i_1, …, i_k` are the values of `i` at `0, …, k - 1`, so the condition `i_l ≠ i_{l+1}` reads
`i l ≠ i l'` whenever `l'.val = l.val + 1`. The product is taken in the book's order, the first factor
leftmost (`List.ofFn`), and the book's `ι` is the identity `1` of `SO(3)`. The powers are integer powers
in the group `SO(3)`, and the rotations are the glossary's `robinsonPhi`.

Two conventions are used. The indices are 0-based in `Fin k`, as above, and the restriction of `i` to
`{1, …, 4}` is stated as a hypothesis, since `robinsonPhi` is defined for every natural number. No
degenerate-case hypothesis is added: the book's assumption `k ≥ 1` is kept, since the empty product is
the identity. No labelling is involved, so the lightface convention does not apply. The item's statement
is formalized here; its proof, which the book leaves to the reader, is not yet formalized, and no part
of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 7.S.robinson_reduced_products. For every positive number `k` of factors, all exponents
`p l` non-zero integers, and all indices `i l` in `{1, 2, 3, 4}` with consecutive indices distinct, the
product `φ_{i_0}^{p_0} ⋯ φ_{i_{k-1}}^{p_{k-1}}` of Robinson's rotations is not the identity. -/
theorem robinson_reduced_product_ne_one (k : ℕ) (hk : 1 ≤ k) (p : Fin k → ℤ) (hp : ∀ l, p l ≠ 0)
    (i : Fin k → ℕ) (hi : ∀ l, 1 ≤ i l ∧ i l ≤ 4)
    (hadj : ∀ l l' : Fin k, l'.val = l.val + 1 → i l ≠ i l') :
    (List.ofFn fun l => robinsonPhi (i l) ^ p l).prod ≠ 1 := by
  sorry

end Halbeisen
