/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilteredCompactSequences
public import TopologyByExample.Theorems.Refinements

/-!
# Well-filteredness from subparacompactness

A pair of closed points in a subparacompact space admits a countable family
of neighbourhoods with empty common intersection. This rules out two distinct
points in a minimal closed set meeting a filtered family of compact subsets
when compact sets are sequentially compact and limits are unique.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [UniqueSequentialLimitsSpace X]
  [hsp : SubparacompactSpace X]

/-- A subparacompact space with unique sequential limits is well-filtered
if each compact subset is sequentially compact. -/
theorem wellFiltered_of_US_subparacompact (_h : ∀ K : Set X, IsCompact K → IsSeqCompact K) :
    WellFilteredSpace X :=
  UniqueLimits.wellFiltered_of_subparacompact

/-- A subparacompact space of cardinality ℵ₁ with unique sequential limits
is well-filtered. -/
theorem wellFiltered_of_alephOne_subparacompact (hs : Cardinal.mk X = Cardinal.aleph 1) :
    WellFilteredSpace X :=
  wellFiltered_of_US_subparacompact (seqCompact_of_alephOne hs)

end TopologyByExample
