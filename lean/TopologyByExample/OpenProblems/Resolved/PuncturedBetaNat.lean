/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Spaces.DoubleUltrafilter
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Removing a free ultrafilter from the Stone–Čech compactification of the naturals

The principal ultrafilters remain dense after removing one free ultrafilter.
If a sequence had no cluster point in the remaining space, it would converge
in the compactification to the deleted point. Every convergent sequence there
is eventually constant, ruling this out.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.PuncturedBetaNat

open DoubleUltrafilter (point point_notMem_range_pure)

/-- Delete a single free ultrafilter. -/
abbrev Space : Type := ↥({point}ᶜ : Set (Ultrafilter ℕ))

/-- The inherited subspace topology is Tychonoff. -/
theorem t35Space : T35Space Space := inferInstance

private def principal (n : ℕ) : Space :=
  ⟨pure n, fun h ↦ point_notMem_range_pure ⟨n, h⟩⟩

/-- Singletons of principal ultrafilters form a countable family with dense union. -/
theorem kSeparable : TkachukCpVol4.IsKSeparable Space := by
  refine ⟨fun n ↦ {principal n}, fun _ ↦ isCompact_singleton, Subtype.dense_iff.mpr ?_⟩
  intro x _
  refine closure_mono ?_ (denseRange_pure x)
  rintro _ ⟨n, rfl⟩
  exact ⟨principal n, mem_iUnion.mpr ⟨n, rfl⟩, rfl⟩

/-- A compact subspace containing all principal ultrafilters would contain the deleted point. -/
theorem not_compactSpace : ¬ CompactSpace Space := by
  intro h
  have hc : IsClosed ((Subtype.val : Space → Ultrafilter ℕ) '' univ) :=
    (isCompact_univ.image continuous_subtypeVal).isClosed
  have hp : point ∈ (Subtype.val : Space → Ultrafilter ℕ) '' univ := by
    refine closure_minimal ?_ hc (denseRange_pure point)
    rintro _ ⟨n, rfl⟩
    exact ⟨principal n, mem_univ _, rfl⟩
  obtain ⟨x, _, hx⟩ := hp
  exact x.property hx

/-- Every sequence has a cluster point different from the deleted point. -/
theorem countablyCompactSpace : CountablyCompactSpace Space := by
  refine isCountablyCompact_univ_iff.mp
    (isCountablyCompact_iff_seq_clusterPt.mpr fun u _ ↦ ?_)
  by_contra h
  have ht : Tendsto (Subtype.val ∘ u) atTop (𝓝 point) := by
    refine tendsto_nhds_of_unique_mapClusterPt fun x hx ↦ ?_
    by_contra hne
    exact h ⟨⟨x, hne⟩, mem_univ _, IsInducing.subtypeVal.mapClusterPt_iff.mp hx⟩
  have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  have : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ht).exists
  exact (u n).property hn

end TopologyByExample.OpenProblems.Solutions.PuncturedBetaNat
