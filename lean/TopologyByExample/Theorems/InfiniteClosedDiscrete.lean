/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Separation.Basic

/-!
# Infinite closed discrete sets in non-compact σ-compact spaces

A non-compact σ-compact weakly locally compact `T₁` space has an infinite set all of
whose subsets are closed (`TopologyByExample.CofiniteTrace.exists_infinite_discrete`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CofiniteTrace

variable {D : Type} [TopologicalSpace D]

/-- A non-compact σ-compact locally compact `T₁` space has an infinite set all of whose
subsets are closed. -/
theorem exists_infinite_discrete [T1Space D] [WeaklyLocallyCompactSpace D] [SigmaCompactSpace D]
    (hnc : ¬CompactSpace D) : ∃ A : Set D, A.Infinite ∧ ∀ S ⊆ A, IsClosed S := by
  let K := CompactExhaustion.choice D
  have hK : ∀ n, ∃ x, x ∉ K n := fun n ↦ by
    by_contra hall
    push Not at hall
    exact hnc ⟨by
      have : K n = univ := eq_univ_of_forall hall
      exact this ▸ K.isCompact n⟩
  choose x hx using hK
  refine ⟨range x, fun hfin ↦ ?_, fun S hS ↦ ?_⟩
  · obtain ⟨m, hm⟩ := K.exists_superset_of_isCompact hfin.isCompact
    exact hx m (hm (mem_range_self m))
  · refine isClosed_of_closure_subset fun p hp ↦ ?_
    obtain ⟨m, hm⟩ := K.exists_mem_nhds p
    have hfin : (S ∩ K m).Finite := by
      refine ((finite_Iio m).image x).subset fun y hy ↦ ?_
      obtain ⟨n, rfl⟩ := hS hy.1
      refine ⟨n, ?_, rfl⟩
      by_contra hn
      exact hx n (K.subset (not_lt.1 hn) hy.2)
    have hp' : p ∈ closure (S ∩ K m) := mem_closure_iff_nhds.2 fun t ht ↦ by
      obtain ⟨y, ⟨hyt, hyK⟩, hyS⟩ := mem_closure_iff_nhds.1 hp _ (inter_mem ht hm)
      exact ⟨y, hyt, hyS, hyK⟩
    rw [hfin.isClosed.closure_eq] at hp'
    exact hp'.1

end TopologyByExample.CofiniteTrace
