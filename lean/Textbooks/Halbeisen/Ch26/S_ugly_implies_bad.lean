/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch26

/-!
# Halbeisen 26.S.ugly_implies_bad: ugly conditions are bad

The item is a remark in the text after the definitions of good, bad, ugly and completely ugly
conditions: a Mathias condition that is ugly with respect to an open set `O` is also bad with respect
to `O`. The Lean statement takes the chapter's standing hypotheses explicitly: the Ramsey family `E`
(`IsRamseyFamily E`), the open set `O` (`IsUpperSet O`), and the fact that the pair is a Mathias
condition (`MathiasCond E s x`), since the book applies ugly and bad to conditions only. The
conclusion is `MathiasBad E O s x`, the negation of goodness of the pair. The argument uses only that
`E` is a free family.

Not formalized from this item: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 26.S.ugly_implies_bad. For an open set `O` of Mathias conditions over a Ramsey family
`E`, if a Mathias condition `(s, x)` is ugly with respect to `O`, then it is bad with respect to `O`. -/
theorem mathiasUgly_implies_mathiasBad {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    {O : Set (MathiasPoset E)} (hO : IsUpperSet O) {s : Finset ℕ} {x : Set ℕ}
    (hcond : MathiasCond E s x) (hugly : MathiasUgly E O s x) :
    MathiasBad E O s x := by
  sorry

end Halbeisen
