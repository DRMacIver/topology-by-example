/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Affine germs of inverse maps

If the affine formula for a homeomorphism had a nonzero kernel
direction it could not even be injective on a neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A linear endomorphism with trivial kernel locally has trivial kernel. -/
theorem injective_of_germ (A : E →ₗ[ℝ] E)
    (h : ∀ᶠ y in 𝓝 0, A y = 0 → y = 0) : Function.Injective A := by
  refine (injective_iff_map_eq_zero A).mpr fun x hx ↦ ?_
  have ht : Tendsto (fun t : ℝ ↦ t • x) (𝓝[>] 0) (𝓝 0) := by
    have hc : Continuous fun t : ℝ ↦ t • x := by fun_prop
    simpa only [zero_smul] using hc.continuousWithinAt (x := 0) (s := Ioi 0) |>.tendsto
  obtain ⟨t, ht, he⟩ := (eventually_mem_nhdsWithin.and (ht.eventually h)).exists
  have h₀ := he (by rw [map_smul, hx, smul_zero])
  exact (smul_eq_zero.mp h₀).resolve_left (show 0 < t from ht).ne'

end TopologyByExample.FixedPointIndex.Cancellation

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

/-- Pass an affine germ through inversion. -/
theorem AffineAt.inverse {H : E m ≃ₜ E m} {x y : E m} (h : AffineAt H x)
    (he : H x = y) : AffineAt H.symm y := by
  subst y
  obtain ⟨A, b, ha⟩ := h
  have hi : Function.Injective A := by
    apply Cancellation.injective_of_germ
    have ht : Tendsto (fun v ↦ x + v) (𝓝 0) (𝓝 x) := by
      have hc : Continuous fun v ↦ x + v := by fun_prop
      simpa only [add_zero] using hc.tendsto (0 : E m)
    filter_upwards [ht.eventually ha] with v hv
    intro hz
    apply (add_eq_left (a := x)).mp
    apply H.injective
    rw [hv, ha.self_of_nhds, map_add, hz, add_zero]
  let e := LinearEquiv.ofInjectiveEndo A hi
  refine ⟨e.symm.toLinearMap, -e.symm b, ?_⟩
  have ht : Tendsto H.symm (𝓝 (H x)) (𝓝 x) := by
    simpa only [H.symm_apply_apply] using H.symm.continuous.tendsto (H x)
  filter_upwards [ht.eventually ha] with z hz
  rw [H.apply_symm_apply] at hz
  change z = e (H.symm z) + b at hz
  exact (e.symm_apply_apply _).symm.trans (by
    rw [eq_sub_of_add_eq hz.symm, map_sub, sub_eq_add_neg]
    rfl)

end TopologyByExample.FixedPointIndex.Sweep
