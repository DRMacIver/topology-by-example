/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3454.BallFamilies
public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Topology.ContinuousMap.Bounded.Normed

/-!
# Nagata's question on hereditarily closure-preserving ball families

We prove that not every metrizable space admits a compatible metric whose unindexed family of open
`ε`-balls is hereditarily closure-preserving for every `ε > 0`. The witness is the space
`ℓ^∞ = ℕ →ᵇ ℝ` of bounded real sequences with the supremum metric: it is connected, has at least two
points, and is not separable (the indicator functions of the subsets of `ℕ` are uncountably many
points at pairwise distance `1`). Every compatible metric induces the same topology, so by
`separableSpace_of_isHereditarilyClosurePreserving` no compatible metric has the required property.

Nagata's question, as quoted in Yun Ziqiu and H. J. K. Junnila, 'On a special metric', Houston J.
Math. 26 (2000), 877–882, p. 877, was answered negatively there (Corollary 2.3, p. 880) with the
hedgehog J((2^𝔠)^+), using the Erdős–Rado theorem and a result of Burke, Engelking and Lutzer. Here
we use instead the nonseparable connected space ℓ^∞ and a direct argument: point-finiteness of the
distinct ε-balls, star-finiteness by symmetry of the metric, and countability by connectedness. The
ℓ^∞ witness and this argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for
help on this problem, and checked by the agents and by Lean. The step from point-finiteness to
star-finiteness is a variant of Lemma 1.1 of Z. Balogh and G. Gruenhage, 'When the collection of
ε-balls is locally finite', Topology Appl. 124 (2002), 445–450, who also note that no metrizable
space with a non-separable component admits a metric whose ε-ball families are all locally finite
(read in an author's preprint copy). Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric TopologicalSpace BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3454

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open scoped Classical in
/-- The indicator function of a set of natural numbers, as a point of `ℓ^∞ = ℕ →ᵇ ℝ`. -/
noncomputable def indicatorPoint (S : Set ℕ) : ℕ →ᵇ ℝ :=
  mkOfDiscrete (fun n => if n ∈ S then (1 : ℝ) else 0) 1 fun x y => by
    split_ifs <;> simp

/-- Indicator functions of distinct sets are at distance at least `1`. -/
theorem one_le_dist_indicatorPoint {S T : Set ℕ} (h : S ≠ T) :
    1 ≤ dist (indicatorPoint S) (indicatorPoint T) := by
  obtain ⟨n, hn⟩ : ∃ n, ¬ (n ∈ S ↔ n ∈ T) := by
    by_contra! H
    exact h (Set.ext H)
  refine le_trans ?_ (dist_coe_le_dist n)
  by_cases hS : n ∈ S
  · have hT : n ∉ T := fun hT => hn ⟨fun _ => hT, fun _ => hS⟩
    simp [indicatorPoint, hS, hT]
  · have hT : n ∈ T := by tauto
    simp [indicatorPoint, hS, hT]

/-- The space `ℓ^∞ = ℕ →ᵇ ℝ` is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace (ℕ →ᵇ ℝ) := by
  intro hsep
  have hc : Countable (Set ℕ) := by
    refine Pairwise.countable_of_isOpen_disjoint (s := fun S => ball (indicatorPoint S) (1 / 2))
      ?_ (fun _ => isOpen_ball) (fun _ => nonempty_ball.2 (by norm_num))
    intro S T hST
    refine Set.disjoint_left.2 fun z hzS hzT => ?_
    have h1 := one_le_dist_indicatorPoint hST
    have h2 := dist_triangle_right (indicatorPoint S) (indicatorPoint T) z
    rw [mem_ball, dist_comm] at hzS hzT
    linarith
  obtain ⟨f, hf⟩ := hc.exists_injective_nat
  exact Function.cantor_injective f hf

/-- The space `ℓ^∞ = ℕ →ᵇ ℝ` is connected. -/
theorem connectedSpace : ConnectedSpace (ℕ →ᵇ ℝ) :=
  haveI := IsTopologicalAddGroup.pathConnectedSpace (E := ℕ →ᵇ ℝ)
  inferInstance

/-- The space `ℓ^∞ = ℕ →ᵇ ℝ` has at least two points. -/
theorem nontrivial : Nontrivial (ℕ →ᵇ ℝ) :=
  nontrivial_of_ne (indicatorPoint ∅) (indicatorPoint univ) fun h => by
    have := one_le_dist_indicatorPoint empty_ne_univ
    rw [h, dist_self] at this
    norm_num at this

/-- Transport of `separableSpace_of_isHereditarilyClosurePreserving` to a metric inducing a
given topology. -/
theorem separableSpace_of_metric {X : Type*} [t : TopologicalSpace X] [ConnectedSpace X]
    [Nontrivial X] (m : MetricSpace X) (hm : m.toUniformSpace.toTopologicalSpace = t)
    (h : ∀ ε : ℝ, 0 < ε → IsHereditarilyClosurePreserving
      (fun U : {U : Set X | ∃ x : X, U = @Metric.ball X m.toPseudoMetricSpace x ε} => U.val)) :
    SeparableSpace X := by
  subst hm
  exact separableSpace_of_isHereditarilyClosurePreserving h

/-- **Nagata's question has a negative answer**: the space `ℓ^∞ = ℕ →ᵇ ℝ` admits no compatible
metric whose unindexed family of open `ε`-balls is hereditarily closure-preserving for every
`ε > 0`. -/
theorem disproved : ¬ NagataMetricHereditarilyClosurePreservingBalls := by
  intro H
  obtain ⟨m, hm, hball⟩ := H (ℕ →ᵇ ℝ) inferInstance
  have := connectedSpace
  have := nontrivial
  exact not_separableSpace (separableSpace_of_metric m hm hball)

end TopologyByExample.OpenProblems.Solutions.TbeOp3454
