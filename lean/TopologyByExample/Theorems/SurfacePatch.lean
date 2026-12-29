/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceScalar
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Tactic.Linarith

/-!
# Coordinate functions with support in a chart

Use a smooth bump on the chart to realize the three coefficients of
a local affine perturbation by global functions. The region on which
the bump is one contains a neighbourhood of a compact patch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Metric

namespace Atlas

variable {X : Type*} [TopologicalSpace X]

/-- A compact patch in a chart, with global smooth functions locally
equal to the two coordinates and the constant one. -/
structure Patch (A : Atlas X) where
  /-- The chart on this patch. -/
  chart : Chart X
  /-- It belongs to the given atlas. -/
  mem : chart ∈ A.charts
  /-- The compact patch. -/
  core : Set X
  /-- Compactness of the patch. -/
  compact : IsCompact core
  /-- The patch stays in the chart. -/
  source : core ⊆ chart.source
  /-- The horizontal function. -/
  u : X → ℝ
  /-- The vertical function. -/
  v : X → ℝ
  /-- The constant term. -/
  w : X → ℝ
  /-- Smoothness of the horizontal function. -/
  hu : A.Smooth u
  /-- Smoothness of the vertical function. -/
  hv : A.Smooth v
  /-- Smoothness of the constant term. -/
  hw : A.Smooth w
  /-- Nonnegativity of the constant term. -/
  nonneg : ∀ x, 0 ≤ w x
  /-- The functions have the required germs at the patch. -/
  germs : ∀ x ∈ core, ∀ᶠ y in 𝓝 x, u y = (chart y).re ∧ v y = (chart y).im ∧ w y = 1

variable {A : Atlas X}

theorem exists_patch [T2Space X] {x : X} (hx : x ∈ A.domain) {O : Set X}
    (ho : O ∈ 𝓝 x) :
    ∃ P : Patch A, x ∈ interior P.core ∧ ∀ y ∉ O, P.w y = 0 := by
  obtain ⟨e, he, hx⟩ := hx
  have hne : e.target ∩ e.symm ⁻¹' O ∈ 𝓝 (e x) :=
    inter_mem (e.open_target.mem_nhds (e.map_source hx)) (e.tendsto_symm hx ho)
  obtain ⟨r, hr, hs⟩ := nhds_basis_closedBall.mem_iff.mp hne
  let b : ContDiffBump (e x) := ⟨r / 2, r, by linarith, by linarith⟩
  let S := e.symm '' closedBall (e x) r
  have ht : closedBall (e x) r ⊆ e.target := hs.trans inter_subset_left
  have hS : IsCompact S := (isCompact_closedBall _ _).image_of_continuousOn
    (e.continuousOn_symm.mono ht)
  have hs' : S ⊆ e.source := image_subset_iff.mpr fun z hz ↦ e.map_target (ht hz)
  let w := e.source.indicator (fun y ↦ b (e y))
  have hw (y : X) (hy : y ∈ e.source) : w y = b (e y) := indicator_of_mem hy _
  have h0 (y : X) (hy : y ∉ S) : w y = 0 := by
    by_cases hym : y ∈ e.source
    · rw [hw y hym]
      apply b.zero_of_le_dist
      exact le_of_not_gt fun h ↦ hy ⟨e y, mem_closedBall.mpr h.le, e.left_inv hym⟩
    · exact indicator_of_notMem hym _
  let K := e.symm '' closedBall (e x) (r / 4)
  have hk : closedBall (e x) (r / 4) ⊆ e.target :=
    (closedBall_subset_closedBall (by linarith : r / 4 ≤ r)).trans ht
  have hK : IsCompact K := (isCompact_closedBall _ _).image_of_continuousOn
    (e.continuousOn_symm.mono hk)
  have hxs : x ∈ interior K := by
    apply mem_interior_iff_mem_nhds.mpr
    filter_upwards [e.open_source.mem_nhds hx, (e.continuousAt hx)
      (closedBall_mem_nhds (e x) (by linarith : 0 < r / 4))] with y hy hy'
    exact ⟨e y, hy', e.left_inv hy⟩
  refine ⟨⟨e, he, K, hK, image_subset_iff.mpr fun z hz ↦ e.map_target (hk hz),
    fun y ↦ w y * (e y).re, fun y ↦ w y * (e y).im, w, ?_, ?_, ?_, ?_, ?_⟩, hxs, ?_⟩
  · exact Smooth.of_chart he hS hs' (fun y hy ↦ by rw [h0 y hy, zero_mul])
      (b.contDiff.mul Complex.reCLM.contDiff) fun y hy ↦ by rw [hw y hy]; rfl
  · exact Smooth.of_chart he hS hs' (fun y hy ↦ by rw [h0 y hy, zero_mul])
      (b.contDiff.mul Complex.imCLM.contDiff) fun y hy ↦ by rw [hw y hy]; rfl
  · exact Smooth.of_chart he hS hs' h0 b.contDiff hw
  · intro y
    by_cases hy : y ∈ e.source
    · rw [hw y hy]
      exact b.nonneg
    · simp [w, hy]
  · rintro _ ⟨z, hz, rfl⟩
    have hzb : e (e.symm z) ∈ ball (e x) b.rIn := by
      rw [e.right_inv (hk hz)]
      exact (mem_closedBall.mp hz).trans_lt (by change r / 4 < r / 2; linarith)
    have hym := e.map_target (hk hz)
    filter_upwards [e.open_source.mem_nhds hym,
      (e.continuousAt hym).eventually (b.eventuallyEq_one_of_mem_ball hzb)] with y hy hy'
    simp only [hw y hy, hy', Pi.one_apply, one_mul, and_self]
  · intro y hy
    apply h0
    rintro ⟨z, hz, rfl⟩
    exact hy (hs hz).2

end Atlas

end TopologyByExample.FixedPointIndex.Surface
