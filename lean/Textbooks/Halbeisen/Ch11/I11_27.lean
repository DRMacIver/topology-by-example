/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.27: Ramsey ultrafilters are Rudin–Keisler minimal among free ultrafilters

Item 11.27 states that, for free ultrafilters on `ω` with one of them Ramsey, a Rudin–Keisler reduction
from the second to the first forces the two to be Rudin–Keisler isomorphic. The Lean statement takes `U : Ultrafilter ℕ` with `IsRamseyUltrafilter U`
(which already includes freeness, as the glossary has it), and `U' : Ultrafilter ℕ` with `IsFreeUltrafilter U'`
(the book's "`U' ⊆ [ω]^ω`"). The hypothesis is the glossary relation `RudinKeislerLE U' U`, and the conclusion is
`IsomorphicUltrafilters U U'`. No hypothesis is added or removed. The proof is not formalized here.

The statement uses no Cited, Related Result or Unproved proposition, so no earlier item file is imported.
The book's proof relies on Proposition 11.13 and Theorem 11.23, which are proof-stage dependencies and are not
stated in this file. Nothing in the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.27. If `U` is a Ramsey ultrafilter and `U'` is a free ultrafilter with `U' ≤_RK U`, then
`U ≡_RK U'`. -/
theorem isomorphicUltrafilters_of_isRamseyUltrafilter_of_rudinKeislerLE (U U' : Ultrafilter ℕ)
    (hU : IsRamseyUltrafilter U) (hU' : IsFreeUltrafilter U') (hle : RudinKeislerLE U' U) :
    IsomorphicUltrafilters U U' := by
  sorry

end Halbeisen
