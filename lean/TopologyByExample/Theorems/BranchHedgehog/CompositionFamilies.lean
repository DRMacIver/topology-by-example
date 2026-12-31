/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.CompactOpen

/-!
# Compactly generated families and compact-open composition

Composition preserves continuity of a family parametrized by a
compactly generated space. First observe that applying a compact
family of maps to a compact set gives a compact set, even without
joint continuity of evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

variable {P X Y Z : Type*} [TopologicalSpace P] [TopologicalSpace X]
  [TopologicalSpace Y] [TopologicalSpace Z]

/-- A compact family sends a compact set into a compact union of images. -/
theorem compact_evaluations {f : P → C(X, Y)} (hf : Continuous f)
    {A : Set P} (ha : IsCompact A) {K : Set X} (hk : IsCompact K) :
    IsCompact (⋃ p ∈ A, f p '' K) := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι U hu hs
  let V (t : Finset ι) := ⋃ i ∈ t, U i
  let W (t : Finset ι) := {p | MapsTo (f p) K (V t)}
  have ho (t) : IsOpen (W t) :=
    ContinuousMap.continuous_compactOpen.mp hf K hk (V t)
      (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hu i)
  have hm : Monotone W := by
    intro t s h p hp
    exact MapsTo.mono_right hp (iUnion₂_mono' fun i hi ↦ ⟨i, h hi, Subset.rfl⟩)
  have hc : A ⊆ ⋃ t, W t := by
    intro p hp
    obtain ⟨t, ht⟩ := (hk.image (f p).continuous).elim_finite_subcover U hu
      ((subset_biUnion_of_mem (u := fun q ↦ f q '' K) hp).trans hs)
    exact mem_iUnion.mpr ⟨t, mapsTo_iff_image_subset.mpr ht⟩
  obtain ⟨t, ht⟩ := ha.elim_directed_cover W ho hc hm.directed_le
  exact ⟨t, iUnion₂_subset fun p hp ↦ mapsTo_iff_image_subset.mp (ht hp)⟩

private theorem on_test [LocallyCompactSpace P]
    {f : P → C(X, Y)} {g : P → C(Y, Z)} (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun p ↦ (g p).comp (f p)) := by
  simp_rw [continuous_iff_continuousAt, ContinuousAt, ContinuousMap.tendsto_nhds_compactOpen]
  intro p K hk U hu h
  have hm : MapsTo (f p) K (g p ⁻¹' U) := h
  have ho := ContinuousMap.continuous_compactOpen.mp hf K hk _ (hu.preimage (g p).continuous)
  obtain ⟨A, hc, ha, hs⟩ := exists_compact_subset (x := p) ho hm
  have ht : MapsTo (g p) (⋃ q ∈ A, f q '' K) U :=
    mapsTo_iff_image_subset.mpr (by
      rintro _ ⟨y, hy, rfl⟩
      obtain ⟨q, hq, x, hx, rfl⟩ := mem_iUnion₂.mp hy
      exact hs hq hx)
  filter_upwards [mem_interior_iff_mem_nhds.mp ha, (hg.tendsto p).eventually
    (ContinuousMap.eventually_mapsTo (compact_evaluations hf hc hk) hu ht)] with q hq hg'
  exact fun x hx ↦ hg' (mem_iUnion₂.mpr ⟨q, hq, mem_image_of_mem _ hx⟩)

/-- Composing two continuous families of maps over a compactly generated parameter
space gives a continuous family, for the compact-open topologies. -/
theorem composition_families [CompactlyGeneratedSpace P]
    {f : P → C(X, Y)} {g : P → C(Y, Z)} (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun p ↦ (g p).comp (f p)) := by
  apply continuous_from_compactlyGeneratedSpace
  intro S _ _ _ q hq
  exact on_test (hf.comp hq) (hg.comp hq)

end TopologyByExample.BranchHedgehog
