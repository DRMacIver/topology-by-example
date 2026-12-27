/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TauCetiPlane.Analysis.Complex.Conformal.RiemannMapping.Normalization
import TauCetiPlane.Analysis.Complex.Conformal.Inverse.Function
public import Mathlib.Analysis.Complex.Schwarz
import Mathlib.Analysis.Calculus.Deriv.Comp

/-!
# Strict contraction at a fixed point

A non-injective holomorphic self-map of a proper simply connected
plane domain has attracting multiplier at each fixed point. This
is the equality case of the Schwarz lemma in a pointed disc chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set Metric Function Topology TauCeti

namespace TopologyByExample

/-- A holomorphic self-map of the unit disc fixing zero is
strictly contracting at zero unless it is injective. -/
theorem norm_deriv_lt_one_of_not_injOn_ball {g : ℂ → ℂ}
    (hd : DifferentiableOn ℂ g (ball 0 1)) (hm : MapsTo g (ball 0 1) (ball 0 1))
    (h₀ : g 0 = 0) (hi : ¬InjOn g (ball 0 1)) : ‖deriv g 0‖ < 1 := by
  have hb : MapsTo g (ball 0 1) (closedBall (g 0) 1) := by
    rw [h₀]
    exact hm.mono_right ball_subset_closedBall
  apply lt_of_le_of_ne (Complex.norm_deriv_le_one_of_mapsTo_ball hd hb one_pos)
  intro he
  have h := Complex.affine_of_mapsTo_ball_of_norm_dslope_eq_div hd hb (mem_ball_self one_pos)
    (by rwa [dslope_same, div_one])
  have hn : deriv g 0 ≠ 0 := norm_ne_zero_iff.mp (he.trans_ne one_ne_zero)
  apply hi
  intro x hx y hy hxy
  have hh := (h hx).symm.trans (hxy.trans (h hy))
  simp only [dslope_same, smul_eq_mul, add_right_inj, sub_zero] at hh
  exact mul_right_cancel₀ hn hh

/-- A fixed point of a non-injective holomorphic self-map of a
proper simply connected plane domain is attracting. -/
theorem norm_deriv_lt_one_of_not_injOn {Ω : Set ℂ} {f : ℂ → ℂ} {z : ℂ}
    (ho : IsOpen Ω) (hs : IsSimplyConnected Ω) (hu : Ω ≠ univ)
    (hd : DifferentiableOn ℂ f Ω) (hm : MapsTo f Ω Ω)
    (hz : z ∈ Ω) (hfix : f z = z) (hi : ¬InjOn f Ω) :
    ‖deriv f z‖ < 1 := by
  obtain ⟨g, hg⟩ := exists_isNormalizedRiemannMapOn ho hs hu hz
  let p := invFunOn g Ω
  have hp : DifferentiableOn ℂ p (ball 0 1) := by
    rw [← hg.image_eq]
    exact DifferentiableOn.invFunOn hg.differentiableOn ho hg.injOn
  have hpm : BijOn p (ball 0 1) Ω := hg.bijOn.symm hg.bijOn.invOn_invFunOn.symm
  have hpz : p 0 = z := by
    rw [← hg.map_base]
    exact hg.injOn.leftInvOn_invFunOn hz
  let F := g ∘ f ∘ p
  have hF := hg.differentiableOn.comp (hd.comp hp hpm.mapsTo) (hm.comp hpm.mapsTo)
  have hFm : MapsTo F (ball 0 1) (ball 0 1) := hg.bijOn.mapsTo.comp (hm.comp hpm.mapsTo)
  have hF₀ : F 0 = 0 := by simp only [F, comp_apply, hpz, hfix, hg.map_base]
  have hn : ¬InjOn F (ball 0 1) := by
    intro hj
    apply hi
    intro a ha b hb he
    obtain ⟨x, hx, rfl⟩ := hpm.surjOn ha
    obtain ⟨y, hy, rfl⟩ := hpm.surjOn hb
    exact congrArg p (hj hx hy (congrArg g he))
  have eq : F ∘ g =ᶠ[𝓝 z] g ∘ f := by
    filter_upwards [ho.mem_nhds hz] with a ha
    simp only [F, comp_apply, p, hg.injOn.leftInvOn_invFunOn ha]
  have h₁ := hg.differentiableOn.differentiableAt (ho.mem_nhds hz)
  have h₂ : DifferentiableAt ℂ F (g z) :=
    hF.differentiableAt (isOpen_ball.mem_nhds (hg.bijOn.mapsTo hz))
  have h₃ := eq.deriv_eq
  rw [deriv_comp z h₂ h₁,
    deriv_comp z (show DifferentiableAt ℂ g (f z) by rwa [hfix])
      (hd.differentiableAt (ho.mem_nhds hz)), hg.map_base, hfix, mul_comm (deriv g z)] at h₃
  rw [← mul_right_cancel₀ hg.deriv_ne_zero_base h₃]
  exact norm_deriv_lt_one_of_not_injOn_ball hF hFm hF₀ hn

end TopologyByExample
