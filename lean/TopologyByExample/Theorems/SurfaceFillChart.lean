/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceRegularCollar
public import TopologyByExample.Theorems.SurfaceCollarCone
import TauCetiPlane.AlgebraicTopology.Singular.InvarianceOfDomain
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A chart filling a regular level circle

The cone extension is a plane chart by invariance of domain.
On the open exterior it retains the regularity of the prescribed
coordinates. No compatibility at the gluing circle is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Metric

private theorem plane_chart {U : Set ℂ} {F : ℂ → ℂ}
    (ho : IsOpen U) (hc : ContinuousOn F U) (hi : InjOn F U) :
    ∃ d : Chart ℂ, d.source = U ∧ (d : ℂ → ℂ) = F :=
  ⟨OpenPartialHomeomorph.ofContinuousOpenRestrict (hi.toPartialEquiv F U) hc
    (ho.isOpenEmbedding_domRestrict_of_continuousOn_of_injOn
      (E := ℂ) (F := ℂ) hc hi rfl).isOpenMap ho, rfl, rfl⟩

private theorem outer_coordinates {r : ℝ} {H G : ℂ → ℂ} {φ : ℂ ≃ₜ ℂ}
    (he : EqOn H (G ∘ φ) (outside r)) {x : ℂ} (hx : φ.symm x ∈ outside r) :
    H ∘ φ.symm =ᶠ[𝓝 x] G := by
  have ho : IsOpen (outside r) := isOpen_Ioo.preimage continuous_norm
  filter_upwards [φ.symm.continuous.continuousAt (ho.mem_nhds hx)] with y hy
  rw [comp_apply, he hy, comp_apply, φ.apply_symm_apply]

/-- A chart over a closed Jordan disc, compatible with the given
atlas throughout its domain outside that disc. -/
theorem Atlas.Level.fill_chart {A : Atlas ℂ} {f : ℂ → ℝ} {φ : ℂ ≃ₜ ℂ}
    (h : A.Level f (loop φ)) :
    ∃ d : Chart ℂ, φ '' closedBall 0 1 ⊆ d.source ∧
      ∀ x ∈ d.source, x ∉ φ '' closedBall 0 1 → x ∈ A.admits d := by
  obtain ⟨r, G, hr, hg, hs⟩ := h.collar
  obtain ⟨H, hc, hi, he⟩ := hg.fill hr
  have hu : IsOpen (φ.symm ⁻¹' ball 0 r) := isOpen_ball.preimage φ.symm.continuous
  obtain ⟨d, hd, hd'⟩ := plane_chart hu
    (hc.comp φ.symm.continuous.continuousOn (fun _ hy ↦ hy))
    (hi.comp φ.symm.injective.injOn (fun _ hy ↦ hy))
  refine ⟨d, ?_, ?_⟩
  · rw [hd]
    rintro _ ⟨x, hx, rfl⟩
    rw [mem_preimage, φ.symm_apply_apply]
    exact closedBall_subset_ball hr hx
  intro x hx hn
  have hx' : φ.symm x ∈ outside r := by
    rw [hd] at hx
    exact ⟨lt_of_not_ge fun ht ↦ hn ⟨_, mem_closedBall_zero_iff.mpr ht, φ.apply_symm_apply _⟩,
      mem_ball_zero_iff.mp hx⟩
  have hreg : A.RegularAt G x := by
    simpa only [φ.apply_symm_apply] using hs _ (outside_subset _ hx')
  have hr' : A.RegularAt d x := hd'.symm ▸ hreg.congr (outer_coordinates he hx')
  obtain ⟨e, he', h'⟩ := hr'
  exact Atlas.admits_trans he' ⟨Atlas.admits_source he', hx, h'⟩

assert_standard_axioms Atlas.Level.fill_chart

end TopologyByExample.FixedPointIndex.Surface
