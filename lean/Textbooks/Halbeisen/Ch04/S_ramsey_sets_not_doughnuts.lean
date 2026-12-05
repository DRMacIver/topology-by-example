/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.ramsey_sets_not_doughnuts: Ramsey sets and doughnuts

The book's paragraph says that there are families with the Ramsey property which fail to have the doughnut
property. Read literally this is refuted by the glossary result `HasRamseyProperty.hasDoughnutProperty`
(the same observation as 4.S.ramsey_implies_doughnut): every family with the Ramsey property has the doughnut
property. The book's statement is therefore an erratum. The intended claim, which is the converse direction
the paragraph is contrasting with (compare 4.S.doughnut_not_ramsey), is that there is a family of infinite
subsets of `ω` with the doughnut property but without the Ramsey property. We formalise that intended claim
as `exists_doughnut_property_not_ramsey_property`, and the literal reading is not stated. The erratum is
logged for review. The remark that the doughnut property is related to other regularity properties, with its
literature pointers, is not formalized (no formal content). No degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 4.S.ramsey_sets_not_doughnuts (intended reading; the book's literal statement is refuted, see
the module docstring). There is a family `𝒜 ⊆ [ω]^ω` with the doughnut property which lacks the Ramsey
property. -/
theorem exists_doughnut_property_not_ramsey_property :
    ∃ 𝒜 : Set (Set ℕ), 𝒜 ⊆ infSubsets (univ : Set ℕ) ∧
      HasDoughnutProperty 𝒜 ∧ ¬ HasRamseyProperty 𝒜 := by
  sorry

end Halbeisen
