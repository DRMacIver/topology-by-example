/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Spectral.Basic
import Mathlib.Tactic.TypeStar

/-!
# Closed subspaces and factors of spectral spaces

Every compact open of a subspace of a prespectral space is the trace of an ambient
compact open. For a closed embedding this lets us pull back compact intersections.
A nonempty spectral product has a closed point, which gives a closed copy of each factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

/-- A compact open for an induced topology is the preimage of a compact open
whenever the ambient space is prespectral. -/
theorem exists_isCompact_isOpen_preimage [PrespectralSpace X] (hf : IsInducing f)
    {U : Set Y} (hc : IsCompact U) (ho : IsOpen U) :
    ∃ W : Set X, IsCompact W ∧ IsOpen W ∧ f ⁻¹' W = U := by
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp ho
  obtain ⟨W, hwc, hwo, hsub, hw⟩ := PrespectralSpace.exists_isCompact_and_isOpen_between
    (hc.image hf.continuous) hv (image_preimage_subset _ _)
  exact ⟨W, hwc, hwo, Subset.antisymm (preimage_mono hw) (image_subset_iff.mp hsub)⟩

/-- Closed subspaces of a quasi-separated prespectral space are quasi-separated. -/
theorem quasiSeparatedSpace_of_isClosedEmbedding [PrespectralSpace X] [QuasiSeparatedSpace X]
    (hf : IsClosedEmbedding f) : QuasiSeparatedSpace Y where
  inter_isCompact U V huo huc hvo hvc := by
    obtain ⟨U', hu'c, hu'o, rfl⟩ := exists_isCompact_isOpen_preimage hf.isInducing huc huo
    obtain ⟨V', hv'c, hv'o, rfl⟩ := exists_isCompact_isOpen_preimage hf.isInducing hvc hvo
    exact hf.isCompact_preimage (hu'c.inter_of_isOpen hv'c hu'o hv'o)

/-- Closed subspaces of a spectral space are spectral. -/
theorem spectralSpace_of_isClosedEmbedding [SpectralSpace X] (hf : IsClosedEmbedding f) :
    SpectralSpace Y where
  __ := hf.isEmbedding.t0Space
  __ := hf.compactSpace
  __ := hf.quasiSober
  __ := PrespectralSpace.of_isClosedEmbedding f hf
  __ := quasiSeparatedSpace_of_isClosedEmbedding hf

/-- A factor of a spectral product is spectral if the other factor is nonempty. -/
theorem spectralSpace_of_homeomorph_prod {G : Type*} [TopologicalSpace G] [Nonempty G]
    [SpectralSpace X] (e : X ≃ₜ G × Y) : SpectralSpace Y := by
  suffices h : ∃ g : G, IsClosed (range (Prod.mk g : Y → G × Y)) by
    obtain ⟨g, hg⟩ := h
    exact spectralSpace_of_isClosedEmbedding
      (e.symm.isClosedEmbedding.comp ⟨isEmbedding_prodMkRight g, hg⟩)
  obtain ⟨g⟩ := ‹Nonempty G›
  rcases isEmpty_or_nonempty Y with _ | ⟨⟨y⟩⟩
  · exact ⟨g, by rw [range_eq_empty]; exact isClosed_empty⟩
  obtain ⟨x, -, hx⟩ := isClosed_univ.exists_closed_singleton ⟨e.symm (g, y), mem_univ _⟩
  have hp : IsClosed ({e x} : Set (G × Y)) := by
    simpa only [image_singleton] using e.isClosedMap _ hx
  refine ⟨(e x).1, ?_⟩
  have heq : range (Prod.mk (e x).1 : Y → G × Y) =
      (fun z : G × Y ↦ (z.1, (e x).2)) ⁻¹' {e x} := by
    ext ⟨a, b⟩
    simp only [mem_range, eq_comm, Prod.ext_iff, exists_and_left, ↓existsAndEq, and_true,
      mem_preimage, mem_singleton_iff]
  rw [heq]
  exact hp.preimage (continuous_fst.prodMk continuous_const)

end TopologyByExample
