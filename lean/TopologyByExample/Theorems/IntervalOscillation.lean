/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Cauchy
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Controlling oscillation on intervals

Small steps along an interval turn local variation bounds into a
global estimate. On a family of half-open intervals ending at zero
one common reference value per interval suffices for uniform convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Metric Topology

namespace TopologyByExample

variable {X Y : Type*} [PseudoMetricSpace Y]

/-- Break the interval up into at most `n` pieces of length at most `d`. -/
theorem dist_le_of_short_steps {a b d ε : ℝ} (f : ℝ → Y) (hd : 0 < d)
    (h : ∀ s ∈ Icc a b, ∀ t ∈ Icc s b, t - s ≤ d → dist (f s) (f t) ≤ ε)
    (n : ℕ) {x : ℝ} (hx : x ∈ Icc a b) (hn : b - x ≤ n * d) :
    dist (f x) (f b) ≤ n * ε := by
  induction n generalizing x with
  | zero =>
    have he : x = b := by push_cast at hn; linarith [hx.2]
    simp [he]
  | succ n ih =>
    let y := min b (x + d)
    have hy : y ∈ Icc x b := ⟨le_min hx.2 (le_add_of_nonneg_right hd.le), min_le_left _ _⟩
    have hxy : y - x ≤ d := by linarith [show y ≤ x + d from min_le_right _ _]
    have hn' : b - y ≤ n * d := by
      rw [sub_le_comm]
      push_cast at hn
      apply le_min
      · exact sub_le_self _ (mul_nonneg (Nat.cast_nonneg _) hd.le)
      · linarith
    rw [Nat.cast_succ, add_mul, one_mul, add_comm]
    exact (dist_triangle _ (f y) _).trans (add_le_add (h x hx y hy hxy)
      (ih ⟨hx.1.trans hy.1, hy.2⟩ hn'))

/-- For a family of curves on a common interval, uniform control of
short steps gives uniform control relative to the endpoint. -/
theorem eventually_dist_end_of_short_steps {ι : Type*} {l : Filter ι} {a b d : ℝ}
    {S : Set X} (F : ι → ℝ → X → Y) (hd : 0 < d)
    (h : ∀ η > (0 : ℝ), ∀ᶠ n in l, ∀ s ∈ Icc a b, ∀ t ∈ Icc s b, t - s ≤ d →
      ∀ x ∈ S, dist (F n s x) (F n t x) < η)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in l, ∀ x ∈ S, ∀ t ∈ Icc a b, dist (F n b x) (F n t x) < ε := by
  obtain ⟨N, hN⟩ := exists_nat_gt ((b - a) / d)
  let η := ε / (N + 1 : ℝ)
  have hn : 0 < (N + 1 : ℝ) := add_pos_of_nonneg_of_pos (Nat.cast_nonneg _) one_pos
  have hη : 0 < η := div_pos hε hn
  have hη' : N * η < ε := by
    have ht : η * (N + 1 : ℝ) = ε := div_mul_cancel₀ _ hn.ne'
    linarith
  filter_upwards [h η hη] with n hn x hx t ht
  rw [dist_comm]
  exact lt_of_le_of_lt (dist_le_of_short_steps (fun s ↦ F n s x) hd
    (fun s hs u hu hu' ↦ (hn s hs u hu hu' x hx).le) N ht
      (by linarith [ht.1, (div_lt_iff₀ hd).mp hN])) hη'

/-- If all sufficiently short initial segments lie close to a common
reference value, uniformly in an index, then the curves land uniformly. -/
theorem exists_tendstoUniformlyOn_of_small_initial_segments [CompleteSpace Y]
    (F : ℝ → X → Y) {S : Set X}
    (h : ∀ ε > 0, ∃ R > 0, ∀ x ∈ S, ∀ t ∈ Ioc (0 : ℝ) R, dist (F R x) (F t x) ≤ ε) :
    ∃ g : X → Y, TendstoUniformlyOn F g (𝓝[>] 0) S := by
  have hc : UniformCauchySeqOn F (𝓝[>] 0) S := by
    intro u hu
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_uniformity_dist.mp hu
    obtain ⟨R, hR, hr⟩ := h (ε / 3) (by linarith)
    have hm := Ioc_mem_nhdsGT hR
    filter_upwards [prod_mem_prod hm hm] with p hp x hx
    apply hsub
    refine (dist_triangle _ (F R x) _).trans_lt ?_
    rw [dist_comm _ (F R x)]
    linarith [hr x hx p.1 hp.1, hr x hx p.2 hp.2]
  let g (x : X) :=
    letI : Nonempty Y := ⟨F 0 x⟩
    limUnder (𝓝[>] 0) fun t ↦ F t x
  exact ⟨g, hc.tendstoUniformlyOn_of_tendsto fun _ hx ↦ (hc.cauchy_map hx).le_nhds_lim⟩

end TopologyByExample
