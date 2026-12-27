/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.FinitePrefix
public import TopologyByExample.Theorems.Banach.Frechet.Limit

/-!
# Limits of maps defined on increasing prefixes

Uniform geometric bounds after each coordinate first appears give
continuous coordinate limits. Density follows by approximating a
successively longer finite prefix.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Frechet


universe u v w z

/-- A summable tail bound suffices for uniform convergence. -/
theorem geometric_limit_after {X Y : Type*} [TopologicalSpace X] [MetricSpace Y]
    [CompleteSpace Y] (f : ℕ → X → Y) (hc : ∀ n, Continuous (f n)) (k : ℕ)
    (h : ∀ n ≥ k, ∀ x, dist (f n x) (f (n + 1) x) ≤ 1 / (2 : ℝ) ^ n) :
    ∃ g : X → Y, Continuous g ∧ TendstoUniformly f g atTop := by
  obtain ⟨g, hg, ht⟩ := geometric_limit (fun n ↦ f (k + n)) (fun _ ↦ hc _) fun n x ↦
    (h _ (Nat.le_add_right k n) x).trans (one_div_le_one_div_of_le (by positivity)
      (pow_le_pow_right₀ (by norm_num) (Nat.le_add_left n k)))
  refine ⟨g, hg, Metric.tendstoUniformly_iff.mpr fun ε hε ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 (Metric.tendstoUniformly_iff.mp ht ε hε)
  refine eventually_atTop.2 ⟨k + N, fun n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le (show k ≤ n by omega)
  exact hN m (by omega)

namespace Block

variable {X : Type*} {Y : ℕ → Type*} [∀ n, MetricSpace (Y n)] [∀ n, Zero (Y n)]
  (f : ∀ n, X → Block Y n)

/-- The padded maps converge uniformly in each factor. -/
theorem exists_limit [TopologicalSpace X] [∀ n, CompleteSpace (Y n)] (hc : ∀ n, Continuous (f n))
    (h : ∀ n x, dist (f n x) (drop n (f (n + 1) x)) ≤ 1 / (2 : ℝ) ^ n) :
    ∃ g : X → ∀ i, Y i, Continuous g ∧
      ∀ k, TendstoUniformly (fun n x ↦ fill n (f n x) k) (fun x ↦ g x k) atTop := by
  have he (k : ℕ) : ∃ g : X → Y k, Continuous g ∧
      TendstoUniformly (fun n x ↦ fill n (f n x) k) g atTop := by
    refine geometric_limit_after _ (fun n ↦ (continuous_apply k).comp
      ((continuous_fill n).comp (hc n))) k ?_
    intro n hn x
    rw [fill_apply hn, fill_apply (Nat.le_succ_of_le hn)]
    exact (dist_le_pi_dist (f n x) (drop n (f (n + 1) x))
      ⟨k, Nat.lt_succ_of_le hn⟩).trans (h _ _)
  choose g hg hu using he
  exact ⟨fun x i ↦ g i x, continuous_pi hg, hu⟩

theorem denseRange_of_limit (hd : ∀ n, DenseRange (f n)) {g : X → ∀ i, Y i}
    (hu : ∀ k, TendstoUniformly (fun n x ↦ fill n (f n x) k) (fun x ↦ g x k) atTop) :
    DenseRange g := by
  intro y
  choose x hx using fun n ↦ (hd n).exists_dist_lt (take n y)
    (one_div_pos.mpr (by positivity : 0 < (n : ℝ) + 1))
  refine mem_closure_of_tendsto (f := g ∘ x) (b := atTop) (tendsto_pi_nhds.mpr fun k ↦ ?_)
    (Eventually.of_forall fun n ↦ mem_range_self (x n))
  refine Metric.tendsto_nhds.mpr fun ε he ↦ ?_
  have ht : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  filter_upwards [Metric.tendstoUniformly_iff.mp (hu k) _ (half_pos he),
    ht.eventually (gt_mem_nhds (half_pos he)), eventually_ge_atTop k] with n hn hr hk
  have hne := hn (x n)
  rw [fill_apply hk] at hne
  have hle : dist (y k) (f n (x n) ⟨k, Nat.lt_succ_of_le hk⟩) < ε / 2 :=
    (dist_le_pi_dist (take n y) (f n (x n)) ⟨k, Nat.lt_succ_of_le hk⟩).trans_lt
      ((hx n).trans hr)
  rw [dist_comm] at hle
  exact (dist_triangle _ _ _).trans_lt ((add_lt_add hne hle).trans_eq (add_halves _))

end Block

end TopologyByExample.Banach.Frechet
