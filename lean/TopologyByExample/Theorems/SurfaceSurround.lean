/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceLevelTopology
public import TopologyByExample.Theorems.SurfacePole
import TopologyByExample.Theorems.PlaneTopology.JordanDiscs

/-!
# A surrounding circle in a regular level

A locally connected level separating the centre from the unit
circle contains the image of the unit circle by a homeomorphism of
the plane fixing zero. If the level is locally a line, this image is
open in the level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Metric TauCeti

/-- The image of the unit circle in the plane. -/
def loop (φ : ℂ ≃ₜ ℂ) := φ '' sphere (0 : ℂ) 1

theorem isCompact_loop (φ : ℂ ≃ₜ ℂ) : IsCompact (loop φ) :=
  (isCompact_sphere _ _).image φ.continuous

theorem loop_open {K : Set ℂ} (hk : ∀ x ∈ K, ∃ e : Chart ℂ, x ∈ e.source ∧ Flat K e)
    {φ : ℂ ≃ₜ ℂ} (hs : loop φ ⊆ K) {x : ℂ} (hx : x ∈ loop φ) :
    ∀ᶠ y in 𝓝 x, y ∈ K → y ∈ loop φ := by
  obtain ⟨e, he, hf⟩ := hk x (hs hx)
  obtain ⟨z, hz, rfl⟩ := hx
  let p : Circle := ⟨z, hz⟩
  let q := p / cayley 0
  let γ := fun t ↦ φ ((q * cayley t : Circle) : ℂ)
  have hγ : Continuous γ :=
    φ.continuous.comp (continuous_subtypeVal.comp (continuous_const.mul continuous_cayley))
  have hi : Injective γ := by
    intro a b hab
    have ha : cayley a = cayley b := mul_left_cancel (a := q)
      (show q * cayley a = q * cayley b from Circle.coe_injective (φ.injective hab))
    exact (pole_cayley a).symm.trans ((congrArg (fun c : Circle ↦ pole c) ha).trans (pole_cayley b))
  have h0 : γ 0 = φ z := by
    unfold γ q
    rw [div_mul_cancel p]
  have hm : range γ ⊆ loop φ := by
    rintro _ ⟨t, rfl⟩
    exact mem_image_of_mem _ (q * cayley t).property
  rw [← h0] at he ⊢
  filter_upwards [hf.open_arc hγ hi (fun t ↦ hs (hm (mem_range_self t))) he] with y hy
  exact fun hy' ↦ hm (hy hy')

/-- A function below one at zero and above one on the circle has a
surrounding circle of level one if that level in the disc is locally connected. -/
theorem level_surround {f : ℂ → ℝ} (hc : Continuous f) (h0 : f 0 < 1)
    (h1 : ∀ z ∈ sphere (0 : ℂ) 1, 1 < f z)
    [LocallyConnectedSpace (closedBall (0 : ℂ) 1 ∩ f ⁻¹' {1} : Set ℂ)] :
    ∃ φ : ℂ ≃ₜ ℂ, φ 0 = 0 ∧ loop φ ⊆ closedBall (0 : ℂ) 1 ∩ f ⁻¹' {1} := by
  let K := closedBall (0 : ℂ) 1 ∩ f ⁻¹' {1}
  let V := closedBall (0 : ℂ) 1 ∩ f ⁻¹' Iic 1
  have hk : IsCompact K :=
    (isCompact_closedBall _ _).inter_right (isClosed_singleton.preimage hc)
  have hv : IsClosed V := isClosed_closedBall.inter (isClosed_Iic.preimage hc)
  have hfr : frontier V ⊆ K := by
    intro z hz
    obtain ⟨hz', hz''⟩ := hv.frontier_subset hz
    have hb : z ∈ ball (0 : ℂ) 1 := by
      exact (mem_closedBall.mp hz').lt_of_ne fun he ↦
        (not_lt_of_ge hz'') (h1 z (mem_sphere.mpr he))
    refine ⟨hz', (show f z ≤ 1 from hz'').eq_of_not_lt fun hn ↦ hz.2 ?_⟩
    apply mem_interior_iff_mem_nhds.mpr
    exact inter_mem (closedBall_mem_nhds_of_mem hb) (hc.continuousAt (Iic_mem_nhds hn))
  have hb := isBounded_closedBall.subset (show V ⊆ closedBall (0 : ℂ) 1 from inter_subset_left)
  exact exists_homeomorph_image_sphere_subset_of_mem_filledHull hk
    ⟨subset_filledHull_of_frontier_subset hb hfr ⟨mem_closedBall_self zero_le_one, h0.le⟩,
      fun h ↦ h0.ne h.2⟩

end TopologyByExample.FixedPointIndex.Surface
