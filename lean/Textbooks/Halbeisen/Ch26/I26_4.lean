/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch26

/-!
# Halbeisen 26.4: ugly Mathias conditions can be extended to completely ugly ones

The item asserts that an ugly Mathias condition `(s, x)` has an extension `(s, y)` with the same stem
that is completely ugly. Both notions are relative to a set `O` of conditions, which the book takes to
be open; here openness is the glossary's `IsUpperSet O`, and the family `E` is the Ramsey family of the
chapter, so `IsRamseyFamily E` is assumed. The statement is about a condition `p` of the Mathias poset
`M_E`, and its extension `q` is a condition with `p ≤ q` and the same stem. The stated conclusion
includes that `q` is a condition, which the glossary's `MathiasPoset` guarantees. The proof, given in
the book, iterates Lemma 26.3 and is not formalized here.

Not formalized: none (the item has no deferred parts).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 26.4. Let `E` be a Ramsey family and `O` an open set of Mathias conditions. If a
Mathias condition `p` is ugly with respect to `O`, then some Mathias condition `q` extending `p` with
the same stem is completely ugly with respect to `O`. -/
theorem exists_completely_ugly_extension_of_ugly {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    {O : Set (MathiasPoset E)} (hO : IsUpperSet O) (p : MathiasPoset E)
    (hp : MathiasUgly E O p.stem p.reservoir) :
    ∃ q : MathiasPoset E, p ≤ q ∧ q.stem = p.stem ∧
      MathiasCompletelyUgly E O q.stem q.reservoir := by
  sorry

end Halbeisen
