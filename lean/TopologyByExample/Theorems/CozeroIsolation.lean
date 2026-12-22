/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.Connectedness
import all TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.CountableChainCondition
import Mathlib.Tactic.TypeStar

/-!
# Isolated points and cozero complements

In a cozero complemented space a cozero set missing an isolated point
has closure disjoint from the entire class of points indistinguishable
from that point by continuous real functions. Thus the union of these
cozero sets contains the closure of every countable subset of itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CozeroIsolation

variable {X : Type*} [TopologicalSpace X] {x : X} {U : Set X}

private def apart (x : X) : Set X := {y | ∃ U : Set X, IsCozero U ∧ x ∉ U ∧ y ∈ U}

private theorem isOpen_apart (x : X) : IsOpen (apart x) := by
  rw [isOpen_iff_mem_nhds]
  rintro y ⟨U, hu, hx, hy⟩
  exact mem_of_superset (hu.isOpen.mem_nhds hy) fun z hz ↦ ⟨U, hu, hx, hz⟩

private theorem difference (x : X) (hu : IsCozero U) (hx : x ∈ U) : Uᶜ ⊆ apart x := by
  obtain ⟨f, rfl⟩ := cozero_repr hu
  let g := f - ContinuousMap.const X (f x)
  intro y hy
  refine ⟨_, cozero_ne g, ?_, ?_⟩
  · simp [g]
  · have he : f y = 0 := not_not.mp hy
    change f y - f x ≠ 0
    exact sub_ne_zero.mpr (by rw [he]; exact Ne.symm hx)

private theorem of_empty (he : apart x = ∅) : BasicallyDisconnectedSpace X := by
  constructor
  intro V hv
  by_cases hx : x ∈ V
  · have h : Vᶜ = ∅ := eq_empty_of_subset_empty (he ▸ difference x hv hx)
    have heq : V = univ := eq_univ_of_forall fun y ↦ by
      by_contra hy
      have : y ∈ Vᶜ := hy
      rw [h] at this
      exact this
    rw [heq, closure_univ]
    exact isOpen_univ
  · have h : V ⊆ apart x := fun y hy ↦ ⟨V, hv, hx, hy⟩
    rw [he] at h
    rw [eq_empty_of_subset_empty h, closure_empty]
    exact isOpen_empty

private theorem misses (x : X) : x ∉ apart x := fun ⟨_, _, hx, hx'⟩ ↦ hx hx'

variable [CozeroComplementedSpace X]

private theorem closure_subset_apart (ho : IsOpen ({x} : Set X))
    (hu : IsCozero U) (hx : x ∉ U) : closure U ⊆ apart x := by
  obtain ⟨V, hv, hd, he⟩ := CozeroComplementedSpace.out U hu
  obtain ⟨y, hy, h⟩ := he.inter_open_nonempty _ ho (singleton_nonempty x)
  obtain rfl : y = x := hy
  apply Subset.trans _ (difference _ hv (h.resolve_left hx))
  exact closure_minimal (disjoint_left.mp hd) hv.isOpen.isClosed_compl

/-- The union of the cozero sets missing an isolated point contains
the closure of each countable subset of the union. -/
theorem closure_countable (ho : IsOpen ({x} : Set X)) {A : Set X} (ha : A.Countable)
    (hs : ∀ a ∈ A, ∃ U : Set X, IsCozero U ∧ x ∉ U ∧ a ∈ U) :
    ∀ a ∈ closure A, ∃ U : Set X, IsCozero U ∧ x ∉ U ∧ a ∈ U := by
  choose U hu hx hm using fun a : A ↦ hs a a.property
  have := ha.to_subtype
  have hsub : A ⊆ ⋃₀ range U := fun a h ↦
    mem_sUnion.mpr ⟨_, mem_range_self (⟨a, h⟩ : A), hm ⟨a, h⟩⟩
  refine (closure_mono hsub).trans (closure_subset_apart ho
    (isCozero_sUnion (countable_range _) (forall_mem_range.mpr hu)) ?_)
  rintro ⟨_, ⟨a, rfl⟩, h⟩
  exact hx a h

omit [CozeroComplementedSpace X] in
private theorem of_closed [PreconnectedSpace X] (hc : IsClosed (apart x)) :
    BasicallyDisconnectedSpace X := by
  apply of_empty (x := x)
  by_contra h
  have he : apart x = univ := IsClopen.eq_univ ⟨hc, isOpen_apart x⟩ (ne_empty_iff_nonempty.mp h)
  exact misses x (he.symm ▸ mem_univ x)

variable [HasIsolatedPoint X]

