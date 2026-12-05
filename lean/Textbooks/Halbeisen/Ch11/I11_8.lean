/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.8: Ramsey ultrafilters from the pseudo-intersection number

The item says that if the pseudo-intersection number equals the continuum, then a Ramsey ultrafilter exists. The
pseudo-intersection number is the glossary definition `pseudoIntersectionNumber`, the continuum is
`Cardinal.continuum`, and "Ramsey ultrafilter" is the glossary predicate `IsRamseyUltrafilter`, which already
requires the ultrafilter to be free. The statement is a single implication with no added hypothesis.

The book's notion of a homogeneous set carries infiniteness, but the glossary predicate used here does not
state it. The condition is not restored as an extra clause: a homogeneous set taken from a free ultrafilter
lies in that ultrafilter, and every member of a free ultrafilter is infinite, so the infiniteness of the
homogeneous set is already implied.

The book's proof uses Ramsey's theorem (item 4.0), which is proved in its own file. That proof is deferred to the
proof stage, and nothing from it is needed in the statement.

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.8. If the pseudo-intersection number equals the continuum, then there is a Ramsey
ultrafilter on `ω`. -/
theorem ramsey_ultrafilter_of_pseudoIntersection_eq_continuum :
    pseudoIntersectionNumber = Cardinal.continuum.{0} →
      ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  sorry

end Halbeisen
