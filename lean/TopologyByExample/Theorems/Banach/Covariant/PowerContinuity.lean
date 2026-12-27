/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.PowerAction
import Mathlib.Topology.UniformSpace.UniformApproximation

/-!
# Continuity of coordinatewise powers

When the exponent is finite each orbit map for the product group is
a uniform limit of orbit maps for vectors with finite support. The
common Lipschitz bound then gives joint continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology
open scoped ENNReal

namespace TopologyByExample.Banach.UniformlyBoundedAction

variable {G K : Type*} [Group G] [NormedAddCommGroup K] [NormedSpace ℝ K]
  (π : UniformlyBoundedAction G K)

theorem dist_act_le (g : G) (x y : K) :
    dist (π.act g x) (π.act g y) ≤ π.bound * dist x y := by
  rw [dist_eq_norm, dist_eq_norm, ← map_sub]
  exact π.norm_act_le g _

variable [TopologicalSpace G]

/-- Continuity of each orbit suffices for joint continuity. -/
theorem continuous (h : ∀ x, Continuous fun g ↦ π.act g x) :
    Continuous fun a : G × K ↦ π.act a.1 a.2 :=
  continuous_prod_of_continuous_lipschitzWith' _ ⟨π.bound, π.bound_pos.le⟩
    (fun g ↦ LipschitzWith.of_dist_le_mul (π.dist_act_le g)) h

/-- Coordinatewise actions on ℓᵖ sums are continuous for finite p. -/
theorem continuous_power (h : ∀ x, Continuous fun g ↦ π.act g x) (ι : Type*)
    {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ⊤) :
    Continuous fun a : (ι → G) × Vectors ι K p ↦ (π.power ι p).act a.1 a.2 := by
  classical
  apply (π.power ι p).continuous
  intro x
  let v (s : Finset ι) : Vectors ι K p := ∑ i ∈ s, lp.single p i (x i)
  have hv : Tendsto v atTop (𝓝 x) := lp.hasSum_single hp x
  have ht : TendstoUniformly (fun s g ↦ (π.power ι p).act g (v s))
      (fun g ↦ (π.power ι p).act g x) atTop := by
    refine Metric.tendstoUniformly_iff.mpr fun ε hε ↦ ?_
    filter_upwards [Metric.tendsto_nhds.mp hv _ (div_pos hε π.bound_pos)] with s hs g
    refine ((π.power ι p).dist_act_le g x (v s)).trans_lt ?_
    rw [dist_comm, mul_comm]
    exact (lt_div_iff₀ π.bound_pos).mp hs
  apply ht.continuous
  apply Eventually.frequently
  refine Eventually.of_forall fun s ↦ ?_
  simp only [v, map_sum, power_single]
  exact continuous_finsetSum _ fun i _ ↦ (lp.isometry_single (E := fun _ : ι ↦ K) i).continuous.comp
    ((h (x i)).comp (continuous_apply i))

end TopologyByExample.Banach.UniformlyBoundedAction
