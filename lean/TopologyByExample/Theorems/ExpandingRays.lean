/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExpandingCurves
public import TopologyByExample.Theorems.LogarithmicRays
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Uniform landing of external rays under expansion

An exterior map which intertwines a power map and a holomorphic map
takes rays parametrised by logarithmic radius to a dilated family of
curves. To prove uniform landing we need only a lower bound on the
derivative of the holomorphic map close to the inner end of the rays.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Topology

namespace TopologyByExample

variable {φ G : ℂ → ℂ} {d : ℕ} {z : ℂ} {t : ℝ}

/-- The speed vector along the logarithmic ray at time `t`. -/
theorem hasDerivAt_logarithmicRay (hφ : DifferentiableOn ℂ φ {w | 1 < ‖w‖})
    (ht : 0 < t) (hz : z ∈ sphere (0 : ℂ) 1) :
    HasDerivAt (fun s ↦ logarithmicRay φ s z)
      ((Real.exp t • z) * deriv φ (Real.exp t • z)) t := by
  have ho : IsOpen {w : ℂ | 1 < ‖w‖} := isOpen_lt continuous_const continuous_norm
  have hd := hφ.differentiableAt (ho.mem_nhds (one_lt_norm_exp_smul ht hz))
  exact hd.hasDerivAt.scomp t ((Real.hasDerivAt_exp t).smul_const z)

/-- On every closed positive interval the speeds have a finite common bound. -/
theorem exists_bound_deriv_logarithmicRay (hφ : DifferentiableOn ℂ φ {w | 1 < ‖w‖})
    {a : ℝ} (ha : 0 < a) (b : ℝ) :
    ∃ C, ∀ t ∈ Icc a b, ∀ z ∈ sphere (0 : ℂ) 1,
      ‖deriv (fun s ↦ logarithmicRay φ s z) t‖ ≤ C := by
  let w (p : ℝ × ℂ) := Real.exp p.1 • p.2
  have hw : Continuous w := (Real.continuous_exp.comp continuous_fst).smul continuous_snd
  have ho : IsOpen {w : ℂ | 1 < ‖w‖} := isOpen_lt continuous_const continuous_norm
  have hm : MapsTo w (Icc a b ×ˢ sphere 0 1) {z | 1 < ‖z‖} :=
    fun _ h ↦ one_lt_norm_exp_smul (ha.trans_le h.1.1) h.2
  have hk := (isCompact_Icc (a := a) (b := b)).prod (isCompact_sphere (0 : ℂ) 1)
  obtain ⟨C, h⟩ := hk.exists_bound_of_continuousOn
    (hw.continuousOn.mul ((hφ.deriv ho).continuousOn.comp hw.continuousOn hm))
  refine ⟨C, fun t ht z hz ↦ ?_⟩
  rw [(hasDerivAt_logarithmicRay hφ (ha.trans_le ht.1) hz).deriv]
  exact h (t, z) ⟨ht, hz⟩

/-- Power dynamics in the exterior turns into dilation of the time parameter. -/
theorem isDilatedFamily_logarithmicRay (hφ : DifferentiableOn ℂ φ {w | 1 < ‖w‖})
    (hG : Differentiable ℂ G) (hd : 1 < d)
    (he : ∀ w : ℂ, 1 < ‖w‖ → G (φ w) = φ (w ^ d)) :
    IsDilatedFamily (logarithmicRay φ) (sphere 0 1) G (fun z ↦ z ^ d) d where
  one_lt := by exact_mod_cast hd
  mapsTo := by
    intro z hz
    rw [mem_sphere_zero_iff_norm, norm_pow, mem_sphere_zero_iff_norm.mp hz, one_pow]
  diff := fun _ hz _ ht ↦ (hasDerivAt_logarithmicRay hφ ht hz).differentiableAt
  hol := fun _ _ _ _ ↦ hG _
  eq := fun _ hz _ ht ↦ map_logarithmicRay he ht hz

/-- Uniform expansion near the inner end implies uniform radial landing. -/
theorem exists_tendstoUniformlyOn_of_expansion
    (hφ : DifferentiableOn ℂ φ {w | 1 < ‖w‖}) (hG : Differentiable ℂ G) (hd : 1 < d)
    (he : ∀ w : ℂ, 1 < ‖w‖ → G (φ w) = φ (w ^ d))
    {B R : ℝ} (hB : 1 < B) (hR : 0 < R)
    (hexp : ∀ w : ℂ, 1 < ‖w‖ → Real.log ‖w‖ ≤ R → B ≤ ‖deriv G (φ w)‖) :
    ∃ g : ℂ → ℂ, TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ φ (r • z)) g
      (𝓝[>] 1) (sphere 0 1) := by
  have h := isDilatedFamily_logarithmicRay hφ hG hd he
  obtain ⟨C, hc⟩ := exists_bound_deriv_logarithmicRay hφ
    (div_pos hR (zero_lt_one.trans h.one_lt)) R
  have he' (z) (hz : z ∈ sphere (0 : ℂ) 1) (t) (ht : t ∈ Ioc 0 R) :
      B ≤ ‖deriv G (logarithmicRay φ t z)‖ := by
    apply hexp _ (one_lt_norm_exp_smul ht.1 hz)
    rw [log_norm_exp_smul _ hz]
    exact ht.2
  obtain ⟨g, hg⟩ := h.exists_tendstoUniformlyOn hR hB he' hc
  exact ⟨g, tendstoUniformlyOn_radial_of_log hg⟩

end TopologyByExample
