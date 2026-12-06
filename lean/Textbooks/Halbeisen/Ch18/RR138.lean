/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen, Related Result 138: the cofinality of the continuum in Easton forcing

This file records the one claim of the Related Result that is a statement of ZFC alone: the cofinality of
the continuum is greater than ω. The book uses it to explain why the value `ω_{ω+ω}` cannot be forced for
`2^ω`. The remaining claims concern forcing constructions over models of ZFC: the Easton forcing that
prescribes exponentiation on the regular cardinals, the particular instance `2^{ω_n} = ω_{ω₁+n}`, and the
non-forceability of `2^ω = ω_{ω+ω}`. The glossary has no notion of consistency or of forcing over a model,
so these are recorded as deferred parts of this item and are not stated.

The cardinal ω is `Cardinal.aleph0`, the continuum is `Cardinal.continuum`, and the cofinality of an infinite
cardinal `κ` is `κ.ord.cof`, the glossary's convention. The continuum is infinite, so the restriction of the
glossary's cofinality notion to infinite limit ordinals holds for `Cardinal.continuum.ord` without a separate
clause.

Nothing in this file is proved. The Related Result is a cited claim of the book.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 138 (cofinality of the continuum). The cofinality of `2^ω` is greater than ω.
This is the ZFC fact the book gives as the reason that `2^ω = ω_{ω+ω}` cannot be forced, since `ω_{ω+ω}`
has cofinality ω. -/
def RelatedResult.cof_continuum_gt_aleph0 : Prop :=
  Cardinal.aleph0.{0} < (Cardinal.continuum.{0}).ord.cof

end Halbeisen
