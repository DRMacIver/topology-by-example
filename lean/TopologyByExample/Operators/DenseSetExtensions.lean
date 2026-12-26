/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Operators.SparseTwin001
import Mathlib.Tactic.TypeStar

/-!
# Isolation and resolvability in the open and closed extensions

In the closed extension the new point is isolated and dense. In the open
extension every old singleton fails to be closed. These observations give
sharp criteria for submaximality and T₁⁄₂.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A space containing a dense resolvable subspace is resolvable. -/
theorem ResolvableSpace.map {f : X → Y} (hi : Function.Injective f)
    (hc : Continuous f) (hd : DenseRange f) (h : ResolvableSpace X) : ResolvableSpace Y := by
  obtain ⟨A, B, ha, hb, hab⟩ := h
  refine ⟨f '' A, f '' B, hd.dense_of_mapsTo hc ha (mapsTo_image _ _),
    hd.dense_of_mapsTo hc hb (mapsTo_image _ _), disjoint_left.mpr ?_⟩
  rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
  exact disjoint_left.mp hab hx (hi he ▸ hy)

namespace ClosedExtension

/-- The new point alone is both isolated and dense. -/
theorem denseIsolated : DenseIsolatedPoints (ClosedExtension X) :=
  dense_singleton_point.mono (singleton_subset_iff.mpr isOpen_singleton_point)

/-- The closed extension is nodec precisely for a discrete base. -/
theorem nodec_iff : NodecSpace (ClosedExtension X) ↔ DiscreteTopology X := by
  constructor
  · intro h
    refine discreteTopology_iff_forall_isOpen.mpr fun A ↦ isClosed_compl_iff.mp ?_
    rw [← preimage_some_image_some Aᶜ]
    apply IsClosed.preimage continuous_some
    apply h
    exact (denseIsolated.nowhereDense_compl dense_singleton_point).mono
      ((image_subset_range _ _).trans range_some.le)
  intro h A ha
  have hp : point ∉ A := fun hp ↦ isNowhereDense_iff_forall_notMem_nhds.mp ha point hp
    (Filter.mem_of_superset (isOpen_singleton_point.mem_nhds (mem_singleton _))
      (singleton_subset_iff.mpr (subset_closure hp)))
  have he : some '' (some ⁻¹' A) = A := by
    rw [image_preimage_eq_inter_range, range_some, inter_eq_left]
    exact fun z hz he ↦ hp (mem_singleton_iff.mp he ▸ hz)
  rw [← he]
  exact isClosedEmbedding_some.isClosedMap _ (isClosed_discrete _)

/-- The closed extension is submaximal precisely for a discrete base. -/
theorem submaximal_iff : SubmaximalSpace (ClosedExtension X) ↔ DiscreteTopology X :=
  ⟨fun h ↦ nodec_iff.mp h.nodec, fun h ↦ (nodec_iff.mpr h).submaximal denseIsolated⟩

/-- The closed extension is T₁⁄₂ precisely for a T₁ base. -/
theorem tHalf_iff : THalfSpace (ClosedExtension X) ↔ T1Space X := by
  constructor
  · intro h
    refine ⟨fun x ↦ ?_⟩
    have hc := (h (some x)).resolve_left fun ho ↦ point_ne_some x
      (point_mem_of_isOpen ho (singleton_nonempty _))
    rw [← preimage_some_image_some {x}, image_singleton]
    exact hc.preimage continuous_some
  intro h z
  cases z with
  | point => exact Or.inl isOpen_singleton_point
  | coe x =>
    right
    rw [← image_singleton]
    exact isClosedEmbedding_some.isClosedMap _ isClosed_singleton

end ClosedExtension

namespace OpenExtension

/-- A nonempty space is open and dense in its open extension. -/
theorem denseIsolated_iff [Nonempty X] :
    DenseIsolatedPoints (OpenExtension X) ↔ DenseIsolatedPoints X :=
  ⟨DenseIsolatedPoints.of_isOpenEmbedding isOpenEmbedding_some,
    DenseIsolatedPoints.map continuous_some isOpenMap_some denseRange_some⟩

/-- Resolvability is unchanged on taking an open extension of a nonempty space. -/
theorem resolvable_iff [Nonempty X] :
    ResolvableSpace (OpenExtension X) ↔ ResolvableSpace X :=
  ⟨ResolvableSpace.of_isOpenMap isOpenMap_some,
    ResolvableSpace.map some_injective continuous_some denseRange_some⟩

/-- The open extension is T₁⁄₂ precisely for a discrete base. -/
theorem tHalf_iff : THalfSpace (OpenExtension X) ↔ DiscreteTopology X := by
  constructor
  · intro h
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    have ho := (h (some x)).resolve_right fun hc ↦ point_ne_some x
      (point_mem_of_isClosed hc (singleton_nonempty _))
    rw [← preimage_some_image_some {x}, image_singleton]
    exact ho.preimage continuous_some
  intro h z
  cases z with
  | point => exact Or.inr isClosed_singleton_point
  | coe x =>
    left
    rw [← image_singleton]
    exact isOpen_image_some (isOpen_discrete _)

/-- A discrete space has a submaximal open extension. -/
theorem submaximal_iff : SubmaximalSpace (OpenExtension X) ↔ DiscreteTopology X := by
  refine ⟨fun h ↦ tHalf_iff.mp h.tHalf, fun h A ha ↦ isOpen_iff.mpr
    ⟨isOpen_discrete _, fun hp ↦ eq_univ_of_forall ?_⟩⟩
  intro z
  cases z with
  | point => exact hp
  | coe x =>
    apply ha.mem_of_isOpen_singleton
    rw [← image_singleton]
    exact isOpen_image_some (isOpen_discrete _)

end OpenExtension

end TopologyByExample
