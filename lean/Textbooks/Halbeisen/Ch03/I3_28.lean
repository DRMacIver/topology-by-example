/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.28: the cofinality of an infinite limit ordinal is regular

The item states that for every infinite limit ordinal `o`, the cofinality of `o` is a regular
cardinal. Here `o` is a Mathlib ordinal, the cofinality is the glossary's `Ordinal.cof`, and
regularity is the glossary's `IsRegularCardinal`. The book's limit ordinals include `0`, but the
item concerns infinite limit ordinals only, and these are exactly the non-zero limit ordinals, so
the hypothesis is `Order.IsSuccLimit o`. The book's cofinality is defined only for such ordinals,
and the statement carries that restriction explicitly. The proof is a direct appeal to Mathlib's
`Cardinal.isRegular_cof`, transferred to the glossary's regularity notion by the bridge
`isRegularCardinal_iff`; the book's cofinality-comparison argument is not reproduced step by step.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.28. For every infinite limit ordinal `o`, the cofinality of `o` is a regular
cardinal. -/
theorem cof_isRegularCardinal {o : Ordinal.{u}} (ho : Order.IsSuccLimit o) :
    IsRegularCardinal o.cof :=
  (isRegularCardinal_iff _).2 (Cardinal.isRegular_cof ho)

end Halbeisen
