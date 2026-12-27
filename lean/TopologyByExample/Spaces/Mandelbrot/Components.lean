/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MandelbrotSet
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Dynamics.PeriodicPts.Defs
import TopologyByExample.Theorems.ComplexDynamics.RealCentres
import TopologyByExample.Theorems.ComplexDynamics.QuadraticStability
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Connected.LocallyConnected

/-!
# Infinitely many components approaching the left endpoint

Take one centre of each successive critical period. Holomorphic stability
distinguishes their components and a real inverse iteration estimate
locates them arbitrarily close to minus two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample

namespace MandelbrotInterior

/-- There are centres of all consecutive periods starting at two,
in pairwise different interior components, converging to the left
endpoint of the real trace. -/
theorem exists_centres :
    ∃ x : ℕ → MandelbrotInterior,
      (∀ k, minimalPeriod (quadraticMap (x k)) 0 = k + 2) ∧
      Injective (fun k ↦ ConnectedComponents.mk (x k)) ∧
      Tendsto (fun k ↦ (x k : ℂ)) atTop (𝓝 (-2)) := by
  choose c hc hp hg using exists_real_quadratic_centre
  have hpos (k : ℕ) : 0 < minimalPeriod (quadraticMap (c k)) 0 := by
    rw [hp]
    omega
  let x : ℕ → MandelbrotInterior := fun k ↦ ⟨c k,
    mem_interior_mandelbrotSet_of_periodic (hpos k) (isPeriodicPt_minimalPeriod _ _)⟩
  refine ⟨x, hp, ?_, ?_⟩
  · intro i j hij
    have h : x i ∈ connectedComponent (x j) := ConnectedComponents.coe_eq_coe'.mp hij
    have h' : (c i : ℂ) ∈ connectedComponentIn (interior mandelbrotSet) (c j) := by
      rw [connectedComponentIn_eq_image (x j).property]
      exact ⟨x i, h, rfl⟩
    have he := minimalPeriod_eq_of_same_component (hpos j) (hpos i) h'
    rw [hp, hp] at he
    omega
  · have ht : Tendsto c atTop (𝓝 (-2)) := by
      rw [tendsto_iff_dist_tendsto_zero]
      refine squeeze_zero (fun _ ↦ dist_nonneg) (fun k ↦ ?_)
        (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num))
      rw [Real.dist_eq, sub_neg_eq_add, abs_of_nonneg (by linarith [(hc k).1])]
      exact hg k
    simpa only [x, comp_def, Complex.ofReal_neg, Complex.ofReal_ofNat] using
      (Complex.continuous_ofReal.tendsto _).comp ht

/-- The interior has infinitely many components. -/
theorem infinite_connectedComponents : Infinite (ConnectedComponents MandelbrotInterior) := by
  obtain ⟨x, _, hx, _⟩ := exists_centres
  exact Infinite.of_injective _ hx

/-- The components form a countable discrete space. -/
theorem countable_connectedComponents : Countable (ConnectedComponents MandelbrotInterior) := by
  have : LocallyConnectedSpace MandelbrotInterior := isOpen_interior.locallyConnectedSpace
  have : SeparableSpace (ConnectedComponents MandelbrotInterior) :=
    ConnectedComponents.isQuotientMap_coe.separableSpace
  exact separableSpace_iff_countable.mp inferInstance

/-- The interior is disconnected even though its closure lies in the connected
Mandelbrot set. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace MandelbrotInterior := by
  intro h
  have := infinite_connectedComponents
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (ConnectedComponents MandelbrotInterior)
  exact hxy (Subsingleton.elim _ _)

end MandelbrotInterior

end TopologyByExample
