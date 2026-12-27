/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.CollectionwisePairs
import all TopologyByExample.Theorems.CollectionwisePairs
import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Tactic.TypeStar

/-!
# Sobriety under the T₁⁄₂ separation axiom

A closed irreducible set containing an isolated point has it as a generic
point. Otherwise all its points are closed, and separating distinct closed
points suffices to show that there is only one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.THalfSpace

variable {X : Type*} [TopologicalSpace X]

/-- Under T₁⁄₂, disjoint neighbourhoods for distinct closed points suffice for sobriety. -/
theorem sober_of_closed_points (h : THalfSpace X) (hs : ∀ x y : X,
    IsClosed ({x} : Set X) → IsClosed ({y} : Set X) → x ≠ y →
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V) :
    SoberSpace X := by
  have : TDSpace X := h.td
  have : T0Space X := t0Space_of_tdSpace
  refine { sober := ?_ }
  intro F hi hc
  by_cases ho : ∃ x ∈ F, IsOpen ({x} : Set X)
  · obtain ⟨x, hx, hxo⟩ := ho
    refine ⟨x, isGenericPoint_def.mpr (Subset.antisymm
      (closure_minimal (singleton_subset_iff.mpr hx) hc) fun y hy ↦ ?_)⟩
    refine mem_closure_iff.mpr fun V hv hyv ↦ ?_
    obtain ⟨z, _, hzv, hzx⟩ := hi.2 V {x} hv hxo ⟨y, hy, hyv⟩ ⟨x, hx, rfl⟩
    exact ⟨z, hzv, hzx⟩
  have hclosed (x : X) (hx : x ∈ F) : IsClosed ({x} : Set X) :=
    (h x).resolve_left fun hxo ↦ ho ⟨x, hx, hxo⟩
  obtain ⟨x, hx⟩ := hi.1
  refine ⟨x, isGenericPoint_def.mpr ?_⟩
  rw [(hclosed x hx).closure_eq]
  refine Subset.antisymm (singleton_subset_iff.mpr hx) fun y hy ↦ ?_
  by_contra hne
  obtain ⟨U, V, hu, hv, hyu, hxv, hd⟩ := hs y x (hclosed y hy) (hclosed x hx) hne
  obtain ⟨z, _, hzu, hzv⟩ := hi.2 U V hu hv ⟨y, hy, hyu⟩ ⟨x, hx, hxv⟩
  exact disjoint_left.mp hd hzu hzv

/-- Pseudonormal T₁⁄₂ spaces are sober. -/
theorem sober_of_pseudonormal [PseudonormalSpace X] (h : THalfSpace X) : SoberSpace X := by
  refine h.sober_of_closed_points fun x y hx hy hne ↦ ?_
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := PseudonormalSpace.out (countable_singleton x)
    hx hy (disjoint_singleton_left.mpr hne)
  exact ⟨U, V, hu, hv, hxu rfl, hyv rfl, hd⟩

/-- Collectionwise Hausdorff T₁⁄₂ spaces are sober. -/
theorem sober_of_collectionwiseHausdorff [CollectionwiseHausdorffSpace X] (h : THalfSpace X) :
    SoberSpace X :=
  h.sober_of_closed_points fun _ _ ↦ CollectionwiseHausdorffSpace.separate

end TopologyByExample.THalfSpace
