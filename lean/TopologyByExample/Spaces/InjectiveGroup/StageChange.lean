/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Stage
import Mathlib.Tactic.Linarith

/-!
# Comparing two adaptive choices

A change of selected index requires a change of at least one test. For equal
choices, the one-level estimate controls the entire horizontal fiber.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

namespace Base

variable (B : Base)

theorem pick_eq {p q : ℕ → ℝ} (u : B.X) (n : ℕ)
    (h : ∀ i < n, cut (B.coin i u) (p i) = cut (B.coin i u) (q i)) :
    B.pick p u n = B.pick q u n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pick, pick, ih fun i hi ↦ h i (hi.trans (Nat.lt_succ_self n))]
    have he := h n (Nat.lt_succ_self n)
    unfold cut at he
    split_ifs at * <;> simp_all only [one_ne_zero, zero_ne_one]

theorem pick_ne {p q : ℕ → ℝ} (u : B.X) (n : ℕ) (h : B.pick p u n ≠ B.pick q u n) :
    1 ≤ ∑ i ∈ Finset.range n, |cut (B.coin i u) (p i) - cut (B.coin i u) (q i)| := by
  have hn := mt (B.pick_eq u n (p := p) (q := q)) h
  push Not at hn
  obtain ⟨i, hi, he⟩ := hn
  apply le_trans _ (Finset.single_le_sum (f := fun j ↦
    |cut (B.coin j u) (p j) - cut (B.coin j u) (q j)|)
    (fun _ _ ↦ abs_nonneg _) (Finset.mem_range.mpr hi))
  unfold cut at he ⊢
  split_ifs at * <;> simp_all

end Base

namespace Cylinder

variable {B : Base}

theorem row_dist_mem (f g : Cylinder B) (u : B.X) :
    avg (fun v ↦ |f.row u v - g.row u v|) ∈ Icc 0 1 :=
  avg.bounds _ _ _ fun _ ↦ ⟨abs_nonneg _, abs_le_one (f.row_mem _ _) (g.row_mem _ _)⟩

theorem stage_change (f g : Cylinder B) {m : ℕ} (hp : f.length ≤ m) (hq : g.length ≤ m)
    (hf : f.amount ≠ 0) (hg : g.amount ≠ 0) :
    dist f.rounded g.rounded ≤ dist f g +
      ∑ i ∈ Finset.range m, |f.prob i - g.prob i| := by
  let e (i : ℕ) (u : B.X) := |cut (B.coin i u) (f.prob i) - cut (B.coin i u) (g.prob i)|
  have he (i : ℕ) : |f.prob i - g.prob i| = B.mean (e i) :=
    (B.diff i _ _ (f.prob_mem i) (g.prob_mem i)).symm
  change dist f.rounded.indicator g.rounded.indicator ≤ _
  rw [dist_rows, dist_rows]
  simp_rw [he]
  rw [← B.mean.sum, ← B.mean.add]
  refine B.mean.mono (a := 0) (b := 1 + ∑ _i ∈ Finset.range m, (1 : ℝ))
    (fun u ↦ (row_dist_mem _ _ u).1) ?_ ?_
  · intro u
    exact add_le_add (row_dist_mem _ _ u).2 (Finset.sum_le_sum fun _ _ ↦
      abs_le_one (cut_mem _ _) (cut_mem _ _))
  · intro u
    by_cases h : f.stage u = g.stage u
    · rw [row_rounded, row_rounded, h]
      exact (binary_lip (f.row_mem u) (g.row_mem u) ((f.row_prefix u).mono hp)
        ((g.row_prefix u).mono hq) _).trans
          (le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ ↦ abs_nonneg _))
    · rw [f.stage_eq u hf hp, g.stage_eq u hg hq] at h
      exact (row_dist_mem _ _ u).2.trans ((B.pick_ne u m h).trans
        (le_add_of_nonneg_left (row_dist_mem f g u).1))

end Cylinder
end
end TopologyByExample.InjectiveGroup
