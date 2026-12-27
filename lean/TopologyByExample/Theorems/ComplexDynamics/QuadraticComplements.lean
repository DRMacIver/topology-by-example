/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.HolomorphicHulls
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticTraps

/-!
# Fullness and escape in quadratic dynamics

Neither the Mandelbrot set nor any quadratic filled Julia set separates the plane.
Both results follow from the maximum modulus principle on bounded complementary
components. For an escaping parameter we also obtain a bounded connected open set
around the filled Julia set, avoiding the critical value and containing its own
inverse image with room to spare.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Function Bornology TauCeti

namespace TopologyByExample

/-- The quadratic is entire in the dynamical variable. -/
theorem differentiable_quadraticMap (c : ℂ) : Differentiable ℂ (quadraticMap c) :=
  (differentiable_id.pow 2).add (differentiable_const c)

/-- A finite iterate is entire in the parameter for every fixed initial point. -/
theorem differentiable_quadraticMap_parameter (z : ℂ) (n : ℕ) :
    Differentiable ℂ (fun c ↦ (quadraticMap c)^[n] z) := by
  induction n with
  | zero => exact differentiable_const _
  | succ n ih =>
    simp only [iterate_succ_apply']
    exact (ih.pow 2).add differentiable_id

/-- The Mandelbrot set does not separate the parameter plane. -/
theorem isConnected_compl_mandelbrotSet : IsConnected mandelbrotSetᶜ :=
  isConnected_compl_of_forall_norm_le (R := fun _ ↦ 2)
    (differentiable_quadraticMap_parameter 0) (fun _ ↦ mem_mandelbrotSet_iff)
    isCompact_mandelbrotSet.isBounded

/-- No quadratic filled Julia set separates its dynamical plane. -/
theorem isConnected_compl_filledJuliaSet (c : ℂ) : IsConnected (filledJuliaSet c)ᶜ :=
  isConnected_compl_of_forall_norm_le (R := fun _ ↦ max 2 ‖c‖)
    ((differentiable_quadraticMap c).iterate) (fun _ ↦ mem_filledJuliaSet_iff)
    (isCompact_filledJuliaSet c).isBounded

/-- Every point in a filled Julia set has its negative in the same set. -/
theorem neg_mem_filledJuliaSet_iff {c z : ℂ} :
    -z ∈ filledJuliaSet c ↔ z ∈ filledJuliaSet c := by
  rw [← quadraticMap_mem_filledJuliaSet_iff, ← quadraticMap_mem_filledJuliaSet_iff (z := z)]
  simp only [quadraticMap, MLC.f, neg_sq]

/-- A quadratic always has a fixed point. -/
theorem exists_quadraticMap_fixed (c : ℂ) : ∃ z, quadraticMap c z = z := by
  obtain ⟨w, hw⟩ := IsAlgClosed.exists_pow_nat_eq (1 - 4 * c) (n := 2) two_pos
  refine ⟨(1 + w) / 2, ?_⟩
  unfold quadraticMap MLC.f
  linear_combination hw / 4

/-- Each filled Julia set contains a fixed point and in particular is nonempty. -/
theorem nonempty_filledJuliaSet (c : ℂ) : (filledJuliaSet c).Nonempty := by
  obtain ⟨z, hz⟩ := exists_quadraticMap_fixed c
  have h : MapsTo (quadraticMap c) {z} {z} := mapsTo_singleton.mpr hz
  exact ⟨z, subset_boundedOrbitSet isBounded_singleton h (mem_singleton _)⟩

/-- A trapping domain for inverse iteration outside the Mandelbrot set. -/
structure IsQuadraticTrap (c : ℂ) (U : Set ℂ) : Prop where
  /-- The domain is open. -/
  isOpen : IsOpen U
  /-- It is connected. -/
  isConnected : IsConnected U
  /-- The domain is bounded. -/
  isBounded : IsBounded U
  /-- It has no bounded complementary components. -/
  full : filledHull U ⊆ U
  /-- The critical value stays outside its closure. -/
  avoids : c ∉ closure U
  /-- All bounded orbits belong to it. -/
  contains : filledJuliaSet c ⊆ U
  /-- The inverse image of the closure is still in the domain. -/
  backward : quadraticMap c ⁻¹' closure U ⊆ U

/-- The first escape level supplies a connected trap disjoint from the critical value. -/
theorem exists_quadraticTrap {c : ℂ} (hc : c ∉ mandelbrotSet) :
    ∃ U, IsQuadraticTrap c U := by
  obtain ⟨n, R, hR, hn, h⟩ := exists_strict_escape_level hc
  let U := (quadraticMap c)^[n] ⁻¹' ball 0 R
  have hd := (differentiable_quadraticMap c).iterate n
  have hcl : closure U ⊆ (quadraticMap c)^[n] ⁻¹' closedBall 0 R :=
    closure_minimal (preimage_mono ball_subset_closedBall)
      (isClosed_closedBall.preimage hd.continuous)
  have hk : filledJuliaSet c ⊆ U := by
    intro z hz
    simp only [U, mem_preimage, mem_ball, dist_zero_right]
    exact (mem_filledJuliaSet_iff.mp hz n).trans_lt hR
  have hb : U ⊆ closedBall 0 R :=
    (subset_closure.trans hcl).trans
      (antitone_iterate_preimage (preimage_quadraticMap_closedBall_subset hR.le) (Nat.zero_le n))
  refine ⟨U, isOpen_ball.preimage hd.continuous,
    ⟨(nonempty_filledJuliaSet c).mono hk, isPreconnected_quadraticMap_level h⟩,
    isBounded_closedBall.subset hb, (filledHull_preimage_ball hd R).le, ?_, hk,
    preimage_closure_quadraticMap_level_subset hR n⟩
  intro hy
  have := hcl hy
  rw [mem_preimage, mem_closedBall, dist_zero_right] at this
  exact hn.not_ge this

end TopologyByExample
