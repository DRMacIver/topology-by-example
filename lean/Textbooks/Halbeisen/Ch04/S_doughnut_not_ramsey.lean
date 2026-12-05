/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.doughnut_not_ramsey: families with the doughnut property but not the Ramsey property

The remark, which follows the definitions of the Ramsey property and the doughnut property, says that
under the Axiom of Choice there are families `𝒜 ⊆ [ω]^ω` with the doughnut property that do not have the
Ramsey property. The remark is stated without a proof, and it refers to the example given above it.
The one claim of the item is this existence statement, and it is stated here as the existence of such a
family in `Set (Set ℕ)`, with `HasDoughnutProperty` and `¬ HasRamseyProperty` from the chapter glossary.
Lean's logic includes choice, so the existence claim is stated without any extra hypothesis.

Not formalized: the item does not add any further claim, so no deferred parts are recorded. The
example that the remark refers to is not restated as a separate statement here.

No degenerate-case hypothesis is added, and no local definition is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 4.S.doughnut_not_ramsey. There is a family `𝒜 ⊆ [ω]^ω` which has the doughnut property
but does not have the Ramsey property. -/
theorem exists_doughnut_property_without_ramsey_property :
    ∃ 𝒜 : Set (Set ℕ), 𝒜 ⊆ infSubsets (univ : Set ℕ) ∧ HasDoughnutProperty 𝒜 ∧ ¬ HasRamseyProperty 𝒜 := by
  sorry

end Halbeisen
