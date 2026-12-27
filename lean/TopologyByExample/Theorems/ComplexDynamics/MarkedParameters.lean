/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.JuliaSections
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticParameterBounds
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements

/-!
# Full compact parameter sets for arbitrary marked points

A single bound controls all the filled Julia sets over the locus
where the marked point stays bounded. This gives a description
by polynomial inequalities and shows the complement is connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Metric Bornology

namespace TopologyByExample

variable {z c w : ℂ}

/-- The orbit condition for a fixed starting point in the parameter plane. -/
theorem mem_markedMandelbrotSet_iff :
    c ∈ markedMandelbrotSet z ↔ IsBounded (range fun n : ℕ ↦ (quadraticMap c)^[n] z) :=
  Iff.rfl

/-- Making the marked point fixed gives a canonical element of its parameter set. -/
theorem sub_sq_mem_markedMandelbrotSet (z : ℂ) : z - z ^ 2 ∈ markedMandelbrotSet z := by
  have h : IsFixedPt (quadraticMap (z - z ^ 2)) z := by
    change z ^ 2 + (z - z ^ 2) = z
    ring
  exact isBounded_singleton.subset (range_subset_iff.mpr fun n ↦
    show (quadraticMap (z - z ^ 2))^[n] z = z from (h.iterate n).eq)

/-- All marked parameter sets are nonempty. -/
theorem nonempty_markedMandelbrotSet (z : ℂ) : (markedMandelbrotSet z).Nonempty :=
  ⟨_, sub_sq_mem_markedMandelbrotSet z⟩

/-- Changing the sign of the marked point does not change the locus. -/
theorem markedMandelbrotSet_neg (z : ℂ) : markedMandelbrotSet (-z) = markedMandelbrotSet z :=
  Set.ext fun _ ↦ neg_mem_filledJuliaSet_iff

/-- The marked parameter locus is a compact subset of the plane. -/
theorem isCompact_markedMandelbrotSet (z : ℂ) : IsCompact (markedMandelbrotSet z) := by
  refine (isCompact_closedBall 0 (max 8 (2 * ‖z‖ ^ 2))).of_isClosed_subset
    (isClosed_markedMandelbrotSet z) fun c hc ↦ ?_
  rw [mem_closedBall, dist_zero_right]
  exact norm_parameter_le_of_mem_filledJuliaSet hc

/-- A bound linear in the marked point for every bounded orbit of the same map. -/
theorem norm_le_of_mem_markedMandelbrotSet (hc : c ∈ markedMandelbrotSet z)
    (hw : w ∈ filledJuliaSet c) : ‖w‖ ≤ max 4 (2 * ‖z‖) := by
  have h := mem_filledJuliaSet_iff.mp hw 1
  change ‖w ^ 2 + c‖ ≤ max 2 ‖c‖ at h
  have hl := norm_sub_le (w ^ 2 + c) c
  rw [add_sub_cancel_right, norm_pow] at hl
  have hq := norm_parameter_le_of_mem_filledJuliaSet (z := z) hc
  have hb : max 2 ‖c‖ ≤ max 8 (2 * ‖z‖ ^ 2) :=
    max_le ((show (2 : ℝ) ≤ 8 by norm_num).trans (le_max_left _ _)) hq
  rcases le_total 8 (2 * ‖z‖ ^ 2) with he | he
  · rw [max_eq_right he] at hb hq
    exact le_max_of_le_right (by nlinarith [norm_nonneg z])
  rw [max_eq_left he] at hb hq
  exact le_max_of_le_left (by nlinarith)

/-- A uniform finite-iterate test for each marked locus. -/
theorem mem_markedMandelbrotSet_iff_forall :
    c ∈ markedMandelbrotSet z ↔
      ∀ n : ℕ, ‖(quadraticMap c)^[n] z‖ ≤ max 4 (2 * ‖z‖) := by
  refine ⟨fun hc n ↦ norm_le_of_mem_markedMandelbrotSet hc
    ((iterate_mem_boundedOrbitSet_iff n).mpr hc), fun h ↦ ?_⟩
  apply (mem_markedMandelbrotSet_iff).mpr
  refine isBounded_iff_forall_norm_le.mpr ⟨max 4 (2 * ‖z‖), ?_⟩
  rintro _ ⟨n, rfl⟩
  exact h n

/-- For every marked point the escaping parameters form a connected open set. -/
theorem isConnected_compl_markedMandelbrotSet (z : ℂ) :
    IsConnected (markedMandelbrotSet z)ᶜ :=
  isConnected_compl_of_forall_norm_le (R := fun _ ↦ max 4 (2 * ‖z‖))
    (differentiable_quadraticMap_parameter z) (fun _ ↦ mem_markedMandelbrotSet_iff_forall)
    (isCompact_markedMandelbrotSet z).isBounded

/-- A mark outside the radius-two disc can be bounded only at escaping parameters. -/
theorem notMem_mandelbrotSet_of_mem_markedMandelbrotSet (hz : 2 < ‖z‖)
    (hc : c ∈ markedMandelbrotSet z) : c ∉ mandelbrotSet := by
  intro hm
  have h := mem_mandelbrotSet_iff.mp hm 1
  have h' := mem_filledJuliaSet_iff.mp (show z ∈ filledJuliaSet c from hc) 0
  simp only [iterate_one, quadraticMap, MLC.f, zero_pow, ne_eq, OfNat.ofNat_ne_zero,
    not_false_eq_true, zero_add] at h
  exact hz.not_ge (h'.trans (max_le le_rfl h))

end TopologyByExample
