/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarSeparated
public import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Tactic.TypeStar

/-!
# Point star selections and neighbourhoods of closed discrete sets

An open cover can force a point selection to meet a prescribed
neighbourhood of each point of a closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

/-- Countable extent gives a countable star selection which is closed and discrete. -/
theorem closed_discrete_selection [T1Space X]
    (h : ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A)) (𝒰 : Set (Set X))
    (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = univ) :
    ∃ D : Set X, D.Countable ∧ IsClosed D ∧ IsDiscrete D ∧ star D 𝒰 = univ := by
  obtain ⟨D, hd, he⟩ := exists_separated_star hc
  have hh := separated_isClosed ho hc hd
  have hi := separated_isDiscrete ho hc hd
  exact ⟨D, countableExtent_iff.mp h D hh hi, hh, hi, he⟩

/-- Countable extent suffices for the point-selection form of star-Lindelöfness. -/
theorem StronglyStarLindelof.of_countableExtent [T1Space X]
    (h : ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A)) : StronglyStarLindelof X := by
  intro 𝒰 ho hc
  obtain ⟨D, hd, _, _, he⟩ := closed_discrete_selection h 𝒰 ho hc
  exact ⟨D, hd, he⟩

/-- A point selection can be forced to meet all the assigned open neighbourhoods. -/
theorem PointStar.hit_discrete (h : PointStar b X) {D : Set X} (hc : IsClosed D)
    (hd : IsDiscrete D) {f : ι → X} (hi : Function.Injective f) (hf : ∀ i, f i ∈ D)
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hm : ∀ i, f i ∈ U i) :
    ∃ A : Set X, b.Small A ∧ ∀ i, (A ∩ U i).Nonempty := by
  have hr : IsClosed (range f) :=
    isClosed_of_subset_discrete_closed (range_subset_iff.mpr hf) hd hc
  choose V hv he using fun i ↦ isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ (hf i)
  let W (i : ι) := U i ∩ V i
  have hw (i : ι) : f i ∈ W i := by
    have ht : f i ∈ V i ∩ D := (he i).symm ▸ mem_singleton _
    exact ⟨hm i, ht.1⟩
  let 𝒰 := insert (range f)ᶜ (range W)
  have hopen : ∀ V ∈ 𝒰, IsOpen V := by
    rintro _ (rfl | ⟨i, rfl⟩)
    · exact hr.isOpen_compl
    exact (ho i).inter (hv i)
  have hcov : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range f
    · obtain ⟨i, rfl⟩ := hx
      exact mem_sUnion.mpr ⟨_, .inr (mem_range_self i), hw i⟩
    exact mem_sUnion.mpr ⟨_, .inl rfl, hx⟩
  obtain ⟨A, ha, hstar⟩ := h 𝒰 hopen hcov
  refine ⟨A, ha, fun i ↦ ?_⟩
  obtain ⟨S, hs, hmi, hn⟩ :=
    mem_star.mp (hstar.symm ▸ mem_univ (f i) : f i ∈ star A 𝒰)
  rcases hs with rfl | ⟨j, rfl⟩
  · exact (hmi (mem_range_self i)).elim
  have he' : f i ∈ V j ∩ D := ⟨hmi.2, hf i⟩
  rw [he j] at he'
  obtain rfl := hi he'
  obtain ⟨x, hx, hxu⟩ := hn
  exact ⟨x, hx, hxu.1⟩

end TopologyByExample.StarCover
