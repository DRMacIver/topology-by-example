/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.5: a mad family of size the continuum exists

The item states that there is a maximal almost disjoint family of cardinality `𝔠`. In the glossary, a mad family
is `IsMADFamily`: an infinite family of infinite subsets of the naturals whose distinct members meet in finite sets,
and which no almost disjoint family properly extends. The statement is existential and uses the glossary notion
directly, with `Cardinal.continuum` for `𝔠`. The book's infiniteness convention for mad families is part of
`IsMADFamily`, and it is not an added hypothesis.

The book's proof is not formalized here. It builds an almost disjoint family of size `𝔠` by coding the functions
from `ω` to `ω` as infinite sets, and then extends it to a mad family. That is left to the proof stage.

The item has a single claim, and no part of it is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.5. There is a mad family `A` of subsets of `ω` whose cardinality is `𝔠`. -/
theorem exists_mad_family_card_continuum :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧ #A = Cardinal.continuum := by
  sorry

end Halbeisen
