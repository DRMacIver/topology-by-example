/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaApproximate
public import TopologyByExample.Spaces.CombCylinderFixedPoint
import all TopologyByExample.Spaces.CombCylinderFixedPoint

/-!
# Fixed points on powers of the comb

Restrict the approximate retractions of the comb cylinder to its
bottom face and project back to the comb. The same uniform error
bound works on every coordinate of every power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

open CombSpace

/-- Every power of the compact comb has the fixed-point property. -/
theorem comb_power_fixed (A : Type*) : FixedPointProperty (A → CombSpace) := by
  let s (p : CombSpace) : CombSpace × unitInterval := (p, 0)
  have hs : Continuous s := continuous_id.prodMk continuous_const
  apply approximate_powers (CombSpace.embed ∘ s) (CombSpace.continuous_embed.comp hs)
  intro ε hε
  obtain ⟨r, hr, he⟩ := CombSpace.approximate hε
  refine ⟨Prod.fst ∘ r, continuous_fst.comp hr, fun p ↦ ?_⟩
  have h := he (s p)
  rw [Prod.dist_eq] at h
  exact (le_max_left _ _).trans_lt h

end TopologyByExample.HomogeneousSigma
