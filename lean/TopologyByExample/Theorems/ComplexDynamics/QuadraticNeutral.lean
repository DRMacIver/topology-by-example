/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPeriodicRays
public import TopologyByExample.Theorems.CircleTurns
import TopologyByExample.Theorems.ComplexDynamics.QuadraticConnectivity
import MLC.RayLC

/-!
# Irrationally indifferent cycles and local connectedness

Periodic rays landing at periodic points allow the snail lemma to
test the multiplier. If a periodic Julia point has multiplier of
modulus one but not of finite order, then neither the Julia set nor
the filled Julia set is locally connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Complex Filter Function Metric Set Topology
open scoped Real

namespace TopologyByExample

variable {c z w : ℂ} {p : ℕ}

/-- A periodic external direction landing at a point of a connected
quadratic Julia set gives the snail lemma for that return time. -/
theorem deriv_of_periodic_landingDirection (hc : c ∈ mandelbrotSet)
    (hw : w ∈ landingDirections (quadraticExteriorMap c) z) (hp : 0 < p)
    (he : w ^ (2 ^ p) = w) :
    deriv ((quadraticMap c)^[p]) z = 1 ∨ 1 < ‖deriv ((quadraticMap c)^[p]) z‖ := by
  obtain ⟨t, rfl⟩ := range_unitDirection.ge hw.1
  have hθ : ∃ a : ℤ, (2 : ℝ) ^ p * t = t + a := by
    simpa using unitDirection_pow_eq_iff.mp he
  have hb : MLC.ArcOrder.Boettcher c (quadraticExteriorMap c) :=
    ⟨differentiableOn_quadraticExteriorMap hc, (bijOn_quadraticExteriorMap hc).injOn,
      fun _ hw ↦ by simpa using iterate_quadraticExteriorMap hc hw 1,
      tendsto_div_quadraticExteriorMap c⟩
  refine MLC.RayL.snail hb hp hθ ?_
  have ht : Tendsto Real.exp (𝓝[>] 0) (𝓝[>] 1) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · simpa using ((Real.continuous_exp.tendsto 0).mono_left
        (nhdsWithin_le_nhds (s := Ioi 0)))
    · filter_upwards [self_mem_nhdsWithin] with r hr using Real.one_lt_exp_iff.mpr hr
  refine (hw.2.comp ht).congr fun r ↦ ?_
  simp only [Function.comp_apply, MLC.Crossing.rayG,
    unitDirection, Complex.real_smul, ofReal_exp, exp_add]

/-- Every periodic point in a locally connected quadratic Julia set is
repelling or has a root of unity as multiplier. -/
theorem multiplier_of_locallyConnectedSpace_juliaSet [LocallyConnectedSpace (juliaSet c)]
    (hp : 0 < p) (hz : IsPeriodicPt (quadraticMap c) p z) (hj : z ∈ juliaSet c) :
    IsOfFinOrder (deriv ((quadraticMap c)^[p]) z) ∨
      1 < ‖deriv ((quadraticMap c)^[p]) z‖ := by
  obtain ⟨⟨w, hw⟩, -, h⟩ := periodic_rays_of_locallyConnectedSpace hp hz hj
  obtain ⟨m, hm, he⟩ := h w hw
  have hc := mem_mandelbrotSet_of_locallyConnectedSpace_juliaSet (c := c)
  have ht := deriv_of_periodic_landingDirection hc hw (Nat.mul_pos hp hm) he
  have hd := (((differentiable_quadraticMap c).iterate p) z).hasDerivAt
  rw [iterate_mul, (HasDerivAt.iterate z hd hz m).deriv, norm_pow] at ht
  exact ht.imp (fun h ↦ isOfFinOrder_iff_pow_eq_one.mpr ⟨m, hm, h⟩)
    fun h ↦ lt_of_not_ge fun h' ↦ h.not_ge (pow_le_one₀ (norm_nonneg _) h')

/-- Quadratic parameters admitting an irrationally indifferent periodic
point on the Julia set. -/
def quadraticCremerSet : Set ℂ :=
  {c | ∃ p : ℕ, 0 < p ∧ ∃ z ∈ juliaSet c, IsPeriodicPt (quadraticMap c) p z ∧
    ‖deriv ((quadraticMap c)^[p]) z‖ = 1 ∧ ¬ IsOfFinOrder (deriv ((quadraticMap c)^[p]) z)}

/-- A Cremer cycle rules out local connectedness of the Julia set. -/
theorem not_locallyConnectedSpace_juliaSet_of_cremer (hc : c ∈ quadraticCremerSet) :
    ¬ LocallyConnectedSpace (juliaSet c) := by
  rintro h
  obtain ⟨p, hp, z, hj, hz, h1, hn⟩ := hc
  exact (multiplier_of_locallyConnectedSpace_juliaSet hp hz hj).elim hn h1.not_gt

/-- A Cremer cycle also rules out local connectedness of the filled set. -/
theorem not_locallyConnectedSpace_filledJuliaSet_of_cremer (hc : c ∈ quadraticCremerSet) :
    ¬ LocallyConnectedSpace (filledJuliaSet c) :=
  fun h ↦ not_locallyConnectedSpace_juliaSet_of_cremer hc
    ((locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mp h)

end TopologyByExample
