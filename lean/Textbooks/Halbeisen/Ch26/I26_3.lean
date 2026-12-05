/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch26

/-!
# Halbeisen 26.3: a bad Mathias condition has an ugly extension with the same stem

The item asserts that a bad Mathias condition `(s, x)` has an extension `(s, y)` with the same stem
that is ugly. Both notions are relative to a set `O` of conditions. The book takes `O` to be open, which
is the glossary's `IsUpperSet O`, and the family `E` is the Ramsey family fixed by the chapter, so
`IsRamseyFamily E` is assumed; the Ramsey property includes the freeness that the book's proof uses.
The statement is about a condition `p` of the Mathias poset `M_E`, and its extension `q` is a condition
with `p ≤ q` and the same stem, so the conclusion includes that `q` is a condition. The proof, given in
the book, uses a play of the game of Chapter 11 and is not formalized here.

Not formalized: none (the item has no deferred parts).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 26.3. Let `E` be a Ramsey family and `O` an open set of Mathias conditions. If a Mathias
condition `p` is bad with respect to `O`, then some Mathias condition `q` extending `p` with the same stem
is ugly with respect to `O`. -/
theorem exists_ugly_extension_of_bad {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    {O : Set (MathiasPoset E)} (hO : IsUpperSet O) (p : MathiasPoset E)
    (hp : MathiasBad E O p.stem p.reservoir) :
    ∃ q : MathiasPoset E, p ≤ q ∧ q.stem = p.stem ∧
      MathiasUgly E O q.stem q.reservoir := by
  sorry

end Halbeisen
