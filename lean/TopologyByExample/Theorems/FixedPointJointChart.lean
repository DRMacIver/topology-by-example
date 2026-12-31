/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Crosswalk.AssertDecl

/-!
# One chart for two points

In a connected Hausdorff manifold, the union of the charts containing a
given point is closed as well as open. Near a point outside this union,
homeomorphisms supported in a chart can move the point to each of its
neighbours while fixing the given point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Metric Set Topology

namespace TopologyByExample.FixedPointIndex

open CWComplexes

variable {X : Type} [TopologicalSpace X] [T2Space X] {m : ℕ}

private theorem move_in_chart {e : (Fin m → ℝ) → X} (he : IsOpenEmbedding e)
    {y : X} (hy : y ∉ range e) {a : Fin m → ℝ} (ha : a ∈ ball 0 (1 / 4)) :
    ∃ h : X ≃ₜ X, h (e 0) = e a ∧ h y = y := by
  let f : ball (0 : Fin m → ℝ) 1 → X := fun u ↦ e u.val
  have hf : IsOpenEmbedding f := he.comp isOpen_ball.isOpenEmbedding_subtypeVal
  let d := hf.isEmbedding.toHomeomorph
  have hr : (0 : ℝ) < 1 / 2 := by norm_num
  rw [mem_ball, dist_zero_right] at ha
  have ha' : ‖a‖ ≤ 1 / 2 / 2 := by linarith
  let ψ := euclideanBallShift a hr ha'
  have hψ (v : Fin m → ℝ) (hv : 1 / 2 ≤ ‖v‖) : ψ v = v :=
    euclideanBallShift_eq_self a hr ha' hv
  have hr' : (1 : ℝ) / 2 < 1 := by norm_num
  refine ⟨extendBallHomeo hf.isOpen_range d ψ hr' hψ, ?_, ?_⟩
  · have h₀ : ψ 0 = a := euclideanBallShift_zero a hr ha'
    have h₁ : ψ 0 ∈ ball 0 1 := by rw [mem_ball, dist_zero_right, h₀]; linarith
    have h := extendBallHomeo_apply_of_mem hf.isOpen_range d ψ hr' hψ
      ⟨0, mem_ball_self one_pos⟩ h₁
    exact h.trans (congrArg e h₀)
  apply extendBallHomeo_apply_of_notMem
  rintro ⟨v, rfl⟩
  exact hy ⟨v.val, rfl⟩

private theorem chart_contains [ConnectedSpace X]
    (hc : ∀ x : X, ∃ e : (Fin m → ℝ) → X, IsOpenEmbedding e ∧ e 0 = x)
    (z y : X) :
    ∃ e : (Fin m → ℝ) → X, IsOpenEmbedding e ∧ z ∈ range e ∧ y ∈ range e := by
  let S := {x : X | ∃ e : (Fin m → ℝ) → X, IsOpenEmbedding e ∧ x ∈ range e ∧ y ∈ range e}
  have ho : IsOpen S := by
    refine isOpen_iff_forall_mem_open.mpr ?_
    rintro x ⟨e, he, hx, hy⟩
    exact ⟨range e, fun _ ht ↦ ⟨e, he, ht, hy⟩, he.isOpen_range, hx⟩
  have hco : IsOpen Sᶜ := by
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    obtain ⟨e, he, rfl⟩ := hc x
    have hy : y ∉ range e := fun h ↦ hx ⟨e, he, ⟨0, rfl⟩, h⟩
    refine ⟨e '' ball 0 (1 / 4), ?_, he.isOpenMap _ isOpen_ball,
      ⟨0, mem_ball_self (by norm_num), rfl⟩⟩
    rintro _ ⟨a, ha, rfl⟩ ⟨f, hf, ⟨u, hu⟩, ⟨v, hv⟩⟩
    obtain ⟨h, h₀, h₁⟩ := move_in_chart he hy ha
    exact hx ⟨h.symm ∘ f, h.symm.isOpenEmbedding.comp hf,
      ⟨u, h.symm_apply_eq.mpr (hu.trans h₀.symm)⟩,
      ⟨v, h.symm_apply_eq.mpr (hv.trans h₁.symm)⟩⟩
  obtain ⟨e, he, hy⟩ := hc y
  have hs : S = univ :=
    IsClopen.eq_univ ⟨isOpen_compl_iff.mp hco, ho⟩ ⟨y, e, he, ⟨0, hy⟩, ⟨0, hy⟩⟩
  exact hs.ge (mem_univ z)

/-- In a connected Hausdorff manifold, choose a chart centred at `z` which
contains `y` in the image of the open ball of radius one half. -/
theorem joint_chart [ConnectedSpace X] (_hm : 1 ≤ m)
    (hc : ∀ x : X, ∃ e : (Fin m → ℝ) → X, IsOpenEmbedding e ∧ e 0 = x)
    (z y : X) :
    ∃ e : (Fin m → ℝ) → X, IsOpenEmbedding e ∧ e 0 = z ∧ y ∈ e '' ball 0 (1 / 2) := by
  obtain ⟨e, he, ⟨a, ha⟩, ⟨b, hb⟩⟩ := chart_contains hc z y
  let r := 2 * ‖b - a‖ + 1
  have hr : 0 < r := by unfold r; positivity
  let d : (Fin m → ℝ) ≃ₜ (Fin m → ℝ) :=
    (Homeomorph.smulOfNeZero r hr.ne').trans (Homeomorph.addRight a)
  refine ⟨e ∘ d, he.comp d.isOpenEmbedding, ?_, r⁻¹ • (b - a), ?_, ?_⟩
  · change e (r • (0 : Fin m → ℝ) + a) = z
    rw [smul_zero, zero_add, ha]
  · rw [mem_ball, dist_zero_right, norm_smul, norm_inv, Real.norm_of_nonneg hr.le,
      inv_mul_lt_iff₀ hr]
    unfold r
    linarith
  · change e (r • r⁻¹ • (b - a) + a) = y
    rw [smul_inv_smul₀ hr.ne', sub_add_cancel, hb]

assert_standard_axioms joint_chart

end TopologyByExample.FixedPointIndex
