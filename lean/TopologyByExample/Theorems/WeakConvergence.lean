/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Weak separation by convergent sequences

In a sequential space with unique sequential limits, every countable compact set is
closed. Intersecting a compact set with a convergent sequence and its limit then detects
whether the compact set contains that limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A sequence eventually equal to each of its limits can have only one limit. -/
theorem uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace
    [SequentiallyDiscreteSpace X] : UniqueSequentialLimitsSpace X where
  eq_of_tendsto {u x y} hx hy := by
    obtain ⟨_, hnx, hny⟩ := ((SequentiallyDiscreteSpace.eventually_eq_of_tendsto u x hx).and
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u y hy)).exists
    exact hnx.symm.trans hny

variable [SequentialSpace X] [UniqueSequentialLimitsSpace X]

/-- Sequential compactness implies closedness in a sequential space with unique limits. -/
theorem isClosed_of_isSeqCompact_of_uniqueSequentialLimitsSpace {K : Set X}
    (hK : IsSeqCompact K) : IsClosed K := by
  refine IsSeqClosed.isClosed fun u x hu hx ↦ ?_
  obtain ⟨y, hy, φ, hφ, hlim⟩ := hK hu
  exact UniqueSequentialLimitsSpace.eq_of_tendsto hlim (hx.comp hφ.tendsto_atTop) ▸ hy

private theorem isClosed_of_countable_compact {K : Set X} (hK : K.Countable)
    (hc : IsCompact K) : IsClosed K := by
  have : Countable K := countable_coe_iff.2 hK
  have : CompactSpace K := isCompact_iff_compactSpace.1 hc
  exact isClosed_of_isSeqCompact_of_uniqueSequentialLimitsSpace
    (isSeqCompact_iff_seqCompactSpace.2 seqCompactSpace_of_compactSpace_of_countable)

/-- In a sequential space with unique sequential limits every compact set is closed. -/
theorem kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace : KCSpace X where
  isClosed_of_isCompact K hK := by
    refine IsSeqClosed.isClosed fun u x hu hx ↦ ?_
    have hcount := (countable_range u).insert x
    have hclosed := isClosed_of_countable_compact hcount hx.isCompact_insert_range
    have hinter := isClosed_of_countable_compact (hcount.mono inter_subset_right)
      (hK.inter_right hclosed)
    exact (hinter.mem_of_tendsto hx (.of_forall fun n ↦
      ⟨hu n, mem_insert_of_mem _ (mem_range_self n)⟩)).1

end TopologyByExample
