/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.EscapingDerivatives
public import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Repulsion by regular inverse branches

A periodic point accumulated by escaping points is repelling if
the inverse branches along the cycle exist on a common disc. Only
the local branches fixing the point are required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Topology Function Bornology

namespace TopologyByExample

/-- A common inverse radius for all returns implies repulsion at
a periodic point in the closure of the escaping set. -/
theorem one_lt_norm_deriv_of_regular_returns {f : ℂ → ℂ} (hf : Differentiable ℂ f)
    {p : ℕ} (hp : 0 < p) {z : ℂ} (hz : IsPeriodicPt f p z)
    (hx : z ∈ closure {w | Tendsto (fun n : ℕ ↦ f^[n] w) atTop (cobounded ℂ)})
    {r : ℝ} (hr : 0 < r)
    (hb : ∀ n : ℕ, ∃ g, DifferentiableOn ℂ g (ball z r) ∧
      LeftInvOn (f^[p * n]) g (ball z r) ∧ g z = z) :
    1 < ‖deriv (f^[p]) z‖ := by
  have ht : Tendsto (fun n : ℕ ↦ p * n) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ Nat.le_mul_of_pos_left n hp) tendsto_id
  have hm (n) : f^[p * n] z = z := hz.mul_const n
  have hh := eventually_lt_norm_deriv_of_escape (F := fun n : ℕ ↦ f^[p * n])
    isCompact_singleton (singleton_subset_iff.mpr hx) (fun n ↦ hf.iterate _)
    (fun n ↦ mapsTo_singleton.mpr (hm n)) (fun _ hw ↦ Tendsto.comp hw ht) hr
    (fun n x h ↦ by
      obtain rfl := mem_singleton_iff.mp h
      rw [hm]
      exact hb n) one_pos
  obtain ⟨n, hn⟩ := hh.exists
  have h := hn z rfl
  have hd := HasDerivAt.iterate z ((hf.iterate p) z).hasDerivAt hz.eq n
  rw [iterate_mul, hd.deriv, norm_pow] at h
  exact lt_of_not_ge fun hle ↦ h.not_ge (pow_le_one₀ (norm_nonneg _) hle)

end TopologyByExample
