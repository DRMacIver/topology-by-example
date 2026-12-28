/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Hereditary
public import Mathlib.Topology.Separation.Regular
import Mathlib.Tactic.TypeStar

/-!
# Shrinking connected open sets and approaching a boundary point

Inside a connected open set of a regular locally connected space,
one can shrink to keep a prescribed pair of points. Under hereditary
local connectedness a boundary point can also be approached through
one component of any sufficiently small open part.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B U V : Set X} {x y : X}

variable [LocallyConnectedSpace X]

/-- A connected open subdomain accumulating at x can be found
inside any neighborhood of x. -/
theorem Hereditary.approach (h : Hereditary X) (ha : IsOpen A) (hc : IsConnected A)
    (hx : x ∈ closure A) (hn : x ∉ A) (hu : IsOpen U) (hxu : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ IsConnected V ∧ V ⊆ A ∩ U ∧ x ∈ closure V := by
  obtain ⟨W, hw, hxw, hwu, hwc⟩ :=
    h.shrink (connected_insert hc hx) (mem_insert _ _) hu hxu
  obtain ⟨z, hzw, hza⟩ := mem_closure_iff.mp hx _ hw hxw
  have hz : z ∈ A ∩ W := ⟨hza, hzw⟩
  let C := connectedComponentIn (A ∩ W) z
  have hC : IsOpen C := (ha.inter hw).connectedComponentIn
  refine ⟨C, hC, isConnected_connectedComponentIn_iff.mpr hz,
    (connectedComponentIn_subset _ _).trans (inter_subset_inter_right _ hwu), ?_⟩
  by_contra he
  have hs : closure C ∩ (insert x A ∩ W) ⊆ C := by
    rintro t ⟨ht, (rfl | ht'), htw⟩
    · exact (he ht).elim
    · exact mem_component_of_closure ht ⟨ht', htw⟩
  have hs' := hwc.2.subset_of_closure_inter_subset hC
    ⟨z, ⟨Or.inr hza, hzw⟩, mem_connectedComponentIn hz⟩ hs
  exact hn (connectedComponentIn_subset _ _ (hs' ⟨mem_insert _ _, hxw⟩)).1

variable [RegularSpace X]

/-- A connected neighborhood with closure inside a given open set. -/
theorem shrink_point (hu : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ IsConnected V ∧ x ∈ V ∧ closure V ⊆ U := by
  obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
  have hm := mem_interior_iff_mem_nhds.mpr hk
  refine ⟨_, isOpen_interior.connectedComponentIn, isConnected_connectedComponentIn_iff.mpr hm,
    mem_connectedComponentIn hm, ?_⟩
  exact (closure_minimal ((connectedComponentIn_subset _ _).trans interior_subset) hc).trans hs

/-- A connected neighborhood of two points with closure still in the
prescribed connected open set. -/
theorem shrink_pair (hu : IsOpen U) (hc : IsConnected U) (hx : x ∈ U) (hy : y ∈ U) :
    ∃ V : Set X, IsOpen V ∧ IsConnected V ∧ x ∈ V ∧ y ∈ V ∧ closure V ⊆ U := by
  let R := {z | ∃ V : Set X, IsOpen V ∧ IsConnected V ∧ x ∈ V ∧ z ∈ V ∧ closure V ⊆ U}
  have ho : IsOpen R := by
    rw [isOpen_iff_mem_nhds]
    rintro z ⟨V, hv, hv', hxv, hzv, hs⟩
    exact mem_of_superset (hv.mem_nhds hzv) fun _ h ↦ ⟨V, hv, hv', hxv, h, hs⟩
  obtain ⟨V, hv, hv', hxv, hvu⟩ := shrink_point hu hx
  refine hc.2.subset_of_closure_inter_subset ho
    ⟨x, hx, V, hv, hv', hxv, hxv, hvu⟩ ?_ hy
  intro z hz
  obtain ⟨W, hw, hw', hzw, hwu⟩ := shrink_point hu hz.2
  obtain ⟨p, hpw, T, ht, ht', hxt, hpt, htu⟩ := mem_closure_iff.mp hz.1 W hw hzw
  exact ⟨T ∪ W, ht.union hw, ht'.union ⟨p, hpt, hpw⟩ hw', Or.inl hxt, Or.inr hzw,
    by rw [closure_union]; exact union_subset htu hwu⟩

/-- Two points can be joined by a closed connected set in the domain. -/
theorem closed_pair (hu : IsOpen U) (hc : IsConnected U) (hx : x ∈ U) (hy : y ∈ U) :
    ∃ K : Set X, IsClosed K ∧ IsConnected K ∧ x ∈ K ∧ y ∈ K ∧ K ⊆ U := by
  obtain ⟨V, -, hv, hxv, hyv, hs⟩ := shrink_pair hu hc hx hy
  exact ⟨_, isClosed_closure, hv.closure, subset_closure hxv, subset_closure hyv, hs⟩

end TopologyByExample.HlcDimension
