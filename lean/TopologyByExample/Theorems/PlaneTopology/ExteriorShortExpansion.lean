/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DilationRays
public import Mathlib.Analysis.Calculus.FDeriv.Defs
import TopologyByExample.Theorems.PlaneTopology.FrontierExterior

/-!
# Local connectivity from strict increase of short distances

Suppose the dynamics in an exterior coordinate is a power. If
all sufficiently short distances increase on compact subsets of
the closed exterior, then uniform landing gives local connectivity.
It is enough to verify expansion on one compact layer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Topology Bornology

namespace TopologyByExample

/-- Topological expansion on one compact layer at the inner end of
a conformally parametrised exterior implies local connectivity. -/
theorem locallyConnectedSpace_of_exterior_short_expansion {K : Set ℂ} (hK : IsCompact K)
    {φ : ℂ → ℂ} (hφ : DifferentiableOn ℂ φ {w | 1 < ‖w‖})
    (hb : BijOn φ {w | 1 < ‖w‖} Kᶜ) (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ))
    {G : ℂ → ℂ} (hG : Continuous G) {d : ℕ} (hd : 1 < d)
    (he : ∀ w : ℂ, 1 < ‖w‖ → G (φ w) = φ (w ^ d))
    {C : Set ℂ} (hk : IsCompact C) {R : ℝ} (hR : 0 < R)
    (hm : ∀ w : ℂ, 1 < ‖w‖ → Real.log ‖w‖ ≤ R → φ w ∈ C)
    (hexp : ∃ r > 0, ExpandsShortDistances G C r) : LocallyConnectedSpace K := by
  obtain ⟨r, hr, h⟩ := hexp
  exact (locallyConnectedSpace_iff_tendstoUniformlyOn_radial_exterior
    hK hφ hb.injOn hb.image_eq ht).mpr
    (exists_tendstoUniformlyOn_of_short_expansion hφ.continuousOn hG hd he hk hr hR hm h)

end TopologyByExample
