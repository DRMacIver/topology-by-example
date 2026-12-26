/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorElementary
import TopologyByExample.Theorems.BanachCK.TensorApproximation
import Mathlib.Topology.MetricSpace.Antilipschitz

/-!
# The graph of a vector-valued extension of an operator

Apply a bounded operator on scalar functions after scalarizing by
each continuous linear functional on the range. These requirements
give a closed graph with Lipschitz inverse to its first projection.
It contains all elementary pairs, so for a Banach range its first
projection is both closed and dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set
open scoped ZeroAtInfty NNReal

namespace TopologyByExample.BanachCK.C0

variable {X Y E : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : C₀(X, ℝ) →L[ℝ] C₀(Y, ℝ)} {f f' : C₀(X, E)} {g g' : C₀(Y, E)}

/-- The scalar operator T sends all scalar compositions of f to those of g. -/
def ActsOn (T : C₀(X, ℝ) →L[ℝ] C₀(Y, ℝ)) (f : C₀(X, E)) (g : C₀(Y, E)) : Prop :=
  ∀ u : E →L[ℝ] ℝ, postcompose u g = T (postcompose u f)

/-- All scalar compositions together determine at most one output. -/
theorem ActsOn.unique (h : ActsOn T f g) (h' : ActsOn T f g') : g = g' :=
  ext_postcompose fun u ↦ (h u).trans (h' u).symm

/-- The bound on the scalar operator also bounds the output in the vector norm. -/
theorem ActsOn.norm_le (h : ActsOn T f g) : ‖g‖ ≤ ‖T‖ * ‖f‖ := by
  refine norm_le_of_postcompose (by positivity) fun u hu ↦ ?_
  rw [h u]
  exact (T.le_opNorm _).trans (mul_le_mul_of_nonneg_left
    (((postcompose u).le_opNorm f).trans (mul_le_of_le_one_left (norm_nonneg _)
      ((norm_postcompose_le u).trans hu))) (norm_nonneg _))

/-- The graph is stable under subtraction. -/
theorem ActsOn.sub (h : ActsOn T f g) (h' : ActsOn T f' g') : ActsOn T (f - f') (g - g') := by
  intro u
  rw [map_sub, h u, h' u, map_sub, map_sub]

/-- The output distance is bounded by the scalar operator norm times the input distance. -/
theorem ActsOn.dist_le (h : ActsOn T f g) (h' : ActsOn T f' g') :
    dist g g' ≤ ‖T‖ * dist f f' := by
  rw [dist_eq_norm, dist_eq_norm]
  exact (h.sub h').norm_le

/-- On elementary inputs, act on the scalar coefficient alone. -/
theorem actsOn_elementary (T : C₀(X, ℝ) →L[ℝ] C₀(Y, ℝ)) (a : C₀(X, ℝ)) (v : E) :
    ActsOn T (elementary a v) (elementary (T a) v) := by
  intro u
  rw [postcompose_elementary, postcompose_elementary, map_smul]

/-- The graph is closed even for incomplete coefficient spaces. -/
theorem isClosed_actsOn (T : C₀(X, ℝ) →L[ℝ] C₀(Y, ℝ)) :
    IsClosed {p : C₀(X, E) × C₀(Y, E) | ActsOn T p.1 p.2} := by
  have he : {p : C₀(X, E) × C₀(Y, E) | ActsOn T p.1 p.2} =
      ⋂ u : E →L[ℝ] ℝ, {p | postcompose u p.2 = T (postcompose u p.1)} := by
    ext p
    rw [mem_iInter]
    rfl
  rw [he]
  exact isClosed_iInter fun u ↦ isClosed_eq
    ((postcompose u).continuous.comp continuous_snd)
    (T.continuous.comp ((postcompose u).continuous.comp continuous_fst))

/-- In a Banach space of values every input has a unique output satisfying
all the scalar identities. -/
theorem exists_actsOn [CompleteSpace E] (T : C₀(X, ℝ) →L[ℝ] C₀(Y, ℝ)) (f : C₀(X, E)) :
    ∃ g : C₀(Y, E), ActsOn T f g := by
  let G := {p : C₀(X, E) × C₀(Y, E) | ActsOn T p.1 p.2}
  let π (p : G) := p.val.1
  have : CompleteSpace G := (isClosed_actsOn (E := E) T).completeSpace_coe
  have hπ : AntilipschitzWith (1 + ‖T‖₊) π := by
    refine AntilipschitzWith.of_le_mul_dist fun p q ↦ ?_
    change dist p.val q.val ≤ (1 + ‖T‖) * dist p.val.1 q.val.1
    rw [Prod.dist_eq]
    exact max_le (le_mul_of_one_le_left dist_nonneg (le_add_of_nonneg_right (norm_nonneg _)))
      ((ActsOn.dist_le p.property q.property).trans
        (mul_le_mul_of_nonneg_right (le_add_of_nonneg_left zero_le_one) dist_nonneg))
  have hc := hπ.isClosed_range (uniformContinuous_fst.comp uniformContinuous_subtypeVal)
  have hf : f ∈ closure (range π) := by
    refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
    obtain ⟨t, c, hd⟩ := exists_elementary_approximation f hε
    have h : ActsOn T (∑ i, elementary (c i) i.val) (∑ i, elementary (T (c i)) i.val) := by
      intro u
      rw [map_sum, map_sum, map_sum]
      exact Finset.sum_congr rfl fun i _ ↦ actsOn_elementary T (c i) i.val u
    exact ⟨_, ⟨⟨(_, _), h⟩, rfl⟩, (dist_comm _ _).trans_lt hd⟩
  rw [hc.closure_eq] at hf
  obtain ⟨p, rfl⟩ := hf
  exact ⟨p.val.2, p.property⟩

end TopologyByExample.BanachCK.C0
