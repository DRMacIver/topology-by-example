/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPotential
public import TopologyByExample.Theorems.PlaneTopology.PlaneExteriors
import MLC.BoettcherCoordinates

/-!
# Exterior coordinates for a quadratic with connected Julia set

The inverse Böttcher map parametrises the basin of infinity. Its
modulus coordinate is given by the Green function, and iteration
is conjugate to raising to successive powers of two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Bornology

namespace TopologyByExample

/-- The inverse Böttcher map of the centred monic quadratic. We use it
on the exterior of the unit disc for a parameter of bounded critical orbit. -/
noncomputable def quadraticExteriorMap (c w : ℂ) : ℂ := MLC.Btt.Yb w c

variable {c w : ℂ}

private theorem critical_lt_log (hc : c ∈ mandelbrotSet) (hw : 1 < ‖w‖) :
    MLC.FinOrb.Gr c 0 < Real.log ‖w‖ := by
  have hz : MLC.FinOrb.Gr c 0 = 0 := MLC.RootActual.mem_Kf.mp hc
  rw [hz]
  exact Real.log_pos hw

/-- Holomorphy throughout the exterior of the unit disc. -/
theorem differentiableOn_quadraticExteriorMap (hc : c ∈ mandelbrotSet) :
    DifferentiableOn ℂ (quadraticExteriorMap c) {w | 1 < ‖w‖} :=
  fun w hw ↦ (MLC.Btt.ext.diffw w c hw (critical_lt_log hc hw)).differentiableWithinAt

/-- The escape rate is the logarithm of the radius. -/
theorem quadraticPotential_exteriorMap (hc : c ∈ mandelbrotSet) (hw : 1 < ‖w‖) :
    quadraticPotential c (quadraticExteriorMap c w) = Real.log ‖w‖ :=
  MLC.Btt.ext.gr w c hw (critical_lt_log hc hw)

/-- The exterior map parametrises the whole unbounded locus without repetitions. -/
theorem bijOn_quadraticExteriorMap (hc : c ∈ mandelbrotSet) :
    BijOn (quadraticExteriorMap c) {w | 1 < ‖w‖} (filledJuliaSet c)ᶜ := by
  refine ⟨fun w hw hz ↦ ?_, fun u hu v hv ↦
    MLC.Btt.ext.inj u v c hu (critical_lt_log hc hu) hv (critical_lt_log hc hv), ?_⟩
  · exact (Real.log_pos hw).ne'
      ((quadraticPotential_exteriorMap hc hw).symm.trans
        (mem_filledJuliaSet_iff_potential_eq_zero.mp hz))
  · intro z hz
    have hp : MLC.FinOrb.Gr c 0 < MLC.FinOrb.Gr c z := by
      rw [show MLC.FinOrb.Gr c 0 = 0 from MLC.RootActual.mem_Kf.mp hc]
      exact lt_of_le_of_ne (MLC.FinOrb.Gr_nonneg c z) fun he ↦
        hz (MLC.RootActual.mem_Kf.mpr he.symm)
    exact MLC.Btt.ext.surj c z hp

/-- At infinity the inverse Böttcher coordinate is asymptotic to the identity. -/
theorem tendsto_div_quadraticExteriorMap (c : ℂ) :
    Tendsto (fun w ↦ quadraticExteriorMap c w / w) (cobounded ℂ) (𝓝 1) :=
  MLC.Btt.ext.norm c

/-- The map sends infinity to infinity. -/
theorem tendsto_quadraticExteriorMap (c : ℂ) :
    Tendsto (quadraticExteriorMap c) (cobounded ℂ) (cobounded ℂ) := by
  rw [← tendsto_norm_atTop_iff_cobounded]
  have h := (tendsto_div_quadraticExteriorMap c).norm.pos_mul_atTop (by simp)
    (tendsto_norm_cobounded_atTop (E := ℂ))
  refine h.congr' ?_
  filter_upwards [tendsto_norm_cobounded_atTop.eventually_gt_atTop 0] with w hw
  rw [norm_div, div_mul_cancel₀ _ hw.ne']

/-- The `n`th iterate raises the exterior coordinate to the power `2 ^ n`. -/
theorem iterate_quadraticExteriorMap (hc : c ∈ mandelbrotSet) (hw : 1 < ‖w‖) (n : ℕ) :
    (quadraticMap c)^[n] (quadraticExteriorMap c w) = quadraticExteriorMap c (w ^ (2 ^ n)) :=
  (MLC.Btt.Yb_iter hw (critical_lt_log hc hw) n).2.2

/-- For a parameter in the connectedness locus the basin of infinity is
homeomorphic to the punctured plane. -/
theorem homeomorph_punctured_compl_filledJuliaSet (hc : c ∈ mandelbrotSet) :
    Nonempty (((filledJuliaSet c)ᶜ : Set ℂ) ≃ₜ ({0}ᶜ : Set ℂ)) :=
  homeomorph_punctured_of_exterior (differentiableOn_quadraticExteriorMap hc)
    (bijOn_quadraticExteriorMap hc)

end TopologyByExample
