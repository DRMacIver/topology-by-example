/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismPieces.PointAtZero
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Algebra.InfiniteSum.Defs
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Analysis.Normed.Group.FunctionSeries

/-!
# A positive function that tends to zero along a sequence escaping from every point

Let `p` be a continuous map from a separable space `A` to a metric space, such that every
homeomorphism of `A` preserves the distances of the images. If some sequence of points has images
that eventually have distance at least one from the image of any given point, then there is a
continuous positive function on `A` with infimum zero, and the homeomorphisms of `A` preserve the
filter of the sets on which the function is small.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.PointAtZero

variable {A E : Type} [PseudoMetricSpace E]

/-- The function that measures the closeness of two points. -/
private noncomputable def near (a b : E) : ℝ := max 0 (1 - dist a b)

private theorem near_nonneg (a b : E) : 0 ≤ near a b := le_max_left _ _

private theorem near_le_one (a b : E) : near a b ≤ 1 :=
  max_le zero_le_one (by linarith [dist_nonneg (x := a) (y := b)])

private theorem near_le (a b c : E) : near a b ≤ near a c + dist c b := by
  refine max_le (add_nonneg (near_nonneg _ _) dist_nonneg) ?_
  have h1 : 1 - dist a c ≤ near a c := le_max_right _ _
  linarith [dist_triangle a b c, dist_comm b c]

private theorem summable_near (p : A → E) (c : ℕ → A) (x : A) :
    Summable fun n ↦ (1 / 2 : ℝ) ^ n * near (p x) (p (c n)) :=
  .of_nonneg_of_le (fun n ↦ mul_nonneg (by positivity) (near_nonneg _ _))
    (fun n ↦ mul_le_of_le_one_right (by positivity) (near_le_one _ _)) summable_geometric_two

/-- The weighted sum of the values of closeness. -/
private noncomputable def total (p : A → E) (c : ℕ → A) (x : A) : ℝ :=
  ∑' n, (1 / 2 : ℝ) ^ n * near (p x) (p (c n))

private theorem le_total (p : A → E) (c : ℕ → A) (x : A) (n : ℕ) :
    (1 / 2 : ℝ) ^ n * near (p x) (p (c n)) ≤ total p c x :=
  (summable_near p c x).le_tsum n fun m _ ↦ mul_nonneg (by positivity) (near_nonneg _ _)

private theorem total_small (p : A → E) (c : ℕ → A) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∃ δ > 0, ∀ x, (∀ n < N, near (p x) (p (c n)) < δ) → total p c x < ε := by
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (show 0 < ε / 4 by positivity)
    (show (1 / 2 : ℝ) < 1 by norm_num)
  refine ⟨N, ε / 4, by positivity, fun x hx ↦ ?_⟩
  have h1 := (summable_near p c x).sum_add_tsum_nat_add N
  have h2 : ∑ n ∈ Finset.range N, (1 / 2 : ℝ) ^ n * near (p x) (p (c n)) ≤ 2 * (ε / 4) := by
    calc _ ≤ ∑ n ∈ Finset.range N, (1 / 2 : ℝ) ^ n * (ε / 4) :=
          Finset.sum_le_sum fun n hn ↦
            mul_le_mul_of_nonneg_left (hx n (Finset.mem_range.1 hn)).le (by positivity)
      _ = (∑ n ∈ Finset.range N, (1 / 2 : ℝ) ^ n) * (ε / 4) := (Finset.sum_mul _ _ _).symm
      _ ≤ _ := mul_le_mul_of_nonneg_right (sum_geometric_two_le N) (by positivity)
  have h3 : ∑' n, (1 / 2 : ℝ) ^ (n + N) * near (p x) (p (c (n + N))) ≤ 2 * (1 / 2) ^ N := by
    have h4 : HasSum (fun n ↦ (1 / 2 : ℝ) ^ (n + N)) (2 * (1 / 2) ^ N) := by
      simpa only [pow_add] using hasSum_geometric_two.mul_right ((1 / 2 : ℝ) ^ N)
    refine ((summable_nat_add_iff N).2 (summable_near p c x)).tsum_le_tsum
      (fun n ↦ mul_le_of_le_one_right (by positivity) (near_le_one _ _)) h4.summable |>.trans_eq
        h4.tsum_eq
  change total p c x < ε
  unfold total
  linarith

variable [TopologicalSpace A]

private theorem continuous_total {p : A → E} (hp : Continuous p) (c : ℕ → A) :
    Continuous (total p c) := by
  refine continuous_tsum (fun n ↦ continuous_const.mul ?_) summable_geometric_two fun n x ↦ ?_
  · exact continuous_const.max (continuous_const.sub (hp.dist continuous_const))
  · rw [Real.norm_of_nonneg (mul_nonneg (by positivity) (near_nonneg _ _))]
    exact mul_le_of_le_one_right (by positivity) (near_le_one _ _)

