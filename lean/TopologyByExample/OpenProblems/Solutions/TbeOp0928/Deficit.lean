/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Interval
public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Coordinates
public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Block

/-!
# The extreme coordinates along a family of segments

Occurrences of a given tip are three time units apart. The two
nearest visits therefore suffice to measure the deficit of that
coordinate on a segment lying between them.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

private theorem loss_le {a : A} {s t y d : ℝ} {n : ℕ} (hs : Segment a s t)
    (hy : y ∈ Icc s t) (he : |y - n| = d) (hd : d ≤ 1 / 2) :
    loss a n ≤ 2 * d := by
  obtain ⟨h₁, h₂⟩ := abs_le.mp (he.trans_le hd)
  have hp : pos (run y) n = 1 - 2 * d := by
    rw [run_pos (hs.start.trans hy.1), walk_eq (n := n) (by linarith) (by linarith), he]
    simp [arm]
  have h : pos (run y) n ≤ tip a n := (tip_max a n).2 ⟨_, hs.mem hy, rfl⟩
  unfold loss
  linarith

private theorem loss_ge {a : A} {s t d : ℝ} {n : ℕ} (hs : Segment a s t)
    (hd : d ≤ 1 / 2) (hl : n + d ≤ s) (hu : t ≤ n + 3 - d) : 2 * d ≤ loss a n := by
  by_cases h : loss a n < 1
  · obtain ⟨y, j, hy, hj, he⟩ := near_tip hs h
    have hm := congrArg Fin.val hj
    simp only [Fin.val_natCast] at hm
    rcases (show j ≤ n ∨ n + 3 ≤ j by omega) with h' | h'
    · have : (j : ℝ) ≤ n := by exact_mod_cast h'
      linarith [hy.1, le_abs_self (y - j)]
    · have : (n : ℝ) + 3 ≤ j := by exact_mod_cast h'
      linarith [hy.2, neg_le_abs (y - j)]
  · linarith

theorem segment_loss {a : A} {k : ℕ} {t u h : unitInterval}
    (hp : PathData ((h : ℝ) / 8) t u)
    (hs : Segment a ((k : ℝ) + left ((h : ℝ) / 8) t u)
      ((k : ℝ) + right ((h : ℝ) / 8) t u)) :
    loss a = ((h : ℝ) / 4) • weights k u := by
  let ρ := (h : ℝ) / 8
  let b := left ρ t u
  let c := right ρ t u
  have hρ : 0 ≤ ρ := div_nonneg h.property.1 (by norm_num)
  have hρ' : ρ ≤ 1 / 8 := div_le_div_of_nonneg_right h.property.2 (by norm_num)
  obtain ⟨_, _, hb, hc, _, hl, hr, hm, hn⟩ :=
    path_bounds hρ hρ' t.property u.property hp
  change Segment a (k + b) (k + c) at hs
  change max 0 (3 - c) = _ at hm
  change max 0 (b - 1) = _ at hn
  change b ≥ _ at hl
  change c ≤ _ at hr
  change b ≤ _ at hb
  change _ ≤ c at hc
  have h₀ : loss a k = 2 * (ρ * (1 - (u : ℝ))) := by
    have hd : ρ * (1 - (u : ℝ)) ≤ 1 / 2 :=
      (mul_le_of_le_one_right hρ (by linarith [u.property.1])).trans (by linarith)
    apply le_antisymm
    · have hx : ((k + 3 : ℕ) : L) = k := by
        apply Fin.ext
        simp only [Fin.val_natCast]
        omega
      rw [← hx]
      apply loss_le (n := k + 3) (y := k + min 3 c) hs _ _ hd
      · exact ⟨add_le_add_right (le_min (by linarith) (by linarith)) _,
          add_le_add_right (min_le_right _ _) _⟩
      · push_cast
        rw [abs_of_nonpos (by linarith [min_le_left (3 : ℝ) c]), ← hm]
        rcases le_total 3 c with h' | h'
        · rw [min_eq_left h', max_eq_left (by linarith)]
          ring
        · rw [min_eq_right h', max_eq_right (by linarith)]
          ring
    · rcases le_total c 3 with hh | hh
      · rw [max_eq_right (by linarith)] at hm
        apply loss_ge hs hd <;> linarith
      · rw [max_eq_left (by linarith)] at hm
        linarith [los_nn a k]
  have h₁ : loss a ((k + 1 : ℕ) : L) = 2 * (ρ * (u : ℝ)) := by
    have hd : ρ * (u : ℝ) ≤ 1 / 2 :=
      (mul_le_of_le_one_right hρ u.property.2).trans (by linarith)
    apply le_antisymm
    · apply loss_le (n := k + 1) (y := k + max 1 b) hs _ _ hd
      · exact ⟨add_le_add_right (le_max_right _ _) _,
          add_le_add_right (max_le (by linarith) (by linarith)) _⟩
      · push_cast
        rw [abs_of_nonneg (by linarith [le_max_left (1 : ℝ) b]), ← hn]
        rcases le_total 1 b with h' | h'
        · rw [max_eq_right h', max_eq_right (by linarith)]
          ring
        · rw [max_eq_left h', max_eq_left (by linarith)]
          ring
    · rcases le_total 1 b with hh | hh
      · rw [max_eq_right (by linarith)] at hn
        apply loss_ge hs hd <;> push_cast <;> linarith
      · rw [max_eq_left (by linarith)] at hn
        linarith [los_nn a ((k + 1 : ℕ) : L)]
  have h₂ : loss a ((k + 2 : ℕ) : L) = 0 := by
    apply tip_hit
    exact hs.mem (by push_cast; constructor <;> linarith)
  have h3 (i : L) : i = k ∨ i = ((k + 1 : ℕ) : L) ∨ i = ((k + 2 : ℕ) : L) := by
    simp only [Fin.ext_iff, Fin.val_natCast]
    omega
  funext i
  rcases h3 i with rfl | rfl | rfl
  · rw [h₀]
    simp [weights, arm, ρ]
    ring
  · rw [h₁]
    simp [weights, arm, ρ]
    ring
  · rw [h₂]
    simp [weights, arm]

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
