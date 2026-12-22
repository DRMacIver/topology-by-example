/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianProductCovers
public import TopologyByExample.Theorems.ArtinianStabilizers
import TopologyByExample.Theorems.ClosedPointCovering
import Mathlib.Tactic.TypeStar

/-!
# Products with unique closed specialisations

Collectionwise Hausdorff Alexandrov spaces have collectionwise
Hausdorff products. A finite T₀ factor with this property also
preserves upper bounds on covering dimension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ProductSeparation

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem closed_left {x : X} {y : Y} (h : IsClosed ({(x, y)} : Set (X × Y))) :
    IsClosed ({x} : Set X) := by
  have h' := h.preimage (show Continuous (fun z : X ↦ (z, y)) from
    continuous_id.prodMk continuous_const)
  rwa [show (fun z : X ↦ (z, y)) ⁻¹' {(x, y)} = {x} by ext; simp] at h'

private theorem closed_right {x : X} {y : Y} (h : IsClosed ({(x, y)} : Set (X × Y))) :
    IsClosed ({y} : Set Y) := by
  have h' := h.preimage (show Continuous (fun z : Y ↦ (x, z)) from
    continuous_const.prodMk continuous_id)
  rwa [show (fun z : Y ↦ (x, z)) ⁻¹' {(x, y)} = {y} by ext; simp] at h'

/-- Least open neighbourhoods of distinct closed points are disjoint. -/
theorem collectionwise_prod [AlexandrovDiscrete X] [AlexandrovDiscrete Y]
    [CollectionwiseHausdorffSpace X] [CollectionwiseHausdorffSpace Y] :
    CollectionwiseHausdorffSpace (X × Y) := by
  refine ⟨fun D hc hd ↦ ⟨fun i ↦ nhdsKer {i.val}, fun _ ↦ isOpen_nhdsKer,
    fun _ ↦ subset_nhdsKer (mem_singleton _), fun i j hij ↦ disjoint_left.mpr ?_⟩⟩
  intro p hi hj
  have h (d : D) : IsClosed ({d.val} : Set (X × Y)) :=
    isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr d.property) hd hc
  obtain ⟨hix, hiy⟩ := specializes_prod.mp (mem_nhdsKer_singleton.mp hi)
  obtain ⟨hjx, hjy⟩ := specializes_prod.mp (mem_nhdsKer_singleton.mp hj)
  exact hij <| Subtype.ext <| Prod.ext
    (PointStabilizers.unique_closed (closed_left (h i)) (closed_left (h j)) hix hjx)
    (PointStabilizers.unique_closed (closed_right (h i)) (closed_right (h j)) hiy hjy)

/-- Pull back a shrinking on each closed vertical line to its clopen component. -/
theorem dimension_of_closed [Finite X] [T0Space X] [CollectionwiseHausdorffSpace X]
    [AlexandrovDiscrete Y] {n : ℕ} (h : CoveringDimLe Y n) :
    CoveringDimLe (X × Y) n := by
  choose f hf hc using fun x : X ↦ closedPoint_of_compact_closure_singleton x
    (Set.toFinite _).isCompact
  have hx (x : X) : x ⤳ f x := specializes_iff_mem_closure.mpr (hf x)
  have eq {x z : X} (h : x ⤳ z) : f x = f z :=
    PointStabilizers.unique_closed (hc x) (hc z) (hx x) (h.trans (hx z))
  intro m U ho hu
  let V (x : X) (i : Fin m) := (fun y : Y ↦ (x, y)) ⁻¹' U i
  have hv (x i) : IsOpen (V x i) :=
    (ho i).preimage (continuous_const.prodMk continuous_id)
  have hvu (x) : ⋃ i, V x i = univ := by simp only [V, ← preimage_iUnion, hu, preimage_univ]
  choose W hw hs hwc hb using fun x ↦ h m (V x) (hv x) (hvu x)
  refine ⟨fun i ↦ {p | p.2 ∈ W (f p.1) i}, ?_, ?_, ?_, fun p ↦ hb (f p.1) p.2⟩
  · intro i
    refine isOpen_iff_forall_specializes.mpr fun p q hpq hq ↦ ?_
    obtain ⟨hp, hy⟩ := specializes_prod.mp hpq
    change p.2 ∈ W (f p.1) i
    rw [eq hp]
    exact hy.mem_open (hw _ _) hq
  · intro i p hp
    have h' : p ⤳ (f p.1, p.2) := specializes_prod.mpr ⟨hx _, specializes_rfl⟩
    exact h'.mem_open (ho i) (hs _ i hp)
  · refine eq_univ_of_forall fun p ↦ ?_
    have hm : p.2 ∈ ⋃ i, W (f p.1) i := (hwc (f p.1)).symm ▸ mem_univ p.2
    obtain ⟨i, hi⟩ := mem_iUnion.mp hm
    exact mem_iUnion.mpr ⟨i, hi⟩

/-- A finite collectionwise Hausdorff T₀ factor preserves dimension at most one. -/
theorem one_of_closed [Finite X] [T0Space X] [CollectionwiseHausdorffSpace X]
    [AlexandrovDiscrete Y] [DimAtMostOneSpace Y] : DimAtMostOneSpace (X × Y) :=
  ⟨dimension_of_closed DimAtMostOneSpace.out⟩

end TopologyByExample.ProductSeparation
