/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.dominating_well_defined: the whole space of functions is dominating and unbounded

The remark observes that the space of all functions `ω → ω` is dominating and unbounded. This makes the dominating
number `𝔡` and the bounding number `𝔟` well-defined, and both are at most the continuum `𝔠`. The whole space is
`Set.univ` in `ℕ → ℕ`, and the claims use the chapter glossary notions `IsDominatingFamily`, `IsUnboundedFamily`,
`dominatingNumber`, `boundingNumber` and `Cardinal.continuum`. Well-definedness is read as the existence of a
witnessing family of exactly the defining cardinality, so that the least-cardinality definition is attained. The
book derives unboundedness from dominance by its Fact 9.1; here the unboundedness of the whole space is stated
directly, as the item's conclusion. No degenerate-case hypothesis is added, and no claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.S.dominating_well_defined. The whole space of functions `ω → ω` is a dominating family. -/
theorem univ_isDominatingFamily : IsDominatingFamily (Set.univ : Set (ℕ → ℕ)) :=
  isDominatingFamily_univ

/-- Halbeisen 9.S.dominating_well_defined. The whole space of functions `ω → ω` is unbounded. -/
theorem univ_isUnboundedFamily : IsUnboundedFamily (Set.univ : Set (ℕ → ℕ)) :=
  isUnboundedFamily_univ

/-- Halbeisen 9.S.dominating_well_defined. The dominating number is well-defined: some dominating family has
cardinality `𝔡`. -/
theorem dominatingNumber_well_defined :
    ∃ D : Set (ℕ → ℕ), IsDominatingFamily D ∧ #D = dominatingNumber :=
  dominatingNumber_exists_witness

/-- Halbeisen 9.S.dominating_well_defined. The bounding number is well-defined: some unbounded family has
cardinality `𝔟`. -/
theorem boundingNumber_well_defined :
    ∃ B : Set (ℕ → ℕ), IsUnboundedFamily B ∧ #B = boundingNumber :=
  boundingNumber_exists_witness

/-- Halbeisen 9.S.dominating_well_defined. The dominating number is at most the continuum. -/
theorem dominating_number_le_continuum : dominatingNumber ≤ Cardinal.continuum :=
  dominatingNumber_le_continuum

/-- Halbeisen 9.S.dominating_well_defined. The bounding number is at most the continuum. -/
theorem bounding_number_le_continuum : boundingNumber ≤ Cardinal.continuum :=
  boundingNumber_le_continuum

end Halbeisen
