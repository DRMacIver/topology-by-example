/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
import TopologyByExample.Theorems.ComplexDynamics.QuadraticPotential
import TopologyByExample.Theorems.ComplexDynamics.EscapingDerivatives
import MLC.NoTwins
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Expansion away from the critical orbit

The Julia set can be approximated by escaping points. When it misses
the closed critical orbit, a uniform neighbourhood of each of its
points supports every inverse branch of every iterate. This forces
uniform growth of the derivatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter

namespace TopologyByExample

variable {c : ℂ}

/-- The closed forward orbit of the critical point, including the point itself. -/
noncomputable def quadraticCriticalClosure (c : ℂ) : Set ℂ :=
  closure (range fun n : ℕ ↦ (quadraticMap c)^[n] 0)

/-- The critical point belongs to its closed forward orbit. -/
theorem zero_mem_quadraticCriticalClosure (c : ℂ) : 0 ∈ quadraticCriticalClosure c :=
  subset_closure (mem_range.mpr ⟨0, rfl⟩)

/-- Derivatives tend uniformly to infinity on a Julia set separated
from the critical orbit. -/
theorem eventually_lt_norm_deriv_quadraticMap
    (h : Disjoint (juliaSet c) (quadraticCriticalClosure c)) {A : ℝ} (ha : 0 < A) :
    ∀ᶠ n : ℕ in atTop, ∀ z ∈ juliaSet c, A < ‖deriv ((quadraticMap c)^[n]) z‖ := by
  have hd : juliaSet c ⊆ closure (filledJuliaSet c)ᶜ := by
    rw [juliaSet, frontier_eq_closure_inter_closure]
    exact inter_subset_right
  have ho : IsOpen (quadraticCriticalClosure c)ᶜ := isClosed_closure.isOpen_compl
  obtain ⟨r, hr, hs⟩ := (isCompact_juliaSet c).exists_thickening_subset_open ho
    (fun _ hz hw ↦ disjoint_left.mp h hz hw)
  have hm : MapsTo (quadraticMap c) (juliaSet c) (juliaSet c) :=
    fun _ hz ↦ quadraticMap_mem_juliaSet_iff.mpr hz
  refine eventually_lt_norm_deriv_of_escape (F := fun n : ℕ ↦ (quadraticMap c)^[n])
    (isCompact_juliaSet c) hd (differentiable_quadraticMap c).iterate hm.iterate
    (fun _ hw ↦ tendsto_quadraticMap_cobounded_iff.mpr hw) hr ?_ ha
  intro n z hz
  obtain ⟨g, hg, hf, he⟩ := MLC.Quad.NT.exists_inverse_branch c
    (a := (quadraticMap c)^[n] z) hr n z
    (fun j _ _ hb ↦ hs (ball_subset_thickening (hm.iterate n hz) r hb)
      (subset_closure (mem_range.mpr ⟨j, rfl⟩))) (mem_ball_self hr)
  exact ⟨g, hg, fun _ hu ↦ hf _ hu, he⟩

/-- A Julia set disjoint from the closed critical orbit is expanding. -/
theorem isExpandingQuadratic_of_disjoint
    (h : Disjoint (juliaSet c) (quadraticCriticalClosure c)) : IsExpandingQuadratic c :=
  ((eventually_gt_atTop 0).and (eventually_lt_norm_deriv_quadraticMap h one_pos)).exists

/-- If the critical point escapes, its entire closed orbit is separated
from the filled set by a positive level of the escape rate. -/
theorem disjoint_filledJuliaSet_quadraticCriticalClosure (hc : c ∉ mandelbrotSet) :
    Disjoint (filledJuliaSet c) (quadraticCriticalClosure c) := by
  have hs : quadraticCriticalClosure c ⊆
      {z | quadraticPotential c 0 ≤ quadraticPotential c z} := by
    apply closure_minimal _ (isClosed_le continuous_const (continuous_quadraticPotential_right c))
    rintro _ ⟨n, rfl⟩
    change quadraticPotential c 0 ≤ quadraticPotential c ((quadraticMap c)^[n] 0)
    rw [quadraticPotential_iterate]
    exact le_mul_of_one_le_left (quadraticPotential_nonneg c 0)
      (one_le_pow₀ (by norm_num))
  refine disjoint_left.mpr fun z hz hw ↦ hc ?_
  exact mem_filledJuliaSet_iff_potential_nonpos.mpr
    ((hs hw).trans (mem_filledJuliaSet_iff_potential_nonpos.mp hz))

/-- Outside the Mandelbrot set the Julia set is expanding. -/
theorem isExpandingQuadratic_of_notMem (hc : c ∉ mandelbrotSet) : IsExpandingQuadratic c :=
  isExpandingQuadratic_of_disjoint ((disjoint_filledJuliaSet_quadraticCriticalClosure hc).mono_left
    (isCompact_filledJuliaSet c).isClosed.frontier_subset)

end TopologyByExample
