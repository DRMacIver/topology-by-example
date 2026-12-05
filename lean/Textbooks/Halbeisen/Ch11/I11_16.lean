/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.16: free ultrafilters that are P-points or Ramsey ultrafilters, and the matching families

The item takes a free ultrafilter `U` on `ω`, regarded as the family of its members, and states two
equivalences: `U` is a P-point exactly when this family is a P-family (part (a)); and `U` is a Ramsey
ultrafilter exactly when this family is a Ramsey family (part (b)). The two conditions are the glossary
predicates `IsPPointUltrafilter`, `IsPFamily`, `IsRamseyUltrafilter` and `IsRamseyFamily`. The family of an
ultrafilter is `(U : Filter ℕ).sets`. The hypothesis that `U` is free is `IsFreeUltrafilter U`; it also
supplies the book's standing inclusion of `U` in `[ω]^ω`.

Both statements are formalized exactly as the book states them. The glossary definitions of the P-family and
Ramsey family include the freeness of the family, which the book takes for granted, so no condition is added.
The book's proof uses Facts 11.11 and Propositions 11.5 and 11.6, which are not restated here; the proofs are
pending in this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.16(a). Fix a free ultrafilter `U` on `ω`. Its being a P-point is equivalent to its collection of
members being a P-family. -/
theorem isPPointUltrafilter_iff_isPFamily_sets (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsPPointUltrafilter U ↔ IsPFamily (U : Filter ℕ).sets := by
  sorry

/-- Halbeisen 11.16(b). Fix a free ultrafilter `U` on `ω`. Its being a Ramsey ultrafilter is equivalent to its
collection of members being a Ramsey family. -/
theorem isRamseyUltrafilter_iff_isRamseyFamily_sets (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsRamseyUltrafilter U ↔ IsRamseyFamily (U : Filter ℕ).sets := by
  sorry

end Halbeisen
