/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.NearlyOpen

/-!
# Exact matching by completeness

Keep displacements summable on both sides, using nearly open
images to alternate the approximations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach.IsNearlyOpen

universe u v w z

open Metric

variable {X : Type u} {Y : Type v} {Z : Type w} [MetricSpace X] [MetricSpace Y]
  [TopologicalSpace Z] {f : X → Z} {g : Y → Z}

variable [CompleteSpace X] [CompleteSpace Y] [T2Space Z]

/-- If the first image is in the closure of the second local image,
then the two maps agree at points within twice the original radius. -/
theorem matching (hf : IsNearlyOpen f) (hg : IsNearlyOpen g)
    (cf : Continuous f) (cg : Continuous g) {x : X} {y : Y} {r : ℝ} (hr : 0 < r)
    (h : f x ∈ closure (g '' ball y r)) :
    ∃ a b, f a = g b ∧ dist x a ≤ 2 * r ∧ dist y b ≤ 2 * r := by
  let d (n : ℕ) := r * (1 / 2) ^ n
  have hd (n : ℕ) : 0 < d n := by unfold d; positivity
  let P (n : ℕ) (p : X × Y) := f p.1 ∈ closure (g '' ball p.2 (d n))
  have h₀ : P 0 (x, y) := by simpa [P, d] using h
  have next (n : ℕ) (p : {p // P n p}) :
      ∃ q : {q // P (n + 1) q}, dist p.val q.val ≤ d n := by
    obtain ⟨q, hq, hq'⟩ := hf.step hg p.val (hd n) (hd (n + 1)) p.property
    exact ⟨⟨q, hq⟩, hq'⟩
  let u : ∀ n, {p // P n p} := Nat.rec ⟨(x, y), h₀⟩ fun n p ↦ (next n p).choose
  let p (n : ℕ) := (u n).val
  have hu (n : ℕ) : dist (p n) (p (n + 1)) ≤ d n := (next n (u n)).choose_spec
  have hm : (1 / 2 : ℝ) < 1 := by norm_num
  obtain ⟨q, hq⟩ := cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric _ _ hm hu)
  have hl : Tendsto d atTop (𝓝 0) := by
    simpa only [mul_zero] using
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) hm).const_mul r
  have hdist : dist (x, y) q ≤ 2 * r :=
    (dist_le_of_le_geometric_of_tendsto₀ _ _ hm hu hq).trans_eq (by ring)
  exact ⟨q.1, q.2, match_limit cf cg hq hl (fun n ↦ (u n).property),
    max_le_iff.mp hdist⟩

end TopologyByExample.Banach.IsNearlyOpen
