/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.transfinite_cardinal_infinite: transfinite cardinals are infinite

The item is a remark: every transfinite cardinal is infinite, in the book's sense that a cardinal is
infinite when it is not finite. The single claim is stated as an implication from the glossary's
`IsTransfiniteCardinal` (the book's `ℵ₀ ≤ 𝔪`) to the glossary's `IsInfiniteCardinal`, for cardinals in an
arbitrary universe. The item has no deferred parts, and no degenerate-case hypothesis is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.transfinite_cardinal_infinite. Every transfinite cardinal is infinite: if `ℵ₀ ≤ 𝔪`,
then `𝔪` is not finite. -/
theorem transfinite_cardinal_infinite (κ : Cardinal.{u}) (h : IsTransfiniteCardinal κ) :
    IsInfiniteCardinal κ :=
  (isTransfiniteCardinal_iff_isInfiniteCardinal κ).1 h

end Halbeisen
