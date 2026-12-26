/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Theorems.Banach.Oscillation.Sphere
import TopologyByExample.Theorems.Banach.Sequence.Separable
import TopologyByExample.Theorems.Banach.Dimension
import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# Finite oscillation of real Hilbert spheres

The finite test in TBE-OP-0875 fails in real ℓ². This leaves the
question about distortion in the left completion separate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open TopologicalSpace TopologyByExample.Banach
open scoped lp

namespace TopologyByExample.OpenProblems.Resolved.HilbertSphereOscillation

/-- TBE-OP-0875 as formulated, with a single finite test set. -/
theorem op0875 : ¬ Opit2Ch38To55.HjorthBanachUnitSphereIsometryDistortion := by
  intro h
  let H := ℓ²(ℕ, ℝ)
  have hi : ¬ FiniteDimensional ℝ H := infiniteDimensional_lp
  have hs : SeparableSpace H := separableSpace_lp (by simp)
  obtain ⟨f, ε, F, hε, hb, hc, hF⟩ := h H inferInstance hs
    (mt finiteDimensional_iff_spanning_family.mpr hi)
  have hu : UniformContinuous f := by
    refine Metric.uniformContinuous_iff.mpr fun η hη ↦ ?_
    obtain ⟨δ, hδ, hd⟩ := hc η hη
    refine ⟨δ, hδ, fun {x y} hxy ↦ ?_⟩
    rw [Real.dist_eq]
    exact hd x y hxy
  obtain ⟨T, hT⟩ := Oscillation.finite_sphere_real hi (r := 1) (fun _ ↦ Iff.rfl) hu hb F hε
  obtain ⟨x, hx, y, hy, he⟩ := hF ⟨T, map_add T, map_smul T, T.bijective, T.norm_map⟩
  exact (hT x hx y hy).not_ge he

end TopologyByExample.OpenProblems.Resolved.HilbertSphereOscillation
