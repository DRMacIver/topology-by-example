/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Code
public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Deficit

/-!
# Realizing a prescribed direction and radius

The two extremal heights locate the graph interval on the ray.
At the limiting triod both heights vanish and we use the three
deficits to construct a subcontinuum instead.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

/-- The subcontinuum realizes the prescribed offset, weights and radius. -/
def fits (h : unitInterval) (d : Code) (a : A) : Prop :=
  PathData ((h : ℝ) / 8) d.2.1 d.2.2 ∧
  hi a = R d.1 / (1 + R d.1 * left ((h : ℝ) / 8) d.2.1 d.2.2) ∧
  lo a = R d.1 / (1 + R d.1 * right ((h : ℝ) / 8) d.2.1 d.2.2) ∧
  loss a = ((h : ℝ) / 4) • bary d

private theorem translated (k : ℕ) (s : ℝ) :
    R (block k) / (1 + R (block k) * s) = z (k + s) := by
  have hp : (1 : ℝ) + k ≠ 0 := by positivity
  rw [R_block, z, z, inv_eq_one_div, div_mul_eq_mul_div, one_mul,
    add_div' _ _ _ hp, div_div_div_cancel_right₀ hp, one_mul, one_div, add_assoc]

private theorem ordered (k : ℕ) {h t u : unitInterval} (hp : PathData ((h : ℝ) / 8) t u) :
    0 ≤ k + left ((h : ℝ) / 8) t u ∧
      k + left ((h : ℝ) / 8) t u ≤ k + right ((h : ℝ) / 8) t u := by
  have hh := div_le_div_of_nonneg_right h.property.2 (by norm_num : (0 : ℝ) ≤ 8)
  obtain ⟨_, hl, hl', hr, _⟩ :=
    path_bounds (div_nonneg h.property.1 (by norm_num)) hh t.property u.property hp
  exact ⟨add_nonneg (Nat.cast_nonneg k) hl, by linarith⟩

theorem fits_segment {h t u : unitInterval} {k : ℕ} {a : A} (hd : fits h (code k t u) a) :
    Segment a (k + left ((h : ℝ) / 8) t u) (k + right ((h : ℝ) / 8) t u) := by
  obtain ⟨hs, ht⟩ := ordered k (h := h) (t := t) (u := u) hd.1
  exact ⟨hs, ht, hd.2.1.trans (translated k _), hd.2.2.1.trans (translated k _)⟩

theorem fits_exists (h : unitInterval) (d : Code)
    (hp : PathData ((h : ℝ) / 8) d.2.1 d.2.2) : ∃ a, fits h d a := by
  rcases code_cases d with hr | ⟨k, t, u, rfl⟩
  · have hm (i : L) : (((h : ℝ) / 4) • bary d) i ∈ Icc (0 : ℝ) 1 := by
      have hh : 0 ≤ (h : ℝ) / 4 := div_nonneg h.property.1 (by norm_num)
      exact ⟨mul_nonneg hh (bary_mem d i).1,
        (mul_le_of_le_one_right hh (bary_mem d i).2).trans (by linarith [h.property.2])⟩
    obtain ⟨a, ha, he⟩ := limit_exists _ hm
    have h0 : lo a = 0 := le_antisymm ((lo_hi a).trans_eq ha) (lo_nn a)
    exact ⟨a, hp, by simp [ha, hr], by simp [h0, hr], he⟩
  · obtain ⟨hs, ht⟩ := ordered k (h := h) (t := t) (u := u) hp
    obtain ⟨a, hseg⟩ := segment_of_bounds hs ht
    exact ⟨a, hp, hseg.first.trans (translated k _).symm, hseg.last.trans (translated k _).symm,
      segment_loss (h := h) (t := t) (u := u) (k := k) hp hseg⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
