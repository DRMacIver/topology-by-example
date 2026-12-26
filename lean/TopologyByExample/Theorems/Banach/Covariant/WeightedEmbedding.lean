/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.WeightedOrbit
public import TopologyByExample.Theorems.Banach.Covariant.AffineUniform
import TopologyByExample.Theorems.Banach.Covariant.PowerContinuity
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Uniform Hilbert embeddings for powers of discrete groups

A nonzero weight on each coordinate makes the weighted orbit map
a topological embedding. Geometric weights work for the countable
power of any discrete group. This also gives uniform embeddings of
affine groups with acting group such a power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Filter Topology
open scoped TopologyByExample.Banach.Semidirect

namespace TopologyByExample.Banach.UniformlyBoundedAction

variable {G ι : Type*} [Group G] [TopologicalSpace G] [DiscreteTopology G] [DecidableEq G]

theorem isEmbedding_weightedOrbit {a : Vectors ι ℝ 2} (ha : ∀ i, a i ≠ 0) :
    IsEmbedding (weightedOrbit a : (ι → G) → _) := by
  have hc : Continuous (weightedOrbit a : (ι → G) → _) :=
    ((regular G).continuous_power (fun _ ↦ continuous_of_discreteTopology) ι
      (by simp : (2 : ENNReal) ≠ ⊤)).comp (continuous_id.prodMk continuous_const)
  refine ⟨isInducing_iff_nhds.mpr fun g ↦ le_antisymm (hc.tendsto g).le_comap ?_, ?_⟩
  · apply tendsto_id'.mp
    apply tendsto_pi_nhds.mpr
    intro i
    have ht : Tendsto (weightedOrbit a : (ι → G) → _)
        (comap (weightedOrbit a) (𝓝 (weightedOrbit a g))) (𝓝 (weightedOrbit a g)) :=
      tendsto_comap
    apply tendsto_const_nhds.congr'
    filter_upwards [Metric.tendsto_nhds.mp ht _ (norm_pos_iff.mpr (ha i))] with x hx
    change g i = x i
    symm
    by_contra hn
    exact hx.not_ge (le_dist_weightedOrbit a hn)
  · intro g h he
    funext i
    by_contra hn
    have hb := le_dist_weightedOrbit a hn
    rw [he, dist_self] at hb
    exact (norm_pos_iff.mpr (ha i)).not_ge hb

/-- Geometrically decreasing weights in the real sequence Hilbert space. -/
def weights : Vectors ℕ ℝ 2 :=
  ⟨fun n ↦ (1 / 2 : ℝ) ^ n, by
    apply (memℓp_gen_iff (by simp)).mpr
    have h := summable_geometric_of_lt_one
      (show 0 ≤ (1 / 2 : ℝ) ^ 2 by norm_num) (by norm_num)
    simpa [Real.norm_eq_abs, ← pow_mul, mul_comm] using h⟩

theorem weights_ne_zero (i : ℕ) : weights i ≠ 0 := by
  change (1 / 2 : ℝ) ^ i ≠ 0
  positivity

/-- The embedding of an affine group with discrete product acting group
into the Hilbert sum of the vector space and the weighted orbit space. -/
theorem inducesLeftUniformity_weightedOrbit {K : Type*} [NormedAddCommGroup K] [NormedSpace ℝ K]
    (π : UniformlyBoundedAction (ℕ → G) K) :
    InducesLeftUniformity (π.affineMap (weightedOrbit weights)) :=
  π.inducesLeftUniformity_affineMap (isEmbedding_weightedOrbit weights_ne_zero)
    (dist_weightedOrbit_mul weights)

end TopologyByExample.Banach.UniformlyBoundedAction
