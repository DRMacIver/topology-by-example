/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.GridProperties

/-!
# Helpers: splitting infinite sets, and sequential discreteness from thinning

Two elementary facts used by several examples.

* An infinite set contains an infinite subset that does not belong to a given ultrafilter: split
  the set into two disjoint infinite halves, and the ultrafilter contains at most one of them.
* A `T₁` space in which every point has, for each infinite set, an open neighbourhood missing
  infinitely many of its points is sequentially discrete.

The declarations are in the namespace `TopologyByExample.InfiniteThinning`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.InfiniteThinning

/-- An infinite set is the union of two disjoint infinite subsets (we only need the two
subsets). -/
theorem exists_disjoint_infinite_subsets {α : Type*} {R : Set α} (hR : R.Infinite) :
    ∃ R₁ ⊆ R, ∃ R₂ ⊆ R, R₁.Infinite ∧ R₂.Infinite ∧ Disjoint R₁ R₂ := by
  let e := hR.natEmbedding R
  have he : Function.Injective fun k : ℕ ↦ (e k : α) :=
    Subtype.val_injective.comp e.injective
  refine ⟨range fun k ↦ (e (2 * k) : α), ?_, range fun k ↦ (e (2 * k + 1) : α), ?_,
    infinite_range_of_injective (he.comp fun a b h ↦ by simpa using h),
    infinite_range_of_injective (he.comp fun a b h ↦ by simpa using h), ?_⟩
  · rintro _ ⟨k, rfl⟩; exact (e _).property
  · rintro _ ⟨k, rfl⟩; exact (e _).property
  · rw [disjoint_iff_forall_ne]
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
    have := he h
    omega

/-- An infinite set has an infinite subset outside a given ultrafilter. -/
theorem exists_infinite_subset_notMem {α : Type*} {R : Set α} (hR : R.Infinite)
    (u : Ultrafilter α) : ∃ H ⊆ R, H.Infinite ∧ H ∉ u := by
  obtain ⟨R₁, h₁, R₂, h₂, hi₁, hi₂, hd⟩ := exists_disjoint_infinite_subsets hR
  by_cases hm : R₁ ∈ u
  · refine ⟨R₂, h₂, hi₂, fun hm₂ ↦ ?_⟩
    have h := inter_mem hm hm₂
    rw [hd.inter_eq] at h
    exact u.empty_notMem h
  · exact ⟨R₁, h₁, hi₁, hm⟩

/-- An infinite set has an infinite subset outside two given ultrafilters. -/
theorem exists_infinite_subset_notMem₂ {α : Type*} {R : Set α} (hR : R.Infinite)
    (u v : Ultrafilter α) : ∃ H ⊆ R, H.Infinite ∧ H ∉ u ∧ H ∉ v := by
  obtain ⟨H₁, h₁, hi₁, hu⟩ := exists_infinite_subset_notMem hR u
  obtain ⟨H₂, h₂, hi₂, hv⟩ := exists_infinite_subset_notMem hi₁ v
  exact ⟨H₂, h₂.trans h₁, hi₂, fun h ↦ hu (mem_of_superset h h₂), hv⟩

variable {X : Type*} [TopologicalSpace X]

/-- A `T₁` space is sequentially discrete if every point has, for each infinite set, an open
neighbourhood missing infinitely many of its points. -/
theorem sequentiallyDiscreteSpace_of_thinning [T1Space X] (hT : ∀ A : Set X, A.Infinite → ∀ x : X,
      ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (A \ U).Infinite) :
    SequentiallyDiscreteSpace X := by
  refine ⟨fun u x hu ↦ ?_⟩
  by_contra hne
  rw [not_eventually] at hne
  have hN : {n | u n ≠ x}.Infinite := Nat.frequently_atTop_iff_infinite.1 hne
  set A := u '' {n | u n ≠ x}
  by_cases hA : A.Finite
  · have hxA : x ∉ A := by rintro ⟨n, hn, h⟩; exact hn h
    have hev := hu (hA.isClosed.isOpen_compl.mem_nhds hxA)
    rw [← Nat.cofinite_eq_atTop] at hev
    refine hN (hev.subset fun n hn ↦ ?_)
    exact fun h ↦ h ⟨n, hn, rfl⟩
  · obtain ⟨U, hU, hxU, hAU⟩ := hT A hA x
    have hev := hu (hU.mem_nhds hxU)
    rw [← Nat.cofinite_eq_atTop] at hev
    have hsub : A \ U ⊆ u '' {n | u n ∉ U} := by
      rintro y ⟨⟨n, -, rfl⟩, h⟩
      exact ⟨n, h, rfl⟩
    exact hAU ((hev.image u).subset hsub)

end TopologyByExample.InfiniteThinning
