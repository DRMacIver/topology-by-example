/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointShrinking
import all TopologyByExample.ForbiddenTriples.Games

/-!
# Normality from paracompactness and separation of closed points

In a paracompact space, a closed set can be separated from another set if
each of its points can. Applying this twice reduces normality to separating
points with disjoint closures. In a collectionwise Hausdorff space, it suffices
that every point specialise to a closed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [ParacompactSpace X]

/-- A locally finite refinement lets us combine pointwise separations on a closed set. -/
theorem separatedNhds_of_paracompact {s t : Set X} (hs : IsClosed s)
    (h : ∀ x ∈ s, SeparatedNhds {x} t) : SeparatedNhds s t := by
  have shrink (x : s) : ∃ U : Set X, IsOpen U ∧ x.val ∈ U ∧ Disjoint (closure U) t := by
    obtain ⟨U, V, hu, hv, hx, ht, hd⟩ := h x x.property
    exact ⟨U, hu, hx rfl, (hd.closure_left hv).mono_right ht⟩
  choose U ho hx hd using shrink
  obtain ⟨V, hv, hc, hf, hsub⟩ := precise_refinement_set hs U ho
    (fun x hxs ↦ mem_iUnion.mpr ⟨⟨x, hxs⟩, hx _⟩)
  refine ⟨⋃ i, V i, (closure (⋃ i, V i))ᶜ, isOpen_iUnion hv, isClosed_closure.isOpen_compl,
    hc, ?_, disjoint_compl_right.mono_left subset_closure⟩
  rw [hf.closure_iUnion, compl_iUnion, subset_iInter_iff]
  exact fun i ↦ ((hd i).mono_left (closure_mono (hsub i))).subset_compl_left

namespace CollectionwiseHausdorffSpace

variable [CollectionwiseHausdorffSpace X]

/-- Closed specialisations witness the separation of points with disjoint closures. -/
theorem normal_of_closedPoints
    (h : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X)) :
    NormalSpace X := by
  constructor
  intro s t hs ht hd
  refine separatedNhds_of_paracompact hs fun x hx ↦ SeparatedNhds.symm
    (separatedNhds_of_paracompact ht fun y hy ↦ ?_)
  exact separate_of_closedPoints h (hd.symm.mono
    (closure_minimal (singleton_subset_iff.mpr hy) ht)
    (closure_minimal (singleton_subset_iff.mpr hx) hs))

/-- In the T₀ case compact point closures provide closed specialisations. -/
theorem normal_of_t0 [T0Space X] : NormalSpace X := by
  have : SubmetacompactSpace X := submeta_of_metacompact
  exact normal_of_closedPoints fun x ↦ closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_submetacompact x)

/-- The van Douwen D-space property supplies a closed specialisation of each point. -/
theorem normal_of_dSpace (hd : VanDouwenDSpace X) : NormalSpace X := by
  apply normal_of_closedPoints
  intro x
  obtain ⟨y, hy, hxy⟩ := ForbiddenTriples.closed_specialization X hd x
  exact ⟨y, hxy, hy⟩

end CollectionwiseHausdorffSpace

end TopologyByExample
