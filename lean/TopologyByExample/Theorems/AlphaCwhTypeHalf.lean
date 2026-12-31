/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCwhTypePseudo
import all TopologyByExample.Theorems.AlphaCwhTypePseudo

/-!
# Compact closures in collectionwise Hausdorff T₁⁄₂ spaces

The remainder of a compact set in its closure is discrete. Every
closed subset of the remainder is finite, so the closure is compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [CollectionwiseHausdorffSpace X]

/-- The points of the compact set specialising to a given point of the
remainder are isolated. The rest of the compact set can be separated
from the point. -/
theorem discrete_remainder (h : THalfSpace X) {K : Set X} (hk : IsCompact K) :
    IsDiscrete (closure K \ K) := by
  have hc (x : X) (hx : x ∈ closure K \ K) : IsClosed ({x} : Set X) := by
    refine (h x).resolve_left fun ho ↦ ?_
    obtain ⟨y, hy, hyK⟩ := mem_closure_iff.mp hx.1 _ ho rfl
    exact hx.2 ((show y = x from hy) ▸ hyK)
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦ ?_
  let E := {z ∈ K | y ∈ closure ({z} : Set X)}
  have he : IsOpen E := by
    refine isOpen_iff_forall_mem_open.mpr fun z hz ↦
      ⟨{z}, singleton_subset_iff.mpr hz, (h z).resolve_right fun hcl ↦ ?_, rfl⟩
    have hyz : y ∈ closure ({z} : Set X) := hz.2
    rw [hcl.closure_eq] at hyz
    exact hy.2 ((show y = z from hyz) ▸ hz.1)
  have hsep : SeparatedNhds {y} (K \ E) := by
    rw [separatedNhds_iff_disjoint, (hk.diff he).disjoint_nhdsSet_right]
    intro z hz
    have hd : Disjoint (closure {y}) (closure {z}) := by
      rw [(hc y hy).closure_eq, disjoint_singleton_left]
      exact fun hm ↦ hz.2 ⟨hz.1, hm⟩
    simpa only [nhdsSet_singleton] using
      (separate_of_closedPoints h.closedPoint hd).disjoint_nhdsSet
  obtain ⟨U, V, hu, -, hyu, hkv, huv⟩ := hsep
  refine ⟨U, hu, Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr ⟨hyu rfl, hy⟩)⟩
  by_contra hne
  have hd : Disjoint (closure {z}) (closure {y}) := by
    rw [(hc z hz.2).closure_eq, (hc y hy).closure_eq]
    exact disjoint_singleton.mpr hne
  obtain ⟨A, B, ha, hb, hza, hyb, hab⟩ := separate_of_closedPoints h.closedPoint hd
  obtain ⟨x, ⟨hxu, hxa⟩, hx⟩ := mem_closure_iff.mp hz.2.1 _ (hu.inter ha) ⟨hz.1, hza rfl⟩
  have hxE : x ∈ E := by_contra fun hh ↦ disjoint_left.mp huv hxu (hkv ⟨hx, hh⟩)
  exact disjoint_left.mp hab hxa ((specializes_iff_mem_closure.mpr hxE.2).mem_open hb (hyb rfl))

/-- A finite subcover of the compact set leaves a closed discrete set
in its closure, and such sets are finite. -/
theorem compact_closure_half (h : THalfSpace X) {K : Set X} (hk : IsCompact K) :
    IsCompact (closure K) := by
  classical
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover U ho (subset_closure.trans hc)
  let D := closure K \ ⋃ i ∈ F, U i
  have hd : IsDiscrete D := (discrete_remainder h hk).mono (sdiff_subset_sdiff_right hf)
  have hw : WayBelowOpen K univ := by
    refine ⟨subset_univ _, fun V hv hv' ↦ ?_⟩
    obtain ⟨T, ht, hfin, hcov⟩ := hk.elim_finite_subcover_image hv
      (by simpa only [sUnion_eq_biUnion] using (subset_univ K).trans hv')
    exact ⟨T, ht, hfin, by simpa only [sUnion_eq_biUnion] using hcov⟩
  have hfin := finite_closedDiscrete_of_wayBelow h.closedPoint hw sdiff_subset
    (isClosed_closure.sdiff (isOpen_biUnion fun i _ ↦ ho i)) hd
  obtain ⟨G, hg⟩ := hfin.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
  refine ⟨F ∪ G, fun y hy ↦ ?_⟩
  by_cases hh : y ∈ ⋃ i ∈ F, U i
  · obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp hh
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hyi⟩
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hg ⟨hy, hh⟩)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hyi⟩

/-- Weak local compactness yields closed compact neighbourhoods. -/
theorem local_half [WeaklyLocallyCompactSpace X] (h : THalfSpace X) :
    LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hx,
    (compact_closure_half h hk).of_isClosed_subset isClosed_closure (closure_mono interior_subset)⟩

/-- Use the compact closures for shrinking. -/
theorem pseudo_type_half [CountablyParacompactSpace X] (hp : PointwiseCountableType X)
    (h : THalfSpace X) : PseudonormalSpace X :=
  pseudo_of_shrinks (fun hf ↦ shrink_of_type h.closedPoint hp
    (fun _ ↦ compact_closure_half h) hf)

end TopologyByExample.CollectionwiseHausdorffSpace
