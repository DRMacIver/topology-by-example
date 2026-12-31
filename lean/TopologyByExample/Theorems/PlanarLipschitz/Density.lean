/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Exterior
public import Mathlib.MeasureTheory.Measure.Hausdorff
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Complex
import Mathlib.Tactic.Linarith

/-!
# Length density on the frontier of a nonseparating plane continuum

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K S : Set ℂ} {x y p q : ℂ} {δ ρ : ℝ}

/-- A connected set meeting the continuum and reaching the complement
of its interior meets the frontier. -/
theorem touches_frontier (hc : IsPreconnected S) (hx : x ∈ S) (hx' : x ∈ K)
    (hy : y ∈ S) (hy' : y ∉ interior K) :
    ∃ z ∈ S, z ∈ frontier K := by
  by_contra! hn
  have h (z) (hz : z ∈ S) (hk : z ∈ closure K) : z ∈ interior K :=
    not_not.mp fun hm ↦ hn _ hz ⟨hk, hm⟩
  refine hy' (hc.subset_of_closure_inter_subset isOpen_interior
    ⟨x, hx, h x hx (subset_closure hx')⟩ ?_ hy)
  exact fun z hz ↦ h _ hz.2 (closure_mono interior_subset hz.1)

/-- Every sufficiently small circle around a frontier point meets the
frontier. The same interval of radii works at every frontier point. -/
theorem Nonseparating.frontier_sphere (C : Nonseparating K)
    (hx : x ∈ frontier K)
    (hp : p ∈ K) (hq : q ∈ K) (hρ : 0 ≤ ρ) (hd : 2 * ρ ≤ dist p q) :
    ∃ z ∈ sphere x ρ, z ∈ frontier K := by
  have hx' := C.compact.isClosed.frontier_subset hx
  have he : ∃ w ∈ K, ρ ≤ dist w x := by
    by_cases h : ρ ≤ dist p x
    · exact ⟨p, hp, h⟩
    exact ⟨q, hq, by linarith [dist_triangle_right p q x]⟩
  obtain ⟨w, hw, hw'⟩ := he
  have h₀ : dist x x ≤ ρ := by rwa [dist_self]
  have hc : Continuous (fun z ↦ dist z x) := continuous_id.dist continuous_const
  obtain ⟨u, hu, hu'⟩ := C.conn.isPreconnected.intermediate_value hx' hw hc.continuousOn
    (show ρ ∈ Icc (dist x x) (dist w x) from ⟨h₀, hw'⟩)
  have hx'' : x ∈ closure Kᶜ := by rw [closure_compl]; exact hx.2
  have h₁ : ρ ≤ dist C.o x := by
    rw [dist_comm] at hw' ⊢
    exact hw'.trans (C.farther hx' hw)
  obtain ⟨v, hv, hv'⟩ := C.outside.isPreconnected.closure.intermediate_value hx''
    (subset_closure C.outside_o) hc.continuousOn
    (show ρ ∈ Icc (dist x x) (dist C.o x) from ⟨h₀, h₁⟩)
  rw [closure_compl] at hv
  exact touches_frontier (isPreconnected_sphere plane_rank _ _)
    (mem_sphere.mpr hu') hu (mem_sphere.mpr hv') hv

/-- A frontier ball of radius at most half the diameter has Hausdorff
length at least the radius. -/
theorem Nonseparating.frontier_density (C : Nonseparating K)
    (hx : x ∈ frontier K)
    (hp : p ∈ K) (hq : q ∈ K) (hd : 2 * δ ≤ dist p q) :
    ENNReal.ofReal δ ≤ μH[1] (frontier K ∩ ball x δ) := by
  let d (z : ℂ) := dist z x
  have hc : Ioo 0 δ ⊆ d '' (frontier K ∩ ball x δ) := by
    intro ρ hρ
    obtain ⟨z, hz, hz'⟩ := C.frontier_sphere hx hp hq hρ.1.le (by linarith [hρ.2])
    exact ⟨z, ⟨hz', mem_ball.mpr ((mem_sphere.mp hz).trans_lt hρ.2)⟩, mem_sphere.mp hz⟩
  have hl : LipschitzWith 1 d := LipschitzWith.of_dist_le_mul fun z w ↦ by
    rw [NNReal.coe_one, one_mul]
    exact dist_dist_dist_le_left _ _ _
  calc
    ENNReal.ofReal δ = volume (Ioo 0 δ) := by rw [Real.volume_Ioo, sub_zero]
    _ ≤ volume (d '' (frontier K ∩ ball x δ)) := measure_mono hc
    _ ≤ μH[1] (frontier K ∩ ball x δ) := by
      simpa using hl.hausdorffMeasure_image_le zero_le_one (frontier K ∩ ball x δ)

end TopologyByExample.PlanarLipschitz
