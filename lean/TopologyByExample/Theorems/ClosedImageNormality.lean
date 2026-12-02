/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Separation.Regular

/-!
# Normality of closed images and restrictions of compact maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed continuous surjection from a normal space has normal codomain. -/
theorem normalSpace_of_closed_continuous_surjective [NormalSpace X]
    {f : X → Y} (hc : Continuous f) (hf : IsClosedMap f) (hs : Function.Surjective f) :
    NormalSpace Y := by
  refine ⟨fun S T hS hT hd ↦ ?_⟩
  obtain ⟨U, V, hU, hV, hSU, hTV, hUV⟩ :=
    normal_separation (hS.preimage hc) (hT.preimage hc) (hd.preimage f)
  refine ⟨kernImage f U, kernImage f V, (isClosedMap_iff_kernImage.mp hf) hU,
    (isClosedMap_iff_kernImage.mp hf) hV, ?_, ?_, ?_⟩
  · intro y hy x hxy
    exact hSU (by simpa only [mem_preimage, hxy] using hy)
  · intro y hy x hxy
    exact hTV (by simpa only [mem_preimage, hxy] using hy)
  · apply disjoint_left.mpr
    intro y hyU hyV
    obtain ⟨x, rfl⟩ := hs y
    exact Set.disjoint_left.mp hUV (hyU rfl) (hyV rfl)

/-- Restricting a closed map to the inverse image of any target subspace stays closed. -/
theorem isClosedMap_restrictPreimage {f : X → Y} (hf : IsClosedMap f) (S : Set Y) :
    IsClosedMap (S.restrictPreimage f) := by
  intro C hC
  obtain ⟨D, hD, rfl⟩ := IsInducing.subtypeVal.isClosed_iff.mp hC
  have he : S.restrictPreimage f '' (Subtype.val ⁻¹' D) = Subtype.val ⁻¹' (f '' D) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.val, hx, rfl⟩
    · rintro ⟨x, hx, hxy⟩
      exact ⟨⟨x, by simpa only [mem_preimage, hxy] using y.property⟩, hx, Subtype.ext hxy⟩
  rw [he]
  exact (hf D hD).preimage continuous_subtypeVal

/-- Restricting a continuous compact-domain map to a target subspace is proper. -/
theorem isProperMap_restrictPreimage_of_compact [CompactSpace X] [T2Space Y]
    {f : X → Y} (hf : Continuous f) (S : Set Y) : IsProperMap (S.restrictPreimage f) := by
  apply isProperMap_iff_isClosedMap_and_compact_fibers.mpr
  refine ⟨hf.restrictPreimage, isClosedMap_restrictPreimage hf.isClosedMap S, ?_⟩
  intro y
  have hK : IsCompact (f ⁻¹' {y.val}) := (isClosed_singleton.preimage hf).isCompact
  have hs : f ⁻¹' {y.val} ⊆ range (Subtype.val : ↥(f ⁻¹' S) → X) := by
    intro x hx
    exact ⟨⟨x, by simpa only [mem_preimage, (show f x = y.val from hx)] using y.property⟩, rfl⟩
  convert IsInducing.subtypeVal.isCompact_preimage' hK hs using 1
  ext x
  simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff]
  rfl

end TopologyByExample
