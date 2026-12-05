/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.29: the successor of an infinite cardinal is regular

The item says that the successor `κ⁺` of an infinite cardinal `κ` is a regular cardinal. The
book's `κ⁺` is Mathlib's `Order.succ κ` on cardinals, the least cardinal above `κ`, and regularity
is the glossary's `IsRegularCardinal`, which for an infinite cardinal asks that its cofinality equal
itself. The item is a single claim, stated at the type level on Mathlib's `Cardinal.{u}`, with
infinity given by the glossary's `IsInfiniteCardinal`. The book's proof, which is not restated here,
argues that a subset of `κ⁺` of size at most `κ` cannot be cofinal, because the union of such a
family has size at most `κ`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.29. For every infinite cardinal `κ`, the successor cardinal `κ⁺` is regular. -/
theorem isRegularCardinal_succ_of_isInfiniteCardinal {κ : Cardinal.{u}}
    (hκ : IsInfiniteCardinal κ) : IsRegularCardinal (Order.succ κ) := by
  have hc : Cardinal.aleph0 ≤ κ := (isInfiniteCardinal_iff κ).1 hκ
  exact (isRegularCardinal_iff _).2 (Cardinal.isRegular_succ hc)

end Halbeisen
