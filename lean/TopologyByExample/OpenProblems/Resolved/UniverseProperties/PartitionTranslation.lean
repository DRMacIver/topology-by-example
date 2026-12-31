/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.ClosedPartition
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.UniverseProperties.CantorPartition

/-!
# The closed partition field of a universe profile

A nonconstant path into an uncountable cofinite space is equivalent, as a statement
about the universe, to a partition of Cantor space into `ℵ₁` nonempty closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseProperty

/-- The field of tree codes in a forcing profile expresses `Pa` in the universe of sets. -/
theorem Pa_iff_closedPartitionIn :
    Pa ↔ Forcing.ClosedPartitionIn (Set.univ : Set ZFSet.{0}) :=
  Pa_iff.trans (intervalAlephOnePartition_iff_cantor.trans Forcing.closedPartitionIn_univ_iff.symm)

assert_standard_axioms Pa_iff_closedPartitionIn

end TopologyByExample.UniverseProperty
