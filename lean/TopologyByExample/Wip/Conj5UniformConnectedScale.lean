/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5CounterexampleObstruction
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.MetricSpace.Cauchy

/-!
# A uniform lower scale for connected subsets

In a complete metric biconnected space with totally disconnected open
neighbourhoods, sufficiently small connected subsets are singletons. The
local hypothesis is available after at most one puncture of a completely
metrizable biconnected space without a dispersion point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter Metric

namespace TopologyByExample

/-- In a complete metric biconnected space with totally disconnected open
neighbourhoods, connected sets below one uniform scale are singletons. -/
theorem exists_uniform_connected_scale {X : Type*} [MetricSpace X] [CompleteSpace X]
    [BiconnectedSpace X]
    (hlocal : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsTotallyDisconnected U) :
    ∃ ε > (0 : ℝ), ∀ C : Set X, IsPreconnected C →
      (∀ x ∈ C, ∀ y ∈ C, dist x y < ε) → C.Subsingleton := by
  classical
  by_contra hn
  let r : ℕ → ℝ := fun n ↦ 1 / ((n : ℝ) + 1)
  have hr (n : ℕ) : 0 < r n := by dsimp [r]; positivity
  have hrt : Tendsto r atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  have hex (n : ℕ) : ∃ C : Set X, IsPreconnected C ∧ C.Nontrivial ∧
      ∀ x ∈ C, ∀ y ∈ C, dist x y < r n := by
    by_contra hc
    apply hn
    refine ⟨r n, hr n, fun C hC hsmall ↦ ?_⟩
    by_contra hnon
    exact hc ⟨C, hC, not_subsingleton_iff.mp hnon, hsmall⟩
  choose C hCc hCn hCs using hex
  choose x hx using fun n ↦ (hCn n).nonempty
  have hd (n m : ℕ) : dist (x n) (x m) < r n + r m := by
    have hi : (C n ∩ C m).Nonempty := by
      by_contra hi
      have hdis := disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp hi)
      exact (BiconnectedSpace.subsingleton_or_subsingleton (hCc n) (hCc m) hdis).elim
        (hCn n).not_subsingleton (hCn m).not_subsingleton
    obtain ⟨z, hzn, hzm⟩ := hi
    exact (dist_triangle (x n) z (x m)).trans_lt
      (add_lt_add (hCs n _ (hx n) _ hzn) (hCs m _ hzm _ (hx m)))
  have hcauchy : CauchySeq x := by
    apply Metric.cauchySeq_iff.mpr
    intro ε hε
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hrt.eventually (gt_mem_nhds (half_pos hε)))
    refine ⟨N, fun m hm n hnn ↦ ?_⟩
    have hm' := hN m hm
    have hn' := hN n hnn
    have hmn := hd m n
    linarith
  obtain ⟨p, hp⟩ := cauchySeq_tendsto_of_complete hcauchy
  obtain ⟨U, hUo, hpU, hUt⟩ := hlocal p
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (hUo.mem_nhds hpU)
  have hxevent : ∀ᶠ n in atTop, x n ∈ ball p (ε / 2) :=
    hp.eventually (ball_mem_nhds p (half_pos hε))
  obtain ⟨n, hn, hxn⟩ :=
    ((hrt.eventually (gt_mem_nhds (half_pos hε))).and hxevent).exists
  have hsub : C n ⊆ U := by
    intro z hz
    apply hball
    rw [mem_ball]
    have hzdist := hCs n z hz (x n) (hx n)
    have hxp : dist (x n) p < ε / 2 := hxn
    have hzp := dist_triangle z (x n) p
    linarith
  exact (hCn n).not_subsingleton (hUt _ hsub (hCc n))

end TopologyByExample
