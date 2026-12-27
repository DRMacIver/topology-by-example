/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.JuliaConjugacy
import TopologyByExample.Theorems.ImplicitSlopes
import TopologyByExample.Theorems.ComplexDynamics.QuadraticTrapping
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCremerLocus
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements

/-!
# Analytic continuation of finite return relations

On an expanding Julia set each equation identifying two distinct
iterates has a simple zero in the spatial variable. Hence any
continuous choice of such a zero varies holomorphically. The
derivative is computed using the divided differences of the two
iterates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

variable {c z : ℂ} {p n : ℕ}

/-- The derivative in the spatial variable of a finite return
relation is nonzero at every solution on an expanding Julia set. -/
theorem IsExpandingQuadratic.returnSlope_ne_zero (hc : IsExpandingQuadratic c)
    (hz : z ∈ juliaSet c) (hp : 0 < p)
    (he : (quadraticMap c)^[p + n] z = (quadraticMap c)^[n] z) :
    quadraticSlope c z z (p + n) - quadraticSlope c z z n ≠ 0 := by
  have hn : quadraticSlope c z z n ≠ 0 := by
    apply (quadraticSlope_self_ne_zero_iff c z n).mpr
    intro j _ hj
    exact hc.zero_notMem_juliaSet (hj ▸ (mapsTo_quadraticMap_juliaSet c).iterate j hz)
  rw [iterate_add_apply] at he
  have hl := hc.one_lt_norm_deriv_of_periodic hp he
    ((mapsTo_quadraticMap_juliaSet c).iterate n hz)
  have hd : deriv ((quadraticMap c)^[p]) ((quadraticMap c)^[n] z) ≠ 1 := by
    intro h
    rw [h, norm_one] at hl
    exact lt_irrefl _ hl
  rw [← (hasDerivAt_quadraticSlope c z (p + n)).deriv, iterate_add,
    deriv_comp z ((differentiable_quadraticMap c).iterate p _)
      ((differentiable_quadraticMap c).iterate n _), (hasDerivAt_quadraticSlope c z n).deriv,
    ← sub_one_mul]
  exact mul_ne_zero (sub_ne_zero.mpr hd) hn

/-- A continuous branch of a finite return equation through a
Julia point at an expanding parameter is differentiable there.
The numerator uses variation of the parameter with the point fixed. -/
theorem IsExpandingQuadratic.hasDerivAt_of_return (hc : IsExpandingQuadratic c)
    {u : ℂ → ℂ} (hu : ContinuousAt u c) (hz : u c ∈ juliaSet c) (hp : 0 < p)
    (he : ∀ᶠ b in 𝓝 c, (quadraticMap b)^[p + n] (u b) = (quadraticMap b)^[n] (u b)) :
    HasDerivAt u
      (-deriv (fun b ↦ (quadraticMap b)^[p + n] (u c) - (quadraticMap b)^[n] (u c)) c /
        (quadraticSlope c (u c) (u c) (p + n) - quadraticSlope c (u c) (u c) n)) c := by
  have hs (k : ℕ) : ContinuousAt (fun b ↦ quadraticSlope b (u b) (u c) k) c :=
    (continuous_quadraticSlope k).continuousAt.comp
      (continuousAt_id.prodMk_nhds (hu.prodMk_nhds continuousAt_const))
  refine hasDerivAt_of_zero_branch
    (F := fun b w ↦ (quadraticMap b)^[p + n] w - (quadraticMap b)^[n] w)
    (c := fun b ↦ quadraticSlope b (u b) (u c) (p + n) - quadraticSlope b (u b) (u c) n)
    ?_ ((hs _).sub (hs _)) (hc.returnSlope_ne_zero hz hp he.self_of_nhds)
    (he.mono fun _ ↦ sub_eq_zero.mpr) ?_
  · exact ((differentiable_quadraticMap_parameter (u c) (p + n)).sub
      (differentiable_quadraticMap_parameter (u c) n) c).hasDerivAt
  · intro b
    rw [sub_mul, ← sub_iterate_quadraticMap, ← sub_iterate_quadraticMap]
    ring

end TopologyByExample
