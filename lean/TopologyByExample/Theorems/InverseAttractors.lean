/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RepellingCycles
import Mathlib.Analysis.Calculus.Deriv.Comp

/-!
# Inverse branches at an attracting fixed point

An inverse branch fixing an attracting point is repelling.
Consequently it cannot be a holomorphic self-map of any bounded
neighbourhood of that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Bornology Topology Filter

namespace TopologyByExample

variable {U : Set ℂ} {f g : ℂ → ℂ} {z : ℂ}

/-- An inverse branch through an attracting fixed point is repelling. -/
theorem one_lt_norm_deriv_of_inverse (hf : DifferentiableAt ℂ f z)
    (hd : ‖deriv f z‖ < 1) (hg : DifferentiableAt ℂ g z)
    (hi : f ∘ g =ᶠ[𝓝 z] id) (hz : g z = z) : 1 < ‖deriv g z‖ := by
  have he := congrArg norm hi.deriv_eq
  have h : DifferentiableAt ℂ f (g z) := hz.symm ▸ hf
  rw [deriv_comp z h hg, hz, norm_mul, deriv_id, norm_one] at he
  by_contra! hn
  exact hd.not_ge (he.ge.trans (mul_le_of_le_one_right (norm_nonneg _) hn))

/-- No inverse branch through the attracting point can preserve
a bounded neighbourhood on which it is holomorphic. -/
theorem not_mapsTo_of_attracting_inverse (hb : IsBounded U) (hu : U ∈ 𝓝 z)
    (hf : DifferentiableAt ℂ f z) (hd : ‖deriv f z‖ < 1)
    (hg : DifferentiableOn ℂ g U) (hi : LeftInvOn f g U) (hz : g z = z) :
    ¬MapsTo g U U := by
  intro hm
  have he : f ∘ g =ᶠ[𝓝 z] id := eventually_of_mem hu fun _ h ↦ hi h
  have hr := one_lt_norm_deriv_of_inverse hf hd (hg.differentiableAt hu) he hz
  exact (mem_frontier_of_repelling_fixed hb hg hm (mem_of_mem_nhds hu) hz hr).2
    (mem_interior_iff_mem_nhds.mpr hu)

end TopologyByExample