/-- Countable tightness makes the union of all cozero sets missing an
isolated point clopen. In a connected space that union must be empty. -/
theorem of_countableTightness [CountablyTightSpace X] [PreconnectedSpace X] :
    BasicallyDisconnectedSpace X := by
  obtain ⟨x, ho⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  have hc : IsClosed (apart x) := by
    apply isClosed_of_closure_subset
    intro y hy
    obtain ⟨C, hs, hC, h⟩ := CountablyTightSpace.out _ _ hy
    exact closure_countable ho hC (fun _ ha ↦ hs ha) y h
  exact of_closed hc

/-- A countable family of cozero sets already covers a dense subset
of their union under the countable chain condition. -/
theorem of_ccc [PreconnectedSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : BasicallyDisconnectedSpace X := by
  obtain ⟨x, ho⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  let Y := apart x
  have : WeaklyLindelofSpace Y := WeaklyLindelofSpace.of_ccc
    (ccc_of_isOpenEmbedding (isOpen_apart x).isOpenEmbedding_subtypeVal hccc)
  choose U hu hx hm using fun y : Y ↦ show ∃ U : Set X, IsCozero U ∧ x ∉ U ∧ y.val ∈ U from
    y.property
  obtain ⟨J, hj, hd⟩ := WeaklyLindelofSpace.elim (fun y : Y ↦ (Subtype.val : Y → X) ⁻¹' U y)
    (fun y ↦ (hu y).isOpen.preimage continuous_subtypeVal) (fun y ↦ ⟨y, hm y⟩)
  have hs : Y ⊆ closure (⋃₀ (U '' J)) := by
    intro y hy
    refine mem_closure_iff.mpr fun O hop hyo ↦ ?_
    obtain ⟨z, hz, hz'⟩ := hd.inter_open_nonempty _
      (hop.preimage (continuous_subtypeVal (p := (· ∈ Y)))) ⟨⟨y, hy⟩, hyo⟩
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp hz'
    exact ⟨z, hz, mem_sUnion.mpr ⟨U i, mem_image_of_mem U hi, hzi⟩⟩
  have hco : IsCozero (⋃₀ (U '' J)) := isCozero_sUnion (hj.image U)
    (forall_mem_image.mpr fun i _ ↦ hu i)
  have hv : x ∉ ⋃₀ (U '' J) := by
    rintro ⟨_, ⟨i, _, rfl⟩, h⟩
    exact hx i h
  have he := hs.antisymm (closure_subset_apart ho hco hv)
  apply of_closed (x := x)
  change IsClosed Y
  rw [he]
  exact isClosed_closure

omit [HasIsolatedPoint X] in
private theorem not_apart_of_joined (ho : IsOpen ({x} : Set X)) {y : X} (h : Joined x y) :
    y ∉ apart x := by
  have hc : IsSeqClosed (apart x) := by
    intro u y hu hy
    apply closure_countable ho (countable_range u) _ y (mem_closure_of_tendsto hy
      (Eventually.of_forall fun n ↦ mem_range_self n))
    rintro _ ⟨n, rfl⟩
    exact hu n
  intro hy
  obtain ⟨p⟩ := h
  have hcl : IsClopen (p ⁻¹' apart x) :=
    ⟨isSeqClosed_iff_isClosed.mp (hc.preimage p.continuous.seqContinuous),
      (isOpen_apart x).preimage p.continuous⟩
  have he := hcl.eq_univ ⟨1, show p 1 ∈ apart x by rwa [p.target]⟩
  have hm : p 0 ∈ apart x := show 0 ∈ p ⁻¹' apart x from he.symm ▸ mem_univ _
  rw [p.source] at hm
  exact misses x hm

omit [HasIsolatedPoint X] in
/-- Continuous real functions are constant along paths from an isolated point. -/
theorem eq_of_joined (ho : IsOpen ({x} : Set X)) {y : X} (h : Joined x y)
    (f : C(X, ℝ)) : f y = f x := by
  by_contra hn
  exact not_apart_of_joined ho h
    ⟨_, cozero_ne (f - ContinuousMap.const X (f x)), by simp, sub_ne_zero.mpr hn⟩

/-- On any path starting at the isolated point, every cozero set
missing the point misses the whole path. -/
theorem of_paths [PathPreconnectedSpace X] : BasicallyDisconnectedSpace X := by
  obtain ⟨x, ho⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact of_empty (x := x) (eq_empty_iff_forall_notMem.mpr fun y ↦
    not_apart_of_joined ho (PathPreconnectedSpace.joined x y))

end TopologyByExample.CozeroIsolation
