/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.AffineRestriction
public import TopologyByExample.Theorems.Banach.Covariant.CovariantFixed

/-!
# An obstruction to orthogonal representation embeddings

In the product group, all sufficiently late coordinate subgroups
lie in a given neighborhood of the identity. The shear estimate
therefore forces a sequence of translations to converge strongly
to the identity in every orthogonal representation, even when its
norm is a nonzero constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology SemidirectProduct
open scoped TopologyByExample.Banach.Semidirect

namespace TopologyByExample.Banach.UniformlyBoundedAction

variable {G K V : Type*} [Group G] [TopologicalSpace G]

/-- Any neighborhood of the identity in a countable product contains
every sufficiently late coordinate subgroup. -/
theorem eventually_mulSingle {U : Set (ℕ → G)} (h : U ∈ 𝓝 1) :
    ∀ᶠ n in atTop, ∀ g : G, Pi.mulSingle n g ∈ U := by
  obtain ⟨W, hw, ho, h₁⟩ := mem_nhds_iff.mp h
  obtain ⟨I, u, hu, hs⟩ := isOpen_pi_iff.mp ho 1 h₁
  filter_upwards [I.eventually_cofinite_notMem.filter_mono atTop_le_cofinite] with n hn g
  refine hw (hs fun i hi ↦ ?_)
  rw [Pi.mulSingle_eq_of_ne (show i ≠ n by rintro rfl; exact hn hi)]
  exact (hu i hi).2

variable [DiscreteTopology G] [NormedAddCommGroup K] [InnerProductSpace ℝ K]
  [NormedAddCommGroup V] [InnerProductSpace ℝ V] [CompleteSpace V]
  {π : UniformlyBoundedAction G K} (s : π.Shears)
  (σ : StrongLinearAction (π.power ℕ 2).AffineGroup V)

/-- Shear translations converge strongly to the identity in any orthogonal action. -/
theorem Shears.tendsto_translation (v : V) :
    Tendsto (fun n ↦ σ.act ((π.power ℕ 2).translation (lp.single 2 n s.x)) v)
      atTop (𝓝 v) := by
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have hc : Continuous fun g : ℕ → G ↦ σ.act (inr g) v :=
    (σ.continuous_act v).comp Semidirect.continuous_inr
  have hm : {g : ℕ → G | dist (σ.act (inr g) v) v < ε / 3} ∈ 𝓝 1 := by
    apply (isOpen_lt (hc.dist continuous_const) continuous_const).mem_nhds
    rw [Set.mem_ofPred_eq, map_one, σ.one_act, dist_self]
    positivity
  filter_upwards [eventually_mulSingle hm] with n hn
  rw [dist_eq_norm]
  have hb (g : G) : ‖(singleAction σ n).act g v - v‖ ≤ ε / 3 := by
    rw [← dist_eq_norm]
    exact le_of_lt (hn g)
  exact (s.displacement_le (covariant_single σ n) hb).trans_lt (by linarith)

/-- A nonzero shear direction excludes an embedding in the strong operator topology. -/
theorem Shears.not_isEmbedding (hx : s.x ≠ 0) :
    ¬ IsEmbedding (fun g ↦ (σ.act g : V → V)) := by
  intro h
  let f (n : ℕ) := (π.power ℕ 2).translation (lp.single 2 n s.x)
  have ht : Tendsto f atTop (𝓝 1) := by
    rw [h.tendsto_nhds_iff]
    apply tendsto_pi_nhds.mpr
    intro v
    rw [σ.one_act]
    exact s.tendsto_translation σ v
  have hn := (((π.power ℕ 2).continuous_left.tendsto _).comp ht).norm
  change Tendsto (fun n ↦ ‖lp.single (E := fun _ : ℕ ↦ K) 2 n s.x‖) atTop (𝓝 ‖(0 : Vectors ℕ K 2)‖)
    at hn
  simp only [lp.norm_single (by simp : (0 : ENNReal) < 2), norm_zero] at hn
  exact hx (norm_eq_zero.mp (tendsto_nhds_unique tendsto_const_nhds hn))

end TopologyByExample.Banach.UniformlyBoundedAction
