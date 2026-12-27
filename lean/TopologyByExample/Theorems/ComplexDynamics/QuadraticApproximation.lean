/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticContinuity
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor
import TopologyByExample.Theorems.IncreasingCompactFamilies

/-!
# Hausdorff approximation by finite sets of preimages

If the filled Julia set has empty interior, the finite sets of
points landing at a fixed point by time n converge to the Julia
set even as the parameter is perturbed. Convergence is uniform on
every compact set of such parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set TopologicalSpace Topology

namespace TopologyByExample

/-- Increasing the delay enlarges the prescribed return set. -/
theorem monotone_periodicPreimages {X : Type*} (f : X → X) (p : ℕ) :
    Monotone (fun n ↦ periodicPreimages f n p) := by
  apply monotone_nat_of_le_succ
  intro n z hz
  change IsPeriodicPt f p (f^[n + 1] z)
  rw [iterate_succ_apply']
  exact IsPeriodicPt.apply (show IsPeriodicPt f p (f^[n] z) from hz)

/-- The finite sets of points reaching a fixed point converge to
the Julia set as the time allowance increases and the parameter
tends to a parameter with no bounded Fatou domain. -/
theorem tendsto_quadraticPeriodicPreimages {c : ℂ} (h : juliaSet c = filledJuliaSet c) :
    Tendsto (fun q : ℕ × ℂ ↦ quadraticPeriodicPreimages q.1 zero_lt_one q.2)
      (atTop ×ˢ 𝓝 c) (𝓝 (quadraticJuliaCompact c)) := by
  have he : quadraticJuliaCompact c = quadraticFilledJuliaCompact c :=
    SetLike.coe_injective h
  rw [he]
  refine tendsto_increasing_nonemptyCompacts (fun n ↦
    continuous_quadraticPeriodicPreimages n zero_lt_one) ?_ ?_ ?_ ?_
  · exact fun _ _ hle b ↦ monotone_periodicPreimages (quadraticMap b) 1 hle
  · exact fun i b ↦ periodicPreimages_subset_boundedOrbitSet (quadraticMap b) i zero_lt_one
  · exact h.ge.trans (juliaSet_subset_closure_eventually_fixed c)
  · exact fun _ ho hsub ↦ (isOpen_setOf_filledJuliaSet_subset ho).mem_nhds hsub

/-- Uniform Hausdorff approximation on compact sets of parameters
whose filled Julia sets have empty interior. -/
theorem tendstoUniformlyOn_quadraticPeriodicPreimages {C : Set ℂ} (hk : IsCompact C)
    (h : ∀ c ∈ C, juliaSet c = filledJuliaSet c) :
    TendstoUniformlyOn (fun n ↦ quadraticPeriodicPreimages n zero_lt_one)
      quadraticJuliaCompact atTop C := by
  exact tendstoUniformlyOn_of_tendsto_prod hk
    (fun c hc ↦ (continuousAt_quadraticJuliaCompact_of_eq (h c hc)).1.continuousWithinAt)
    fun c hc ↦ tendsto_quadraticPeriodicPreimages (h c hc)

/-- In particular this approximation is uniform on compact subsets
of the escape locus. -/
theorem tendstoUniformlyOn_quadraticPeriodicPreimages_of_escape {C : Set ℂ} (hk : IsCompact C)
    (h : C ⊆ mandelbrotSetᶜ) :
    TendstoUniformlyOn (fun n ↦ quadraticPeriodicPreimages n zero_lt_one)
      quadraticJuliaCompact atTop C :=
  tendstoUniformlyOn_quadraticPeriodicPreimages hk
    (fun _ hc ↦ juliaSet_eq_filledJuliaSet_of_notMem (h hc))

end TopologyByExample
