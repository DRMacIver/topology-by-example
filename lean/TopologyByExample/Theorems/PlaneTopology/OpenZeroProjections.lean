/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.MovingZeros

/-!
# Zeros of moving entire functions subject to open constraints

A nontrivial entire equation in one complex variable can be solved
locally in the parameter while preserving any open condition on the
parameter and the solution. Multiple roots are allowed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {f : X → ℂ → ℂ} {U : Set (X × ℂ)}

/-- Existence of a zero satisfying an open side condition persists. -/
theorem isOpen_setOf_exists_zero_in (hc : Continuous (uncurry f))
    (hd : ∀ y, Differentiable ℂ (f y)) (hn : ∀ y, ∃ w, f y w ≠ 0) (hu : IsOpen U) :
    IsOpen {x | ∃ z, (x, z) ∈ U ∧ f x z = 0} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨z, hz, he⟩
  obtain ⟨A, ha, B, hb, hs⟩ := mem_nhds_prod_iff.mp (hu.mem_nhds hz)
  have ho := isOpen_setOf_exists_zero hc hd hn (isOpen_interior (s := B))
  have hx : ∃ w ∈ interior B, f x w = 0 := ⟨z, mem_interior_iff_mem_nhds.mpr hb, he⟩
  filter_upwards [ha, ho.mem_nhds hx] with y hy hy'
  obtain ⟨w, hw, he⟩ := hy'
  exact ⟨w, hs ⟨hy, interior_subset hw⟩, he⟩

end TopologyByExample
