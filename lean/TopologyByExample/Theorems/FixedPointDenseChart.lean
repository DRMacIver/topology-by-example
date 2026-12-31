/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointExterior
import TopologyByExample.Theorems.CWComplexExclusions

/-!
# Compressing fixed points into a dense open set

Rescale a chart box to the unit ball and adjust its parametrisation
so that the centre belongs to a specified dense open set. The radial
compression inside a unit ball then moves all the interior fixed points
into that set, provided there are no fixed points on the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {X : Type*} [TopologicalSpace X]

/-- A homeomorphism supported in a set maps that set onto itself. -/
theorem image_of_supported (ψ : X ≃ₜ X) {W : Set X} (hψ : ∀ x, x ∉ W → ψ x = x) :
    ψ '' W = W := by
  ext x
  obtain ⟨y, rfl⟩ := ψ.surjective x
  rw [ψ.injective.mem_set_image]
  by_cases hy : y ∈ W
  · refine ⟨fun _ ↦ ?_, fun _ ↦ hy⟩
    by_contra h
    exact h ((ψ.injective (hψ _ h)).symm ▸ hy)
  · rw [hψ y hy]

section

variable {m : ℕ} {Y : Type} [MetricSpace Y]
local notation "V" => Fin m → ℝ

open CWComplexes in
private theorem compress_unit_to_dense {e : V → Y} (he : IsOpenEmbedding e)
    {U : Set Y} (hu : IsOpen U) (hd : Dense U)
    {g : Y → Y} (hg : Continuous g) (hb : ∀ x ∈ sphere 0 1, g (e x) ≠ e x) :
    ∃ ψ : Y ≃ₜ Y, (∀ y, y ∉ e '' ball 0 1 → ψ y = y) ∧
      ∀ y ∈ e '' ball 0 1, g y = y → ψ y ∈ U := by
  obtain ⟨_, hz, a, ha, rfl⟩ := hd.exists_mem_open
    (he.isOpenMap (ball 0 (1 / 2)) isOpen_ball) ⟨e 0, 0, mem_ball_self (half_pos one_pos), rfl⟩
  have ha' := (mem_ball_zero_iff.mp ha).le
  let σ := euclideanBallShift a one_pos ha'
  have hσ (x) (hx : x ∉ ball (0 : V) 1) : σ x = x :=
    euclideanBallShift_eq_self a one_pos ha'
      (not_lt.mp (fun h ↦ hx (mem_ball_zero_iff.mpr h)))
  have hs (x) (hx : x ∈ sphere (0 : V) 1) : σ x = x :=
    euclideanBallShift_eq_self a one_pos ha' (mem_sphere_zero_iff_norm.mp hx).ge
  have h₀ : (e ∘ σ) 0 ∈ U := by
    rw [Function.comp_apply, show σ 0 = a from euclideanBallShift_zero a one_pos ha']
    exact hz
  have hb' (x) (hx : x ∈ sphere (0 : V) 1) : g ((e ∘ σ) x) ≠ (e ∘ σ) x := by
    rw [Function.comp_apply, hs x hx]
    exact hb x hx
  obtain ⟨ψ, hψ, hm⟩ := compress_chart_fixed_set (he.comp σ.isOpenEmbedding)
    one_pos le_rfl hu h₀ hg hb'
  have hw : (e ∘ σ) '' ball 0 1 = e '' ball 0 1 := by
    rw [image_comp, image_of_supported σ hσ]
  rw [hw] at hψ
  exact ⟨ψ, hψ, fun y hy ↦ hm y (image_mono ball_subset_closedBall (hw.symm ▸ hy))⟩

/-- A homeomorphism supported in a chart box can compress all the fixed points
there into any dense open set when there are no fixed points on its boundary. -/
theorem compress_box_to_dense {e : V → Y} (he : IsOpenEmbedding e)
    (p : V) {r : ℝ} (hr : 0 < r) {U : Set Y} (hu : IsOpen U) (hd : Dense U)
    {g : Y → Y} (hg : Continuous g) (hb : ∀ x ∈ sphere p r, g (e x) ≠ e x) :
    ∃ ψ : Y ≃ₜ Y, (∀ y, y ∉ e '' ball p r → ψ y = y) ∧
      ∀ y ∈ e '' ball p r, g y = y → ψ y ∈ U := by
  let d : (V) ≃ₜ (V) :=
    (Homeomorph.smulOfNeZero r hr.ne').trans (Homeomorph.addRight p)
  have hdist (x : V) : dist (d x) p = r * ‖x‖ := by
    change dist (r • x + p) p = _
    rw [dist_eq_norm, add_sub_cancel_right, norm_smul, Real.norm_of_nonneg hr.le]
  have hd' : d '' ball 0 1 = ball p r := by
    ext y
    obtain ⟨x, rfl⟩ := d.surjective y
    rw [d.injective.mem_set_image, mem_ball_zero_iff, mem_ball, hdist, mul_lt_iff_lt_one_right hr]
  have hb' (x) (hx : x ∈ sphere (0 : V) 1) : g ((e ∘ d) x) ≠ (e ∘ d) x := by
    refine hb _ (mem_sphere.mpr ?_)
    rw [hdist, mem_sphere_zero_iff_norm.mp hx, mul_one]
  obtain ⟨ψ, hψ, hm⟩ := compress_unit_to_dense (he.comp d.isOpenEmbedding) hu hd hg hb'
  rw [image_comp, hd'] at hψ hm
  exact ⟨ψ, hψ, hm⟩

end

end TopologyByExample.FixedPointIndex
