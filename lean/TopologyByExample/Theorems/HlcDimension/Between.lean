/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Shrink
import Mathlib.Tactic.TypeStar

/-!
# Passing between two disjoint closed sets

In a crossing with two disjoint closed obstacles, find a connected
open part avoiding both, with a contact at each obstacle. If an
obstacle need not be reached one can use the chosen end instead.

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

private theorem first_obstacle (h : Hereditary X) (hu : IsOpen U) (hc : IsConnected U)
    (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B)
    (hx : x ∈ U \ B) (hy : y ∈ U \ A) :
    ∃ D : Set X, IsOpen D ∧ IsConnected D ∧ x ∈ D ∧ D ⊆ U \ B ∧
      ∃ W : Set X, IsConnected W ∧ W ⊆ D \ A ∧ (y ∈ W ∨ (closure W ∩ B).Nonempty) := by
  by_cases hn : (U ∩ B).Nonempty
  · let D := connectedComponentIn (U \ B) x
    have ho : IsOpen D := (hu.sdiff hb).connectedComponentIn
    have hd' : IsConnected D := isConnected_connectedComponentIn_iff.mpr hx
    have hs : D ⊆ U \ B := connectedComponentIn_subset _ _
    obtain ⟨b, ⟨_, hbb⟩, hm⟩ := component_touches hu hc hb hn hx
    obtain ⟨W, -, hw, hw', he⟩ := h.approach ho hd' hm (fun h' ↦ (hs h').2 hbb)
      ha.isOpen_compl (disjoint_left.mp hd.symm hbb)
    exact ⟨D, ho, hd', mem_connectedComponentIn hx, hs, W, hw, hw', .inr ⟨b, he, hbb⟩⟩
  · exact ⟨U, hu, hc, hx.1, fun _ hm ↦ ⟨hm, fun e ↦ hn ⟨_, hm, e⟩⟩,
      {y}, isConnected_singleton, singleton_subset_iff.mpr hy, Or.inl rfl⟩

/-- Find the open part of a detour through the complement of two
obstacles, ending either at an obstacle or at the specified end point. -/
theorem Hereditary.between (h : Hereditary X) (hu : IsOpen U) (hc : IsConnected U)
    (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B)
    (hx : x ∈ U \ B) (hy : y ∈ U \ A) :
    ∃ H : Set X, IsOpen H ∧ IsConnected H ∧ H ⊆ U ∧ Disjoint H A ∧ Disjoint H B ∧
      (x ∈ H ∨ (closure H ∩ A).Nonempty) ∧ (y ∈ H ∨ (closure H ∩ B).Nonempty) := by
  obtain ⟨D, ho, hd', hxd, hs, W, hw, hws, he⟩ := first_obstacle h hu hc ha hb hd hx hy
  obtain ⟨p, hp⟩ := hw.1
  let H := connectedComponentIn (D \ A) p
  have hsub : H ⊆ D \ A := connectedComponentIn_subset _ _
  have hwh : W ⊆ H := hw.2.subset_connectedComponentIn hp hws
  refine ⟨H, (ho.sdiff ha).connectedComponentIn, isConnected_connectedComponentIn_iff.mpr (hws hp),
    fun _ hm ↦ (hs (hsub hm).1).1, disjoint_left.mpr fun _ hm ↦ (hsub hm).2,
    disjoint_left.mpr fun _ hm ↦ (hs (hsub hm).1).2, ?_, ?_⟩
  · by_cases hn : (D ∩ A).Nonempty
    · obtain ⟨a, ha', hac⟩ := component_touches ho hd' ha hn (hws hp)
      exact Or.inr ⟨a, hac, ha'.2⟩
    · have hm : D ⊆ D \ A := fun _ e ↦ ⟨e, fun e' ↦ hn ⟨_, e, e'⟩⟩
      exact Or.inl (hd'.2.subset_connectedComponentIn (hws hp).1 hm hxd)
  · exact he.imp (@hwh _) (fun hn ↦ hn.mono (inter_subset_inter_left _ (closure_mono hwh)))

end TopologyByExample.HlcDimension
