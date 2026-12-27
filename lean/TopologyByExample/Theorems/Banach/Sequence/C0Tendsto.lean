/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.C0Coefficients

/-!
# Testing pointwise convergence on the unit vectors of c₀

For uniformly bounded linear maps from c₀, pointwise convergence
to zero can be checked on the unit vectors. No countability of the
index set or the convergence filter is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology
open scoped ZeroAtInfty

namespace TopologyByExample.Banach

variable {E I Z : Type*} [TopologicalSpace I] [DiscreteTopology I]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A uniformly bounded family of operators on c₀ tends pointwise
to zero if it tends to zero on each unit vector. -/
theorem tendsto_zero_of_c0Unit {f : Filter Z} {L : Z → C₀(I, ℝ) →L[ℝ] E}
    {C : ℝ} (hc : 0 < C) (hb : ∀ᶠ z in f, ‖L z‖ ≤ C)
    (hu : ∀ i, Tendsto (fun z ↦ L z (c0Unit i)) f (𝓝 0)) (x : C₀(I, ℝ)) :
    Tendsto (fun z ↦ L z x) f (𝓝 0) := by
  refine Metric.tendsto_nhds.mpr fun ε hp ↦ ?_
  obtain ⟨s, hs⟩ := exists_c0Sum_close x (div_pos (half_pos hp) hc)
  have ht : Tendsto (fun z ↦ L z (c0Sum s x)) f (𝓝 0) := by
    simp only [c0Sum, map_sum, map_smul]
    simpa using tendsto_finsetSum s fun i _ ↦ (hu i).const_smul (x i)
  filter_upwards [hb, Metric.tendsto_nhds.mp ht _ (half_pos hp)] with z hz h
  refine (dist_triangle _ (L z (c0Sum s x)) _).trans_lt ?_
  rw [dist_eq_norm, ← map_sub]
  have hb' := (L z).le_opNorm (x - c0Sum s x)
  have hl := hb'.trans_lt ((mul_le_mul_of_nonneg_right hz (norm_nonneg _)).trans_lt
    ((lt_div_iff₀' hc).mp hs))
  exact (add_lt_add hl h).trans_eq (add_halves _)

end TopologyByExample.Banach
