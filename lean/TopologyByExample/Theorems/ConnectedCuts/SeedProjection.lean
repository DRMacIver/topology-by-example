/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.LayerCuts
public import TopologyByExample.Theorems.CompleteBiconnectedPart06

/-!
# Failure of quotientness for the thin-seed projection

Boundary ports are closed in the seed and exhaust the fibers over the
boundary coordinates. Those coordinates are dense but miss every port
from a different row. Hence a continuous surjection used in the strip
construction sends a saturated open set to a nonopen set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Layers

open Conj5ThinSeed

variable (d : StripData)

theorem preimage_boundary :
    d.projection ⁻¹' d.boundaryCoordinates = range d.boundaryPort := by
  ext x
  constructor
  · rintro ⟨k, hk⟩
    exact ⟨k, ((d.projection_eq_iff x k).mp hk.symm).symm⟩
  · rintro ⟨k, rfl⟩
    exact ⟨k, rfl⟩

theorem ne_univ_boundary : d.boundaryCoordinates ≠ univ := by
  intro h
  have hm : d.coordinate (1, 0) ∈ d.boundaryCoordinates := h.symm ▸ mem_univ _
  obtain ⟨k, hk⟩ := hm
  exact Nat.zero_ne_one (congrArg Prod.fst (d.coordinate_injective hk))

theorem projection_not_quotient : ¬ IsQuotientMap d.projection := by
  apply not_quotient_of_closed_dense_preimage (d.dense_coordinate 0) (ne_univ_boundary d)
  rw [show (range fun k ↦ d.coordinate (0, k)) = d.boundaryCoordinates from rfl,
    preimage_boundary]
  exact d.isClosed_boundaryPorts

theorem projection_saturated_open :
    Continuous d.projection ∧ Surjective d.projection ∧
      ∃ U : Set d.Space, IsOpen U ∧ d.projection ⁻¹' (d.projection '' U) = U ∧
        ¬ IsOpen (d.projection '' U) := by
  have he : d.projection ⁻¹' d.boundaryCoordinatesᶜ = (range d.boundaryPort)ᶜ := by
    rw [preimage_compl, preimage_boundary]
  refine ⟨d.continuous_projection, d.projection_surjective,
    d.projection ⁻¹' d.boundaryCoordinatesᶜ, he.symm ▸ d.isClosed_boundaryPorts.isOpen_compl,
    ?_, ?_⟩
  · rw [d.projection_surjective.image_preimage]
  rw [d.projection_surjective.image_preimage, isOpen_compl_iff]
  intro hc
  have hd : Dense d.boundaryCoordinates := d.dense_coordinate 0
  exact ne_univ_boundary d (hc.closure_eq.symm.trans hd.closure_eq)

end Layers

end TopologyByExample.ConnectedCuts
