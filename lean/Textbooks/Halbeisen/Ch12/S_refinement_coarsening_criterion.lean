/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.refinement_coarsening_criterion: closure under refinement and finite coarsening

The item is a remark that a family `𝒞 ⊆ (ω)^ω` of partitions of ω is closed under refinement and under finite
coarsening exactly when a single implication holds, quantified over finite partitions `S` and infinite
partitions `Y`.

The book's statement has the meet on the wrong side: as printed, the implication reads "`X ⊑ S ⊓ Y` and
`X ∈ 𝒞` imply `Y ∈ 𝒞`", and that condition is equivalent to closure under refinement alone (for example the
family consisting of the partition of ω into singletons satisfies it but is not closed under finite coarsening).
We assume the intended condition is "`S ⊓ X ⊑ Y` and `X ∈ 𝒞` imply `Y ∈ 𝒞`", the same shape as the definition
of a free family given just before; with it the equivalence holds (take `S = ∅` for refinement and `Y = S ⊓ X`
for finite coarsening).

The meet `S ⊓ X` is quantified through the glossary predicate `IsPartitionMeet`, whose existence is not part of
this item, and the book's standing assumption `𝒞 ⊆ (ω)^ω` is the hypothesis `hC`. The relation `Z ⊑ Y` is
`IsCoarserThan Z Y`; both arguments are partitions of ω here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.refinement_coarsening_criterion (corrected; see the module docstring). A family
`𝒞 ⊆ (ω)^ω` has both closure properties exactly when, for every finite partition `S`, every infinite
partition `Y` and every `X ∈ 𝒞`, a meet `S ⊓ X` that is coarser than `Y` forces `Y ∈ 𝒞`. -/
theorem closed_under_refinement_and_finite_coarsening_iff (C : Set (Set (Set ℕ)))
    (hC : C ⊆ omegaInfPartitions) :
    (IsClosedUnderRefinement C ∧ IsClosedUnderFiniteCoarsening C) ↔
      ∀ S ∈ omegaFinPartitions, ∀ Y ∈ omegaInfPartitions, ∀ X ∈ C, ∀ Z,
        IsPartitionMeet S X Z → IsCoarserThan Z Y → Y ∈ C := by
  sorry

end Halbeisen
