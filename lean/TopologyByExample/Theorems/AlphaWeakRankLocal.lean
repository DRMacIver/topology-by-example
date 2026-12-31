/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakRankTrace
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Local countability in finite rank

Compact neighbourhoods propagate countability down the layers.
For a closed compact
subspace we can instead intersect all layers with that subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [Weak X] [T1Space X]
  [FiniteCantorBendixsonRankSpace X]

/-- A compact neighbourhood lies in a finite union of open sets on
which the next derivative is countable. -/
theorem locally_of_compact [WeaklyLocallyCompactSpace X] : LocallyCountableSpace X := by
  let P (D : Set X) := ∀ y, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ (D ∩ U).Countable
  suffices hp : P univ by
    constructor
    intro x
    obtain ⟨U, hu, hx, hc⟩ := hp x
    exact ⟨U, hu.mem_nhds hx, by rwa [univ_inter] at hc⟩
  refine finite_rank_induction P (fun x ↦ ⟨univ, isOpen_univ, mem_univ x, by simp⟩) ?_
  intro S hs hd x
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x
  choose U hu hx hc using hd
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover U hu fun y _ ↦ mem_iUnion.mpr ⟨y, hx y⟩
  have hcount : (cbDerivedSet S ∩ ⋃ i ∈ F, U i).Countable := by
    rw [inter_iUnion₂]
    exact F.finite_toSet.countable.biUnion fun i _ ↦ hc i
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hn,
    (countable_trace hs (isOpen_biUnion fun i _ ↦ hu i) (compact_below hk hf) hcount).mono
      (inter_subset_inter_right _ interior_subset)⟩

/-- Count a closed compact set by passing down through its intersections
with the ambient layers. -/
theorem countable_compact_closed {K : Set X} (hk : IsCompact K) (hc : IsClosed K) :
    K.Countable := by
  suffices h : (K ∩ univ).Countable by rwa [inter_univ] at h
  refine finite_rank_induction (fun S ↦ (K ∩ S).Countable) (by simp) ?_
  intro S hs hd
  have hsub : cbDerivedSet (K ∩ S) ⊆ K ∩ cbDerivedSet S := by
    intro x hx
    exact ⟨hx.1.1, hx.1.2, closure_mono (sdiff_subset_sdiff_left inter_subset_right) hx.2⟩
  have h := countable_trace (hc.inter hs) isOpen_univ
    (compact_below (hk.inter_right hs) (subset_univ _))
    (hd.mono (inter_subset_left.trans hsub))
  rwa [inter_self] at h

omit [T1Space X] in
/-- In a KC-space all compact sets are closed. -/
theorem compact_sets [KCSpace X] : CompactSetsCountable X := by
  let : T1Space X := ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  exact fun K hk ↦ countable_compact_closed hk (KCSpace.isClosed_of_isCompact K hk)

end TopologyByExample.RadialMore.Weak
