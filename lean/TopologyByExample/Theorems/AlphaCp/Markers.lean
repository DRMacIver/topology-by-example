/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Path

/-!
# A disjoint array testing the rate of a null sequence

Each function gets a different value at a fixed point. In row i
we skip a finite beginning of the input sequence so that the small
error clause always applies at this point. A large error at any
point still gives the other endpoint of the path.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.PointwiseFunctionSpace

open SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a b : Y}

/-- The point corresponding to a constant function. -/
@[expose] def constant (X : Type*) [TopologicalSpace X] (a : Y) : PointwiseFunctionSpace X Y :=
  ⟨ContinuousMap.const X a⟩

/-- The array is injective across all positions. Every large value
of the original sequence is detected at the appropriate position. -/
theorem marked_rows [T1Space Y] (p : Path a b) (hab : a ≠ b) (x₀ : X)
    (f : ℕ → C(X, ℝ)) (hf : ∀ x, Tendsto (fun m ↦ f m x) atTop (𝓝 0)) :
    ∃ (s : ℕ → ℕ → PointwiseFunctionSpace X Y) (k : ℕ → ℕ),
      (∀ i, Tendsto (s i) atTop (𝓝 (constant X a))) ∧
      (∀ i j l m, s i j = s l m → i = l ∧ j = m) ∧
      ∀ i j x, 2 * accuracy i ≤ |f (j + k i) x| → (s i j).toFun x = b := by
  obtain ⟨u, hu, ht⟩ := path_values p hab
  have hs (x i) : ∀ᶠ m in atTop, |f m x| ≤ accuracy i := by
    filter_upwards [Metric.tendsto_nhds.mp (hf x) _ (accuracy_pos i)] with m hm
    rw [Real.dist_eq, sub_zero] at hm
    exact hm.le
  choose k hk using fun i ↦ (hs x₀ i).exists_forall_of_atTop
  choose s he hb using fun i j ↦ marker p (u (Nat.pair i j)) (f (j + k i)) (accuracy_pos i)
  refine ⟨s, k, fun i ↦ ?_, fun i j l m h ↦ ?_, hb⟩
  · refine isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)
    have hp : Tendsto (Nat.pair i) atTop atTop :=
      tendsto_atTop_mono (fun _ ↦ Nat.right_le_pair _ _) tendsto_id
    refine (ht.comp hp).congr' ?_
    filter_upwards [(tendsto_add_atTop_nat (k i)).eventually (hs x i)] with j hj
    exact (he i j x hj).symm
  have eq : (s i j).toFun x₀ = (s l m).toFun x₀ := congrArg (fun z ↦ z.toFun x₀) h
  rw [he _ _ _ (hk i _ (Nat.le_add_left _ _)), he _ _ _ (hk l _ (Nat.le_add_left _ _))] at eq
  exact Nat.pair_eq_pair.mp (hu (show (p ∘ u) (Nat.pair i j) = (p ∘ u) (Nat.pair l m) from eq))

end TopologyByExample.PointwiseFunctionSpace
