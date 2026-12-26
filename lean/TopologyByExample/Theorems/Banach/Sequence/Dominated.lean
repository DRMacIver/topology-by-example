/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Topology.UniformSpace.UniformApproximation

/-!
# Continuity of dominated maps into ℓᵖ sums

Under a fixed ℓᵖ majorant and for p finite, coordinatewise continuity
suffices for norm continuity. The finitely supported approximations
converge uniformly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology
open scoped ENNReal

namespace TopologyByExample.Banach

variable {X ι : Type*} [TopologicalSpace X] {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- A coordinatewise continuous map dominated by a fixed ℓᵖ family is
norm continuous for finite p. -/
theorem continuous_lp_of_dominated (hp : p ≠ ∞) {f : X → lp E p}
    (hc : ∀ i, Continuous fun x ↦ f x i)
    {g : ι → ℝ} (hg : Memℓp g p) (h : ∀ x i, ‖f x i‖ ≤ g i) : Continuous f := by
  classical
  let w : lp (fun _ : ι ↦ ℝ) p := ⟨g, hg⟩
  let u (s : Finset ι) (x : X) : lp E p := ∑ i ∈ s, lp.single p i (f x i)
  have ht : TendstoUniformly u f atTop := by
    refine Metric.tendstoUniformly_iff.mpr fun ε hε ↦ ?_
    have hw : Tendsto (fun s : Finset ι ↦ ∑ i ∈ s, lp.single (E := fun _ : ι ↦ ℝ) p i (w i))
        atTop (𝓝 w) := lp.hasSum_single hp w
    filter_upwards [Metric.tendsto_nhds.mp hw ε hε] with s hs x
    rw [dist_comm, dist_eq_norm] at hs
    rw [dist_eq_norm]
    refine lt_of_le_of_lt (lp.norm_mono (zero_lt_one.trans_le (Fact.out : 1 ≤ p)).ne' ?_) hs
    intro i
    simp only [u, lp.coeFn_sub, Pi.sub_apply, lp.coeFn_sum, Finset.sum_apply,
      lp.single_apply, Finset.sum_pi_single]
    by_cases hi : i ∈ s
    · simp [hi]
    · simp only [ite_eq_right hi, sub_zero]
      exact (h x i).trans (Real.le_norm_self _)
  apply ht.continuous
  exact (Eventually.of_forall fun s ↦ continuous_finsetSum s fun i _ ↦
    (lp.isometry_single (E := E) (p := p) i).continuous.comp (hc i)).frequently

end TopologyByExample.Banach
