/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Slices.FiniteT0.BundlePart12

/-!
# Unions of finite aspherical open sets meeting at one point

Passing to the subspace given by the union makes the two open sets an
open wedge of finite spaces. Their common point connects the two pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- Two finite path-connected aspherical open sets meeting in a point of a T₀ space
have path-connected aspherical union. -/
theorem aspherical_point_union {X : Type} [TopologicalSpace X] [T0Space X]
    {U V : Set X} {x : X} (hu : IsOpen U) (hv : IsOpen V) (he : U ∩ V = {x})
    (hfu : U.Finite) (hfv : V.Finite) (hU : PathConnectedSpace U) (hV : PathConnectedSpace V)
    (aU : AsphericalSpace U) (aV : AsphericalSpace V) :
    PathConnectedSpace ↥(U ∪ V) ∧ AsphericalSpace ↥(U ∪ V) := by
  have hx : x ∈ U ∩ V := he.symm ▸ mem_singleton x
  have hc : PathConnectedSpace ↥(U ∪ V) := isPathConnected_iff_pathConnectedSpace.mp
    ((isPathConnected_iff_pathConnectedSpace.mpr hU).union
      (isPathConnected_iff_pathConnectedSpace.mpr hV) ⟨x, hx⟩)
  have : Finite ↥(U ∪ V) := (hfu.union hfv).to_subtype
  let r : ↥(U ∪ V) → X := Subtype.val
  have hr : IsEmbedding r := IsEmbedding.subtypeVal
  let p : ↥(U ∪ V) := ⟨x, Or.inl hx.1⟩
  have hw : Wedge.IsOpenWedge (r ⁻¹' U) (r ⁻¹' V) p := by
    refine ⟨hu.preimage hr.continuous, hv.preimage hr.continuous, ?_, ?_⟩
    · rw [← preimage_union]
      exact eq_univ_of_forall fun z ↦ z.property
    · rw [← preimage_inter, he]
      ext z
      change r z = r p ↔ z = p
      exact hr.injective.eq_iff
  have hs : range r = U ∪ V := Subtype.range_val
  have eu := hr.homeomorphOfSubsetRange (s := U) (hs.symm ▸ subset_union_left)
  have ev := hr.homeomorphOfSubsetRange (s := V) (hs.symm ▸ subset_union_right)
  exact ⟨hc, hw.asphericalSpace_iff_finite.mpr
    ⟨(Homeomorph.asphericalSpace_iff eu).mpr aU, (Homeomorph.asphericalSpace_iff ev).mpr aV⟩⟩

end TopologyByExample
