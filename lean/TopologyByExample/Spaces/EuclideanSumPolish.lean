/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle025

/-!
# The disjoint sum of the positive-dimensional Euclidean spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.SumOfEuclideanSpaces

/-- A point isolated in the sum would be isolated in its Euclidean component. -/
public theorem noIsolated : ¬HasIsolatedPoint Space := by
  intro h
  obtain ⟨⟨n, x⟩, hx⟩ := h.exists_isOpen_singleton
  have he : Sigma.mk (β := Fiber) n ⁻¹' {⟨n, x⟩} = {x} := by
    ext y
    exact sigma_mk_injective.eq_iff
  have ho : IsOpen ({x} : Set (Fiber n)) := by
    rw [← he]
    exact hx.preimage continuous_sigmaMk
  exact hasIsolatedPoint_iff_not_perfectSpace.mp ⟨x, ho⟩ inferInstance

end TopologyByExample.SumOfEuclideanSpaces
