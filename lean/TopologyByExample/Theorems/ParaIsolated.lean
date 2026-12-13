/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Paracompactness
public import Mathlib.Topology.Compactness.LocallyFinite
public import TopologyByExample.Spaces.ColumnLimitGrid
public import TopologyByExample.Spaces.MarkerSeparation
import all TopologyByExample.Spaces.WilanskyUltrafilterSpace
public import TopologyByExample.Spaces.CodedCylinderSpace
import all TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.UltrafilterCofinite
import all TopologyByExample.Spaces.UltrafilterCofinite
public import TopologyByExample.Spaces.CrossFan
import all TopologyByExample.Spaces.CrossFan

/-!
# Compact subsets and paracompactness in non-Hausdorff spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A compact set together with isolated points gives a paracompact space. -/
theorem paracompactSpace_of_compact_and_isolated {K : Set X} (hK : IsCompact K)
    (hiso : ∀ x ∉ K, IsOpen ({x} : Set X)) : ParacompactSpace X := by
  refine paracompactSpace_iff_sets.mpr fun U hUo hU ↦ ?_
  obtain ⟨t, htU, htf, hKt⟩ := hK.elim_finite_subcover_image (c := id) hUo
    (by simp only [id, ← sUnion_eq_biUnion, hU, subset_univ])
  simp only [id] at hKt
  have hcov : ∀ x, ∃ u ∈ U, x ∈ u := fun x ↦ mem_sUnion.1 (hU.symm ▸ mem_univ x : x ∈ ⋃₀ U)
  choose u hu hxu using hcov
  set W := ⋃₀ t
  have hKW : K ⊆ W := by simp only [W, sUnion_eq_biUnion]; exact hKt
  have hWo : IsOpen W := isOpen_sUnion fun v hv ↦ hUo v (htU hv)
  refine ⟨t ∪ (fun x ↦ {x}) '' Wᶜ, ?_, ?_, ?_, ?_⟩
  · rintro v (hv | ⟨x, hx, rfl⟩)
    · exact hUo v (htU hv)
    · exact hiso x fun h ↦ hx (hKW h)
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ W
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 hx
      exact mem_sUnion.2 ⟨v, Or.inl hv, hxv⟩
    · exact mem_sUnion.2 ⟨{x}, Or.inr ⟨x, hx, rfl⟩, rfl⟩
  · refine locallyFinite_subtype_iff.2 fun x ↦ ?_
    by_cases hx : x ∈ W
    · refine ⟨W, hWo.mem_nhds hx, htf.subset ?_⟩
      rintro v ⟨hv | ⟨y, hy, rfl⟩, hvW⟩
      · exact hv
      · exact absurd (singleton_inter_nonempty.1 hvW) hy
    · refine ⟨{x}, (hiso x fun h ↦ hx (hKW h)).mem_nhds rfl, (htf.insert {x}).subset ?_⟩
      rintro v ⟨hv | ⟨y, hy, rfl⟩, hvx⟩
      · exact Or.inr hv
      · obtain ⟨z, hzy, hzx⟩ := hvx
        rw [mem_singleton_iff] at hzy hzx
        subst hzy hzx
        exact Or.inl rfl
  · rintro v (hv | ⟨x, -, rfl⟩)
    · exact ⟨v, htU hv, subset_rfl⟩
    · exact ⟨u x, hu x, singleton_subset_iff.2 (hxu x)⟩


