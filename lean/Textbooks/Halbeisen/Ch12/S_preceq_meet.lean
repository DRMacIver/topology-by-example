/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.preceq_meet: a finite partition lies below its meet with an infinite partition

For a standing pair `S ⊑ X`, with `S` a finite partition of some natural number and `X` an infinite partition
of `ω`, the statement compares `S` with any meet `R` of `S` and `X`, as given by `IsPartitionMeet S X R`:
`S ≼ R` and `R ⊑ X`. The glossary's meet predicate does not assert that the meet exists, so the statement
quantifies over the meets rather than asserting one; the existence of the meet is presupposed by the book's
notation and is not claimed here. The meet has domain `ω`, so the relation `≼` used is the one between a
finite partition and an infinite partition of `ω`; the book's use of it presupposes that the meet is an
infinite partition of `ω`, which is therefore part of the conclusion. The standing conditions of the pair are
restored through `IsDualEllentuckPair`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.preceq_meet. For a standing pair `S ⊑ X`, every meet `R` of `S` and `X` is an infinite
partition of `ω` with `S ≼ R` and `R ⊑ X`. -/
theorem precEqPartition_meet_coarserThan {S X : Set (Set ℕ)} (hSX : IsDualEllentuckPair S X)
    {R : Set (Set ℕ)} (hR : IsPartitionMeet S X R) :
    R ∈ omegaInfPartitions ∧ PrecEqPartition S R ∧ IsCoarserThan R X := by
  sorry

end Halbeisen
