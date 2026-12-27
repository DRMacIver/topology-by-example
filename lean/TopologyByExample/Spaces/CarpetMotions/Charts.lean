/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMotions.Cross
public import TopologyByExample.Spaces.CarpetMotions.Flatten

/-!
# Local motions in a polygonal domain

A local elementary chart gives a motion supported in any prescribed neighbourhood.
Boundary charts also give tangential motions preserving the distinguished boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMotions

open Metric CarpetPlane OpenApproximation

variable {B T U : Set P} {x : P}

/-- Locally the domain may be written as a half-plane in elementary coordinates.
A strictly negative bound includes interior charts. -/
def Chart (B : Set P) (x : P) : Prop :=
  ∃ g : P ≃ₜ P, Generated g ∧ g x = 0 ∧ ∃ b : ℝ, ∀ᶠ z in 𝓝 x, z ∈ B ↔ b ≤ (g z).2

/-- A chart flattening a distinguished boundary. -/
def Edge (B T : Set P) (x : P) : Prop :=
  ∃ g : P ≃ₜ P, Generated g ∧ g x = 0 ∧
    ∀ᶠ z in 𝓝 x, (z ∈ B ↔ 0 ≤ (g z).2) ∧ (z ∈ T ↔ (g z).2 = 0)

theorem interior_chart (hx : x ∈ interior B) : Chart B x := by
  let g := (shift x).symm
  have he : g x = 0 := Prod.ext (sub_self _) (sub_self _)
  have hv : -1 < (g x).2 := by rw [he]; exact neg_one_lt_zero
  refine ⟨g, .rigid (isometry_inverse (shift_isometry x)), he, -1, ?_⟩
  filter_upwards [mem_interior_iff_mem_nhds.mp hx,
    (isOpen_lt continuous_const g.continuous.snd).mem_nhds hv] with z hz hz'
  exact iff_of_true hz (le_of_lt hz')

theorem Edge.chart (h : Edge B T x) : Chart B x := by
  obtain ⟨g, hg, he, h⟩ := h
  exact ⟨g, hg, he, 0, h.mono (fun _ hz ↦ hz.1)⟩

theorem outer_edge {c : P} {r : ℝ} (hr : 0 < r) (hx : dist x c = r)
    (hb : ∀ᶠ z in 𝓝 x, z ∈ B ↔ dist z c ≤ r) : Edge B (sphere c r) x := by
  obtain ⟨g, hg, he, hv⟩ := flatten hr hx
  refine ⟨g, hg, he, ?_⟩
  filter_upwards [hb, hv] with z hz hz'
  rw [hz, hz', mem_sphere, sub_nonneg, sub_eq_zero, eq_comm (a := r)]
  exact ⟨Iff.rfl, Iff.rfl⟩

theorem inner_chart {c : P} {r : ℝ} (hr : 0 < r) (hx : dist x c = r)
    (hb : ∀ᶠ z in 𝓝 x, z ∈ B ↔ r ≤ dist z c) : Chart B x := by
  obtain ⟨g, hg, he, hv⟩ := flatten hr hx
  refine ⟨g.trans flipY, hg.trans (.rigid flipY_isometry), ?_, 0, ?_⟩
  · rw [Homeomorph.trans_apply, he]
    exact Prod.ext rfl neg_zero
  · filter_upwards [hb, hv] with z hz hz'
    change z ∈ B ↔ 0 ≤ -(g z).2
    rw [hz, hz', neg_sub, sub_nonneg]

private theorem neighborhood {g : P ≃ₜ P} (he : g x = 0) {b : ℝ}
    (h : ∀ᶠ z in 𝓝 x, z ∈ B ↔ b ≤ (g z).2) (hu : U ∈ 𝓝 x) :
    ∃ C : Patch (g '' B), g ⁻¹' ball (0 : P) C.r ⊆ U := by
  have ht : Tendsto g.symm (𝓝 0) (𝓝 x) := by
    simpa only [← he, g.symm_apply_apply] using g.symm.continuous.tendsto (g x)
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (ht.eventually (h.and hu))
  have h' (z : P) (hz : z ∈ ball (0 : P) r) :
      z ∈ g '' B ↔ -r ≤ z.1 ∧ b ≤ z.2 := by
    have hv : |z.1| < r := by simpa using (fst_bound z 0).trans_lt (mem_ball.mp hz)
    rw [← g.preimage_symm, mem_preimage, (hs hz).1, g.apply_symm_apply,
      and_iff_right (abs_lt.mp hv).1.le]
  refine ⟨⟨r, -r, b, hr, h'⟩, ?_⟩
  intro z hz
  simpa using (hs (show g z ∈ ball 0 r from hz)).2

/-- Local motions, supported in a chosen open set, throughout the charted domain. -/
theorem chart_local (hb : IsCompact B) (hc : ∀ x ∈ B, Chart B x) (hu : IsOpen U) :
    (Motion.supported hb changes U).Local (B ∩ U) := by
  rintro x ⟨hx, hxu⟩
  obtain ⟨g, hg, he, b, hv⟩ := hc _ hx
  obtain ⟨C, hs⟩ := neighborhood he hv (hu.mem_nhds hxu)
  have hi := hb.image g.continuous
  refine ⟨_, pull hg (C.cross hi), (isOpen_ball (x := (0 : P)) (ε := C.r / 8)).preimage
    g.continuous, ?_, within_mono (pull_within hg (C.cross_within hi)) hs, ?_⟩
  · rw [mem_preimage, he]
    exact mem_ball_self (by linarith [C.positive])
  · intro y hy hy' z hz hz'
    exact C.cross_mem hi hy (mem_image_of_mem _ hy'.1) hz (mem_image_of_mem _ hz'.1)

/-- Motions with support in the given collar and preserving the boundary. -/
def tangent (hb : IsCompact B) (T U : Set P) : Motion.Policy changes B hb where
  allows D := D.Within U ∧ ∀ x ∈ B, x ∈ T → D.value x ⊆ T
  initial := ⟨fun _ _ _ h ↦ Or.inl h, fun _ _ hx ↦ singleton_subset_iff.mpr hx⟩
  comp := by
    intro D E h h'
    refine ⟨h.1.trans h'.1 hb, ?_⟩
    rintro x hx hx' y ⟨z, hz, hy⟩
    exact h'.2 _ (D.subset _ hx hz) (h.2 _ hx hx' hz) hy

/-- Local tangential motions along the whole distinguished boundary. -/
theorem edge_local (hb : IsCompact B) (ht : T ⊆ B) (hc : ∀ x ∈ T, Edge B T x)
    (hu : IsOpen U) (hs : T ⊆ U) : (tangent hb T U).Local T := by
  intro x hx
  obtain ⟨g, hg, he, hv⟩ := hc _ hx
  let V := {z | z ∈ T ↔ (g z).2 = 0}
  have hn : U ∩ V ∈ 𝓝 x := inter_mem (hu.mem_nhds (hs hx)) (hv.mono fun _ h ↦ h.2)
  obtain ⟨C, h⟩ := neighborhood he (hv.mono fun _ h ↦ h.1) hn
  have hi := hb.image g.continuous
  let D := pull hg (C.horizontal hi)
  have hw : D.Within (U ∩ V) := within_mono (pull_within hg (C.horizontal_within hi)) h
  have h₀ (y : P) (hy : g y ∈ ball (0 : P) (C.r / 8)) (hyt : y ∈ T) :
      (g y).2 = 0 := (h (show y ∈ g ⁻¹' ball (0 : P) C.r from C.inner hy)).2.mp hyt
  refine ⟨_, D, (isOpen_ball (x := (0 : P)) (ε := C.r / 8)).preimage g.continuous, ?_,
    ⟨within_mono hw inter_subset_left, ?_⟩, ?_⟩
  · rw [mem_preimage, he]
    exact mem_ball_self (by linarith [C.positive])
  · intro y hy hyt z hz
    rcases hw y hy z hz with rfl | ⟨hy', hz'⟩
    · exact hyt
    exact hz'.2.mpr ((C.horizontal_snd hi hz).trans (hy'.2.mp hyt))
  · intro y hy hyt z hz hzt
    exact C.horizontal_mem hi hy hz (mem_image_of_mem g (ht hzt))
      ((h₀ z hz hzt).trans (h₀ y hy hyt).symm)

end TopologyByExample.CarpetMotions
