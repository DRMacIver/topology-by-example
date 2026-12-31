/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceCircleExtension
public import TopologyByExample.Theorems.SurfaceDiscImage
public import TauCetiPlane.Analysis.Complex.Conformal.Jordan.Complement
import TauCetiPlane.Topology.Homeomorph.Piecewise

/-!
# Extending on the complementary domain of a chart disc

Use the exterior part of Carathéodory's theorem and correct the boundary
parametrization through a family of circle maps ending in an isometry.
Far from the disc the extension is a holomorphic injection after a
single real linear coordinate change.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Function Filter Bornology TauCeti

namespace TopologyByExample.FixedPointIndex.Surface

private theorem adjust_circle {f g : ℂ → ℂ} {C : Set ℂ}
    (hf : ContinuousOn f (sphere 0 1)) (hb : BijOn f (sphere 0 1) C)
    (hg : ContinuousOn g (sphere 0 1)) (hc : BijOn g (sphere 0 1) C) :
    ∃ T : ℂ ≃ₜ ℂ, (∀ z, ‖T z‖ = ‖z‖) ∧ EqOn f (g ∘ T) (sphere 0 1) ∧
      ∃ A : ℂ ≃L[ℝ] ℂ, ∀ z, 2 ≤ ‖z‖ → T z = A z := by
  let F : sphere (0 : ℂ) 1 ≃ₜ C :=
    Continuous.homeoOfEquivCompactToT2 (f := hb.equiv f) (hf.mapsToRestrict hb.mapsTo)
  let G : sphere (0 : ℂ) 1 ≃ₜ C :=
    Continuous.homeoOfEquivCompactToT2 (f := hc.equiv g) (hg.mapsToRestrict hc.mapsTo)
  let σ : Circle ≃ₜ Circle := F.trans G.symm
  obtain ⟨T, ht, hs, ha⟩ := circle_extension σ
  refine ⟨T, ht, fun z hz ↦ ?_, ha⟩
  let u : Circle := ⟨z, hz⟩
  change f z = g (T u)
  rw [hs]
  exact congrArg Subtype.val (G.apply_symm_apply (F ⟨z, hz⟩)).symm

theorem unit_extension {e : OpenPartialHomeomorph ℂ ℂ} (he : closedBall 0 1 ⊆ e.source) :
    ∃ H : ℂ ≃ₜ ℂ, EqOn H e (closedBall 0 1) ∧
      ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (closedBall 0 1)ᶜ ∧ InjOn g (closedBall 0 1)ᶜ ∧
        ∃ A : ℂ ≃L[ℝ] ℂ, ∀ z, 2 ≤ ‖z‖ → ‖A z‖ = ‖z‖ ∧ H z = g (A z) := by
  have hs := sphere_subset_closedBall.trans he
  have hc := e.continuousOn.mono hs
  have hi := e.injOn.mono hs
  have hj := (isJordanCurve_sphere (0 : ℂ) zero_lt_one).image hc hi
  obtain ⟨g, hg, hd, hb, hu, ht, -⟩ := hj.exists_homeomorph_compl_ball_compl_filledHull_sdiff
  rw [disc_filledHull he] at hb
  have hs' : sphere (0 : ℂ) 1 ⊆ (ball 0 1)ᶜ := by
    intro x hx
    simp [mem_sphere_zero_iff_norm.mp hx]
  obtain ⟨T, hT, heq, A, hA⟩ := adjust_circle hc hi.bijOn_image (hg.mono hs') hu
  have hm : MapsTo T (ball 0 1)ᶜ (ball 0 1)ᶜ := by
    intro z hz
    simpa [mem_ball_zero_iff, hT] using hz
  have hb' : BijOn T (closedBall 0 1)ᶜ (closedBall 0 1)ᶜ := by
    have hp : T ⁻¹' (closedBall 0 1)ᶜ = (closedBall 0 1)ᶜ := by
      ext z
      simp [hT]
    simpa only [hp] using (T.bijective.bijOn_preimage (t := (closedBall 0 1)ᶜ))
  have ht' : Tendsto T (cobounded ℂ) (cobounded ℂ) := by
    rw [← tendsto_norm_atTop_iff_cobounded]
    simpa [hT] using (tendsto_norm_cobounded_atTop (E := ℂ))
  obtain ⟨H, he', hH⟩ := exists_homeomorph_of_bijOn_closedBall_compl
    (e.continuousOn.mono he) (e.injOn.mono he).bijOn_image
    (hg.comp T.continuous.continuousOn hm) (hb.comp hb') heq (ht.comp ht')
  refine ⟨H, he', g, hd, hb.injOn, A, fun z hz ↦ ?_⟩
  have hz' : z ∈ (closedBall (0 : ℂ) 1)ᶜ := by
    rw [mem_compl_iff, mem_closedBall_zero_iff]
    exact not_le.mpr (lt_of_lt_of_le one_lt_two hz)
  rw [← hA z hz, hT, hH hz']
  exact ⟨rfl, rfl⟩

end TopologyByExample.FixedPointIndex.Surface
