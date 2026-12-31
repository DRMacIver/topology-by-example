/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaGroupSelection
public import TopologyByExample.Operators.PointwiseFunctionSpace
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.FrechetAlpha
import Mathlib.Topology.MetricSpace.Pseudo.Pi
import Mathlib.Topology.Metrizable.Basic

/-!
# Diagonal choices in spaces of continuous functions

Use a continuous test for the maximum pointwise error in the first n
rows. An α₄ diagonal for the tests gives choices from every row.
Repeating the original rows gives α₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample

/-- An unrestricted diagonal for sequences converging to a common point
suffices for α₂, even in the absence of separation. -/
theorem Alpha.two_of_diagonal {Z : Type*} [TopologicalSpace Z]
    (h : ∀ (z : Z) (s : ℕ → ℕ → Z), (∀ n, Tendsto (s n) atTop (𝓝 z)) →
      ∃ j : ℕ → ℕ, Tendsto (fun n ↦ s n (j n)) atTop (𝓝 z)) :
    Alpha.Space .two Z := by
  by_contra hn
  obtain ⟨z, S, hs, _, hbad⟩ := Alpha.failure hn
  obtain ⟨T, ht, hd, hsub⟩ := Alpha.splitRows (s := fun n ↦ S n.unpair.1)
    (x := z) (fun _ ↦ hs _)
  choose s _ hm hlim using fun n ↦ Alpha.tendsto_of_infinite (ht n).2.2 (ht n).2.1
  obtain ⟨j, hj⟩ := h z s hlim
  let a (n) := s n (j n)
  have hi : Injective a := by
    intro i k he
    by_contra hn'
    have ha : a i ∈ T k := he.symm ▸ (show a k ∈ T k from hm k _)
    exact disjoint_left.mp (hd hn') (hm i _) ha
  apply hbad (range a) (converges_range hj)
  intro n
  have hp : Injective (Nat.pair n) :=
    fun _ _ he ↦ (Prod.mk.inj (Nat.pairEquiv.injective he)).2
  refine (infinite_range_of_injective (hi.comp hp)).mono ?_
  rintro _ ⟨k, rfl⟩
  refine ⟨?_, mem_range_self _⟩
  simpa only [Nat.unpair_pair, comp_apply] using hsub _ (hm (Nat.pair n k) (j _))

namespace PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
variable {Z : Type*} [PseudoMetricSpace Z]

/-- A continuous function with two prescribed values at small and large
distances between the given tuples. -/
def Tests (X : Type*) [TopologicalSpace X] (Z : Type*) [PseudoMetricSpace Z]
    (a b : Y) : Prop :=
  ∀ (n : ℕ) (F G : X → Fin n → Z), Continuous F → Continuous G →
    ∀ r : ℝ, 0 < r → ∃ p : PointwiseFunctionSpace X Y,
      (∀ x, dist (F x) (G x) ≤ r → p.toFun x = a) ∧
      (∀ x, 2 * r ≤ dist (F x) (G x) → p.toFun x = b)

/-- Two-value tests for finite tuples convert an α₄ subsequence into a
diagonal through all rows, allowing the two targets to differ. -/
theorem two_of_tests {a b : Y} {U : Set Y} (ha : U ∈ 𝓝 a) (hb : b ∉ U)
    (ht : Tests X Z a b) [Alpha.Space .four (PointwiseFunctionSpace X Y)] :
    Alpha.Space .two (PointwiseFunctionSpace X Z) := by
  apply Alpha.two_of_diagonal
  intro f s hs
  let F (n m : ℕ) (x : X) (i : Fin (n + 1)) := (s i.val m).toFun x
  let G (n : ℕ) (x : X) (_ : Fin (n + 1)) := f.toFun x
  have hf (n m) : Continuous (F n m) := continuous_pi fun i ↦ (s i.val m).toContinuousMap.continuous
  have hg (n) : Continuous (G n) := continuous_pi fun _ ↦ f.toContinuousMap.continuous
  let r (n : ℕ) : ℝ := 1 / (n + 1)
  have hr (n) : 0 < r n := by unfold r; positivity
  have hzero : Tendsto (fun n ↦ 2 * r n) atTop (𝓝 0) := by
    simpa only [mul_zero] using tendsto_const_nhds (x := (2 : ℝ)) |>.mul
      tendsto_one_div_add_atTop_nhds_zero_nat
  choose p hp hq using fun n m ↦ ht (n + 1) (F n m) (G n) (hf n m) (hg n) (r n) (hr n)
  let c : PointwiseFunctionSpace X Y := ⟨ContinuousMap.const X a⟩
  have hlim (n) : Tendsto (p n) atTop (𝓝 c) := by
    refine isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)
    have h : Tendsto (fun m ↦ F n m x) atTop (𝓝 (G n x)) := tendsto_pi_nhds.mpr fun i ↦
      tendsto_pi_nhds.mp (isEmbedding_toFun.tendsto_nhds_iff.mp (hs i.val)) x
    refine (tendsto_const_nhds (x := a)).congr' ?_
    filter_upwards [Metric.tendsto_nhds.mp h _ (hr n)] with m hm
    exact (hp n m x hm.le).symm
  obtain ⟨i, j, hi, hj⟩ := Alpha.sequence_diagonal hlim
  refine ⟨j, isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)⟩
  have hu : ∀ᶠ n in atTop, (p (i n) (j n)).toFun x ∈ U :=
    (tendsto_pi_nhds.mp (isEmbedding_toFun.tendsto_nhds_iff.mp hj) x).eventually ha
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  filter_upwards [hu, (hzero.comp hi.tendsto_atTop).eventually (gt_mem_nhds hε)] with n hn hsmall
  have hdist : dist (F (i n) (j n) x) (G (i n) x) < 2 * r (i n) := by
    by_contra! hbig
    rw [hq _ _ _ hbig] at hn
    exact hb hn
  exact (dist_le_pi_dist (F (i n) (j n) x) (G (i n) x)
    ⟨n, Nat.lt_succ_of_le (hi.id_le n)⟩).trans_lt (hdist.trans hsmall)

end PointwiseFunctionSpace

end TopologyByExample
