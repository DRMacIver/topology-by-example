/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch23

/-!
# Halbeisen 23.S.ch_implies_more_than_c_ramsey: CH gives more than 𝔠 Ramsey ultrafilters

The item is part of the opening remark of the chapter on Sacks forcing, recalling an earlier result
on Ramsey ultrafilters. It says that the continuum hypothesis implies that there are strictly more
Ramsey ultrafilters on `ω` than the continuum 𝔠 has elements. The Lean statement reads this
literally: the cardinality of the type of Ramsey ultrafilters on `ℕ` (the glossary predicate
`IsRamseyUltrafilter`, which includes freeness) strictly exceeds `Cardinal.continuum`, under the
glossary predicate `CH` as an explicit hypothesis. The set is written as the subtype
`{U : Ultrafilter ℕ // IsRamseyUltrafilter U}`, so the cardinal is `Cardinal.mk` at universe `0`.

The item states this as an "in particular" consequence of earlier results of the book, namely the
family of `2 ^ 𝔠` pairwise non-isomorphic Ramsey ultrafilters obtained from Martin's Axiom for
countable posets (item 14.9), the implication from the continuum hypothesis to Martin's Axiom
(item 14.S.ch_implies_ma), and Cantor's theorem `𝔠 < 2 ^ 𝔠`. Those results are not restated here;
the proof stage will derive the claim from them. No degenerate-case hypothesis is added, and no
cited or unproved proposition is taken as a hypothesis, since the book's own derivation uses only
results that are in scope.

Nothing in the item is deferred. The book's proof is omitted as obvious and is not formalized in
this file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 23.S.ch_implies_more_than_c_ramsey. The continuum hypothesis implies that the Ramsey
ultrafilters on `ω` form a collection with strictly more than `𝔠` members. -/
theorem ch_implies_more_than_c_ramsey_ultrafilters (hCH : CH) :
    Cardinal.continuum.{0} < Cardinal.mk {U : Ultrafilter ℕ // IsRamseyUltrafilter U} := by
  sorry

end Halbeisen