private theorem exists_near {p : A → E} (hp : Continuous p) {c : ℕ → A} (hc : DenseRange c) (z : A)
    {δ : ℝ} (hδ : 0 < δ) : ∃ n, dist (p (c n)) (p z) < δ := by
  have h1 : IsOpen {a | dist (p a) (p z) < δ} :=
    isOpen_lt (hp.dist continuous_const) continuous_const
  obtain ⟨n, hn⟩ := hc.exists_mem_open h1 ⟨z, by simpa using hδ⟩
  exact ⟨n, hn⟩

/-- The sum of the closeness of the image of a point to the images of the members of a dense
sequence, with weights `1, 1/2, 1/4, …`. -/
@[expose] noncomputable def seriesHeight {p : A → E} (hp : Continuous p) {c : ℕ → A}
    (hc : DenseRange c) : Height A where
  toFun x := ∑' n, (1 / 2 : ℝ) ^ n * max 0 (1 - dist (p x) (p (c n)))
  pos x := by
    obtain ⟨n, hn⟩ := exists_near hp hc x one_pos
    refine lt_of_lt_of_le (mul_pos (by positivity) ?_) (le_total p c x n)
    exact lt_max_of_lt_right (by rw [dist_comm]; linarith)
  cont := by exact continuous_total hp c

/-- The function has infimum zero, it is compatible with all homeomorphisms, and it depends only
on the image under the given map. -/
theorem seriesHeight_spec {p : A → E} (hp : Continuous p) {c : ℕ → A} (hc : DenseRange c)
    (hfar : ∃ x : ℕ → A, ∀ y, ∀ᶠ m in atTop, 1 ≤ dist (p (x m)) (p y))
    (hiso : ∀ (f : A ≃ₜ A) x y, dist (p (f x)) (p (f y)) = dist (p x) (p y)) :
    (∀ ε > 0, ∃ x, (seriesHeight hp hc).toFun x < ε) ∧
      (∀ f : A ≃ₜ A, ∀ ε > 0, ∃ δ > 0, ∀ x, (seriesHeight hp hc).toFun x < δ →
        (seriesHeight hp hc).toFun (f x) < ε) ∧
      ∀ x y, p x = p y → (seriesHeight hp hc).toFun x = (seriesHeight hp hc).toFun y := by
  change (∀ ε > 0, ∃ x, total p c x < ε) ∧ (∀ f : A ≃ₜ A, ∀ ε > 0, ∃ δ > 0, ∀ x, total p c x < δ →
    total p c (f x) < ε) ∧ ∀ x y, p x = p y → total p c x = total p c y
  refine ⟨fun ε hε ↦ ?_, fun f ε hε ↦ ?_, fun x y h ↦ by simp only [total, h]⟩
  · obtain ⟨x, hx⟩ := hfar
    obtain ⟨N, δ, hδ, h⟩ := total_small p c hε
    obtain ⟨m, hm⟩ := ((finite_lt_nat N).eventually_all.2 fun n _ ↦ hx (c n)).exists
    refine ⟨x m, h _ fun n hn ↦ ?_⟩
    rw [near, max_eq_left (by linarith [hm n hn])]
    exact hδ
  · obtain ⟨N, δ, hδ, h⟩ := total_small p c hε
    have h1 (n : ℕ) : ∀ᶠ d in 𝓝[>] (0 : ℝ), ∀ x, total p c x < d →
        near (p (f x)) (p (c n)) < δ := by
      obtain ⟨m, hm⟩ := exists_near hp hc (f.symm (c n)) (half_pos hδ)
      have h2 : 0 < (1 / 2 : ℝ) ^ m * (δ / 2) := by positivity
      filter_upwards [Ioo_mem_nhdsGT h2] with d hd x hx
      have h3 : near (p x) (p (c m)) < δ / 2 :=
        lt_of_mul_lt_mul_left ((le_total p c x m).trans_lt (hx.trans hd.2)) (by positivity)
      have h4 : near (p (f x)) (p (c n)) = near (p x) (p (f.symm (c n))) := by
        rw [near, near, ← hiso f x, f.apply_symm_apply]
      rw [h4]
      linarith [near_le (p x) (p (f.symm (c n))) (p (c m))]
    obtain ⟨d, hd, hd0⟩ := (((finite_lt_nat N).eventually_all.2 fun n _ ↦ h1 n).and
      self_mem_nhdsWithin).exists
    exact ⟨d, hd0, fun x hx ↦ h _ fun n hn ↦ hd n hn x hx⟩

end TopologyByExample.PointAtZero
