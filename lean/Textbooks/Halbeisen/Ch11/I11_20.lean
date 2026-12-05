/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.20: the Rudin–Keisler order and isomorphism of ultrafilters

The item states two facts about the Rudin–Keisler order on ultrafilters on `ω`: the relation
`RudinKeislerLE` (`≤_RK`) is reflexive and transitive, and the relation `IsomorphicUltrafilters` (`≡_RK`)
is symmetric, reflexive and transitive over all ultrafilters on `ω`. Both relations are glossary definitions
with `imageUltrafilter` for the image `f(V)`. The equivalence relation is stated with the glossary predicate
`IsEquivalenceOn` on the whole type `Ultrafilter ℕ`, with the relation given as a set of pairs.

The book's proofs are not restated here; they are pending in this formalization. Mathlib has no counterpart
of the Rudin–Keisler order under this name, and the glossary defines it directly.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.20(a). The Rudin–Keisler relation `≤_RK` is reflexive on ultrafilters on `ω`. -/
theorem rudinKeislerLE_refl (U : Ultrafilter ℕ) : RudinKeislerLE U U := by
  sorry

/-- Halbeisen 11.20(a). The Rudin–Keisler relation `≤_RK` is transitive on ultrafilters on `ω`. -/
theorem rudinKeislerLE_trans {U V W : Ultrafilter ℕ} (hUV : RudinKeislerLE U V)
    (hVW : RudinKeislerLE V W) : RudinKeislerLE U W := by
  sorry

/-- Halbeisen 11.20(b). The relation `≡_RK` is an equivalence relation over the type of ultrafilters on `ω`. -/
theorem isomorphicUltrafilters_isEquivalenceOn :
    IsEquivalenceOn (Set.univ : Set (Ultrafilter ℕ)) {p : Ultrafilter ℕ × Ultrafilter ℕ | IsomorphicUltrafilters p.1 p.2} := by
  sorry

end Halbeisen