/-- A paracompact space with a dense compact subset is compact. -/
theorem compactSpace_of_dense_compact [ParacompactSpace X] {K : Set X}
    (hk : IsCompact K) (hd : Dense K) : CompactSpace X := by
  classical
  refine ⟨isCompact_of_finite_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨V,hvo,hv,hf,hs⟩ := precise_refinement U ho (univ_subset_iff.mp hc)
  refine ⟨(hf.finite_nonempty_inter_compact hk).toFinset,fun x _ ↦ ?_⟩
  obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hv x
  obtain ⟨y,hy,hy'⟩ := hd.exists_mem_open (hvo i) ⟨x,hi⟩
  exact mem_iUnion₂.mpr ⟨i,
      by simpa using (show (V i ∩ K).Nonempty from ⟨y,hy',hy⟩),hs i hi⟩

/-- The two exceptional points are compact. -/
theorem CrossFan.paracompactSpace : ParacompactSpace CrossFan := by
  apply paracompactSpace_of_compact_and_isolated
    (show IsCompact ({CrossFan.p,CrossFan.q} : Set CrossFan) from (by simp))
  intro x h
  cases x <;> simp_all [CrossFan.open_pt]

/-- The non-isolated copy has its cofinite topology. -/
theorem UltrafilterCofinite.paracompactSpace : ParacompactSpace UltrafilterCofinite := by
  apply paracompactSpace_of_compact_and_isolated (UltrafilterCofinite.compact_core univ)
  rintro (n|n) h
  · exact (h (mem_image_of_mem _ (mem_univ n))).elim
  exact UltrafilterCofinite.open_isolated n

open Filter
namespace ColumnLimitGrid

/-- The grid with its corner is compact and dense, but the full space is not compact. -/
theorem not_paracompactSpace : ¬ParacompactSpace ColumnLimitGrid := by
  intro h
  have ht : Tendsto grid cofinite (𝓝 corner) := tendsto_nhds.mpr fun _ hu ↦ hu.1
  apply not_compactSpace
  apply compactSpace_of_dense_compact ht.isCompact_insert_range_of_cofinite
  rintro (_|n|p)
  · exact subset_closure (mem_insert _ _)
  case grid => exact subset_closure (mem_insert_of_mem _ (mem_range_self p))
  apply mem_closure_iff.mpr
  intro U hu hx
  obtain ⟨i,hi⟩ := (hu.2 _ hx).exists
  exact ⟨_,hi,mem_insert_of_mem _ (mem_range_self _)⟩

end ColumnLimitGrid

namespace Spaces.WilanskyUltrafilterSpace

/-- The naturals with their cofinite limit form a dense compact subspace. -/
theorem not_paracompactSpace : ¬ParacompactSpace Space := by
  intro h
  have ht : Tendsto nat cofinite (𝓝 (tip none)) := tendsto_nhds.mpr fun _ hu ↦ hu none
  apply not_compact
  apply compactSpace_of_dense_compact ht.isCompact_insert_range_of_cofinite
  rintro (n|l)
  · exact subset_closure (mem_insert_of_mem _ (mem_range_self n))
  apply mem_closure_iff.mpr
  intro U hu hx
  have : NeBot (traceFilter l) := by cases l <;> unfold traceFilter <;> infer_instance
  obtain ⟨i,hi⟩ := Filter.nonempty_of_mem (hu l hx)
  exact ⟨nat i,hi,mem_insert_of_mem _ (mem_range_self _)⟩

end Spaces.WilanskyUltrafilterSpace

namespace CodedCylinderSpace

/-- Every neighbourhood of the empty word is dense. -/
theorem not_paracompactSpace : ¬ParacompactSpace Point := by
  intro h
  apply not_weaklyLocallyCompactSpace
  have : CompactSpace Point := by
    refine ⟨isCompact_of_finite_subcover fun U ho hc ↦ ?_⟩
    obtain ⟨V,hvo,hv,hf,hs⟩ := precise_refinement U ho (univ_subset_iff.mp hc)
    obtain ⟨W,hw,hfin⟩ := hf root
    obtain ⟨B,hb,ho',hr⟩ := mem_nhds_iff.mp hw
    refine ⟨hfin.toFinset,fun x _ ↦ ?_⟩
    obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hv x
    obtain ⟨y,hy,hv'⟩ := root_meets ho' hr (hvo i) ⟨x,hi⟩
    exact mem_iUnion₂.mpr ⟨i,
      by simpa using (show (V i ∩ W).Nonempty from ⟨y,hv',hb hy⟩),hs i hi⟩
  infer_instance

end CodedCylinderSpace

end TopologyByExample
