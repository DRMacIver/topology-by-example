/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Tactic.Linarith

/-!
# Infinite compositions of perturbations of the identity

Bounds on the displacements of successive maps give uniform Cauchy
estimates for their compositions. Starting at each index in turn
yields a sequence of limits, with each factoring through the next.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Topology

namespace TopologyByExample.UnstablePoint

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Postcomposition changes a map by at most the maximum displacement
of the postcomposing map. -/
theorem dist_postcomp (f g : C(X, X)) :
    dist (f.comp g) g ≤ dist f (ContinuousMap.id X) :=
  (ContinuousMap.dist_le dist_nonneg).mpr fun x ↦
    ContinuousMap.dist_apply_le_dist (f := f) (g := ContinuousMap.id X) (g x)

private def partialComp (f : ℕ → C(X, X)) (n : ℕ) : ℕ → C(X, X)
  | 0 => ContinuousMap.id X
  | k + 1 => (f (n + k)).comp (partialComp f n k)

omit [CompactSpace X] in
private theorem split_partialComp (f : ℕ → C(X, X)) (n k : ℕ) :
    partialComp f n (k + 1) = (partialComp f (n + 1) k).comp (f n) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [partialComp, ih, partialComp, show n + 1 + k = n + (k + 1) by omega]
    rfl

/-- Uniform limits of all tail compositions starting at `f n`. The
sequence `r` bounds the displacements of these limits. -/
theorem exists_composition_tails (f : ℕ → C(X, X)) (r : ℕ → ℝ)
    (hr : ∀ n, 0 ≤ r n) (ht : Tendsto r atTop (𝓝 0))
    (hf : ∀ n, dist (f n) (ContinuousMap.id X) ≤ r n - r (n + 1)) :
    ∃ g : ℕ → C(X, X), (∀ n, g n = (g (n + 1)).comp (f n)) ∧
      (∀ n, dist (g n) (ContinuousMap.id X) ≤ r n) ∧
      ∀ n, dist (g n) (f n) ≤ r (n + 1) := by
  have hdist (n k j : ℕ) (h : k ≤ j) :
      dist (partialComp f n k) (partialComp f n j) ≤ r (n + k) - r (n + j) := by
    induction j, h using Nat.le_induction with
    | base => simp
    | succ j _ ih =>
      refine (dist_triangle _ (partialComp f n j) _).trans ?_
      have hstep : dist (partialComp f n j) (partialComp f n (j + 1)) ≤
          r (n + j) - r (n + j + 1) := by
        rw [dist_comm, partialComp]
        exact (dist_postcomp _ _).trans (hf _)
      rw [← Nat.add_assoc]
      linarith
  have hlim (n : ℕ) : ∃ g, Tendsto (partialComp f n) atTop (𝓝 g) := by
    apply cauchySeq_tendsto_of_complete
    refine cauchySeq_of_le_tendsto_0' (fun k ↦ r (n + k))
      (fun k j h ↦ (hdist n k j h).trans (sub_le_self _ (hr _))) ?_
    simpa only [Nat.add_comm n, Function.comp_def] using ht.comp (tendsto_add_atTop_nat n)
  choose g hg using hlim
  have hb (n k : ℕ) : dist (g n) (partialComp f n k) ≤ r (n + k) := by
    rw [dist_comm]
    refine le_of_tendsto (tendsto_const_nhds.dist (hg n)) ?_
    filter_upwards [eventually_ge_atTop k] with j hj
    exact (hdist n k j hj).trans (sub_le_self _ (hr _))
  refine ⟨g, ?_, fun n ↦ hb n 0, fun n ↦ hb n 1⟩
  intro n
  apply tendsto_nhds_unique ((hg n).comp (tendsto_add_atTop_nat 1))
  simpa only [Function.comp_def, split_partialComp] using
    ((ContinuousMap.continuous_precomp (Z := X) (f n)).tendsto _).comp (hg (n + 1))

end TopologyByExample.UnstablePoint
