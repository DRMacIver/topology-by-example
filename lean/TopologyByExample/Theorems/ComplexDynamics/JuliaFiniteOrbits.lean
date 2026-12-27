/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.JuliaConjugacy
public import TopologyByExample.Theorems.ComplexDynamics.JuliaBackwardDensity
import TopologyByExample.Theorems.FiniteOrbits
import TopologyByExample.Theorems.ComplexDynamics.QuadraticRepellingBranches

/-!
# A dense set of finite orbits in every Julia set

A short repelling cycle and its preimages give a dense set of
points with finite forward orbit. This holds without expansion
or local connectedness assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample

/-- The inclusion of the Julia set intertwines the restricted
dynamics with the quadratic map on the plane. -/
theorem semiconj_val_juliaMap (c : ℂ) : Semiconj Subtype.val (juliaMap c) (quadraticMap c) :=
  fun _ ↦ rfl

/-- A dense set of Julia points have finite orbit. -/
theorem dense_finite_orbit_juliaMap (c : ℂ) :
    Dense {x : juliaSet c | (range fun n : ℕ ↦ (juliaMap c)^[n] x).Finite} := by
  obtain ⟨p, hp, U, hu, g, -, h⟩ := exists_repelling_julia_targets c
  obtain ⟨hper, -, hj, -⟩ := h c (mem_of_mem_nhds hu)
  intro x
  rw [closure_subtype]
  have hx : x.val ∈ closure (backwardSaturation (quadraticMap c) {g c}) :=
    (closure_backwardSaturation_eq_juliaSet hj).symm ▸ x.property
  apply closure_mono _ hx
  intro z hz
  have hZ := backwardSaturation_singleton_subset_juliaSet hj hz
  obtain ⟨n, hn⟩ := mem_backwardSaturation.mp hz
  refine ⟨⟨z, hZ⟩, finite_range_iterate_of_periodic (m := n) (p := p) (by omega) ?_, rfl⟩
  apply Subtype.ext
  rw [(semiconj_val_juliaMap c).iterate_right p |>.eq, (semiconj_val_juliaMap c).iterate_right n
    |>.eq]
  change (quadraticMap c)^[p] ((quadraticMap c)^[n] z) = (quadraticMap c)^[n] z
  rw [show (quadraticMap c)^[n] z = g c from hn]
  exact hper

end TopologyByExample
