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
theorem wellFiltered_of_US_subparacompact (h : ∀ K : Set X, IsCompact K → IsSeqCompact K) :
    WellFilteredSpace X := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  refine wellFiltered_of_countable_intersections h fun F _ hh p hp q hq ↦ ?_
  by_contra hpq
  refine not_subpara_of_common_point hpq (fun A B ha hb ↦ ?_) hsp
  let U (n : ℕ) := if n % 2 = 0 then interior (A (n / 2)) else interior (B (n / 2))
  have ho (n : ℕ) : IsOpen (U n) := by unfold U; split <;> exact isOpen_interior
  have hm (n : ℕ) : (U n ∩ F).Nonempty := by
    unfold U
    split
    · exact ⟨p, mem_interior_iff_mem_nhds.mpr (ha _), hp⟩
    · exact ⟨q, mem_interior_iff_mem_nhds.mpr (hb _), hq⟩
  obtain ⟨x, -, hx⟩ := hh U ho hm
  refine ⟨x, fun n ↦ ⟨interior_subset ?_, interior_subset ?_⟩⟩
  · simpa [U] using hx (2 * n)
  · simpa [U, Nat.add_mod, Nat.mul_add_div] using hx (2 * n + 1)

/-- A subparacompact space of cardinality ℵ₁ with unique sequential limits
is well-filtered. -/
theorem wellFiltered_of_alephOne_subparacompact (hs : Cardinal.mk X = Cardinal.aleph 1) :
    WellFilteredSpace X :=
  wellFiltered_of_US_subparacompact (seqCompact_of_alephOne hs)

end TopologyByExample
