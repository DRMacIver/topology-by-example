/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LogarithmicRays
public import TopologyByExample.Theorems.PullbackLanding
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Uniform ray landing by shrinking of pullbacks

A power relation converts uniform control of connected inverse
images near the ends of the rays into uniform radial convergence.
The coordinate map need only be continuous on the open exterior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Topology

namespace TopologyByExample

/-- A power relation and shrinking of connected pullbacks suffice for
uniform radial limits. -/
theorem ShrinkingPreimagesOn.exists_tendstoUniformlyOn_radial {Y : Type*}
    [PseudoMetricSpace Y] [CompleteSpace Y] {φ : ℂ → Y} {G : Y → Y} {d : ℕ}
    {K : Set Y} {r R : ℝ} (h : ShrinkingPreimagesOn G K r) (hr : 0 < r)
    (hφ : ContinuousOn φ {w | 1 < ‖w‖}) (hd : 1 < d)
    (he : ∀ w : ℂ, 1 < ‖w‖ → G (φ w) = φ (w ^ d))
    (hR : 0 < R) (hm : ∀ w : ℂ, 1 < ‖w‖ → Real.log ‖w‖ ≤ R → φ w ∈ K) :
    ∃ g : ℂ → Y, TendstoUniformlyOn (fun s : ℝ ↦ fun z ↦ φ (s • z)) g
      (𝓝[>] 1) (sphere 0 1) := by
  obtain ⟨g, hg⟩ := h.exists_tendstoUniformlyOn (F := logarithmicRay φ)
    hr (isCompact_sphere _ _) (mapsTo_pow_sphere_one d) (d := d) (by exact_mod_cast hd) hR
    (continuousOn_logarithmicRay hφ) (mapsTo_logarithmicRay hm)
    (fun _ ht _ hz ↦ map_logarithmicRay he ht hz)
  exact ⟨g, tendstoUniformlyOn_radial_of_log hg⟩

end TopologyByExample
