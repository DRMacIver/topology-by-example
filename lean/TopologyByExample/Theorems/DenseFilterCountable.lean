/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseFilterExpansion

/-!
# Expansions by a filter with a countable member

If a maximal filter of dense sets has a countable member `H`, then `H` remains dense in the
expansions by the filter, and it is a countable dispersion set. In the expansion of the whole space
every set disjoint from `H` is closed, so this expansion is countably tight.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DenseFilterExpansion.Data

variable {X : Type*} [TopologicalSpace X] (d : Data X) {H : Set X}

/-- Every set that contains a member of the filter is open in the expansion. -/
theorem isOpen_of_mem_filter {W : Set (d.Space univ)} (hH : H ∈ d.filter)
    (h : d.forget univ ⁻¹' H ⊆ W) : IsOpen W := by
  have := d.open_filter_inter univ isOpen_univ Subset.rfl
    (d.filter.mem_of_superset hH fun x hx ↦ h (a := (d.forget univ).symm x) hx :
      (d.forget univ).symm ⁻¹' W ∈ d.filter)
  rw [univ_inter] at this
  exact this

/-- The expansion is separable if the filter has a countable member. -/
theorem separableSpace_of_countable (s : Set X) (hH : H ∈ d.filter) (hc : H.Countable) :
    SeparableSpace (d.Space s) := by
  refine ⟨d.forget s ⁻¹' H, hc.preimage (d.forget s).injective, ?_⟩
  refine dense_iff_inter_open.2 fun W hW ⟨x, hx⟩ ↦ ?_
  obtain ⟨O, hO, hxO, K, hK, -, -, hsub⟩ := hW x hx
  obtain ⟨y, hy, hyO⟩ := (d.dense_mem (Filter.inter_mem hK hH)).exists_mem_open hO ⟨_, hxO⟩
  exact ⟨(d.forget s).symm y, hsub ⟨hyO, hy.1⟩, hy.2⟩

/-- The expansion is countably tight if the filter has a countable member. -/
theorem countablyTightSpace_of_countable (hH : H ∈ d.filter) (hc : H.Countable) :
    CountablyTightSpace (d.Space univ) := by
  refine ⟨fun A x hx ↦ ?_⟩
  rw [← inter_union_sdiff A (d.forget univ ⁻¹' H), closure_union] at hx
  rcases hx with hx | hx
  · exact ⟨_, inter_subset_left, (hc.preimage (d.forget univ).injective).mono inter_subset_right,
      hx⟩
  · have hcl : IsClosed (A \ d.forget univ ⁻¹' H) :=
      isOpen_compl_iff.1 (d.isOpen_of_mem_filter hH fun y hy hy' ↦ hy'.2 hy)
    rw [hcl.closure_eq] at hx
    exact ⟨{x}, singleton_subset_iff.2 hx.1, countable_singleton x, subset_closure rfl⟩

/-- The expansion has a countable dispersion set if the filter has a countable member. -/
theorem hasCountableDispersionSet_of_countable [T2Space X] [WidelyConnectedSpace X] (s : Set X)
    (hs : d.core ⊆ s) (hH : H ∈ d.filter) (hc : H.Countable) :
    HasCountableDispersionSet (d.Space s) := by
  refine ⟨d.forget s ⁻¹' H, hc.preimage (d.forget s).injective, fun t ht hp ↦ ?_⟩
  by_contra hb
  have : Nonempty X := ⟨d.forget s (Set.not_subsingleton_iff.1 hb).nonempty.some⟩
  obtain ⟨_, ⟨x, hx, rfl⟩, hxH⟩ := (d.dense_mem
    (Filter.inter_mem (d.image_mem_filter_of_preconnected s hs hp hb) hH)).nonempty
  exact ht hx hxH

end TopologyByExample.DenseFilterExpansion.Data
