/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.NodecDensePart
public import TopologyByExample.Theorems.SeparationMore

/-!
# Regular open separation in nodec spaces

When all retracts are closed, distinct points can be separated by a
regular open neighbourhood of either one. The retraction identifying
one point with another tests the closure of open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

private theorem open_insert (h : NodecSpace X) {U : Set X} (hu : IsOpen U) {y : X}
    (hy : y ∈ interior (closure U)) : IsOpen (insert y U) := by
  have hn : IsNowhereDense (frontier U) := by
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier hu.isClosed_compl)
  have he : insert y U = interior (closure U) \ (frontier U \ {y}) := by
    rw [hu.frontier_eq]
    ext z
    have hi : U ⊆ interior (closure U) := interior_maximal subset_closure hu
    have hc : interior (closure U) ⊆ closure U := interior_subset
    simp only [mem_insert_iff, mem_sdiff, mem_singleton_iff]
    exact ⟨fun hz ↦ hz.elim (fun hzy ↦ ⟨hzy.symm ▸ hy, fun k ↦ k.2 hzy⟩)
      (fun hzU ↦ ⟨hi hzU, fun k ↦ k.1.2 hzU⟩), fun hz ↦
      or_iff_not_imp_left.mpr fun hne ↦ Classical.byContradiction fun hm ↦
        hz.2 ⟨⟨hc hz.1, hm⟩, hne⟩⟩
  rw [he]
  exact isOpen_interior.sdiff (h _ (hn.mono sdiff_subset))

/-- Every nodec space with closed retracts is semi-Hausdorff. -/
theorem semiHausdorff_of_closedRetracts [ClosedRetracts X] (h : NodecSpace X) :
    SemiHausdorffSpace X := by
  classical
  have : T1Space X := t1_of_closedRetracts
  constructor
  intro x y hxy
  by_contra hn
  have hr (U : Set X) (hu : IsOpen U) (hx : x ∈ U) : y ∈ interior (closure U) :=
    Classical.byContradiction fun hy ↦ hn ⟨_, isRegularOpen_interior_closure U,
      interior_maximal subset_closure hu hx, hy⟩
  let r (z : X) := if z = y then x else z
  have hc : Continuous r := by
    rw [continuous_def]
    intro U hu
    by_cases hx : x ∈ U
    · have he : r ⁻¹' U = insert y U := by
        ext z
        by_cases hz : z = y <;> simp [r, hz, hx]
      rw [he]
      exact h.open_insert hu (hr U hu hx)
    have he : r ⁻¹' U = U \ {y} := by
      ext z
      by_cases hz : z = y <;> simp [r, hz, hx]
    rw [he]
    exact hu.sdiff isClosed_singleton
  have hf : IsClosed ({y}ᶜ : Set X) := by
    refine ClosedRetracts.out _ r hc (fun z ↦ ?_) (fun z hz ↦ ?_)
    · by_cases hz : z = y <;> simp [r, hz, hxy]
    · exact ite_eq_right (show z ≠ y from hz)
  have ho : IsClopen ({y}ᶜ : Set X) := ⟨hf, isClosed_singleton.isOpen_compl⟩
  exact hn ⟨{y}ᶜ, isRegularOpen_iff.mpr (by rw [ho.1.closure_eq, ho.2.interior_eq]), hxy,
    fun k ↦ k rfl⟩

/-- A hyperconnected open neighbourhood in a semi-Hausdorff space is a singleton. -/
theorem isolated_of_mem_part [SemiHausdorffSpace X] {x : X} (hx : x ∈ hyperconnectedPart X) :
    IsOpen ({x} : Set X) := by
  obtain ⟨V, hv, hxv, hp⟩ := hx
  have he : V = {x} := by
    refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr hxv)
    by_contra hn
    obtain ⟨U, hu, hxu, hyu⟩ := SemiHausdorffSpace.out (Ne.symm (show y ≠ x from hn))
    have hs : V ⊆ closure U :=
      (subset_closure_inter_of_isPreirreducible_of_isOpen hp hu.isOpen ⟨x, hxv, hxu⟩).trans
        (closure_mono inter_subset_right)
    exact hyu ((isRegularOpen_iff.mp hu).subset (interior_maximal hs hv hy))
  exact he ▸ hv

/-- Semi-Hausdorff compactly coherent nodec spaces have dense isolated points. -/
theorem denseIsolated_of_semiHausdorff [CompactlyCoherentSpace X] [SemiHausdorffSpace X]
    (h : NodecSpace X) : DenseIsolatedPoints X :=
  h.dense_part.mono fun _ hx ↦ isolated_of_mem_part hx

end TopologyByExample.NodecSpace
