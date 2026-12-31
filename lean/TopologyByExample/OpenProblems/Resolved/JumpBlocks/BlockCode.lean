/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.JumpBlocks.SignedDistance

/-!
# Coding blocks by signed distances

Scores at a dense sequence of pivots distinguish different blocks. For two different blocks,
the scores before their first difference are locally constant at both points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.JumpBlocks



variable {X : Type} [TopologicalSpace X] {B : Board X} {d : ℕ → X} {T : ℕ → Set X}
  {x y z p : X}

/-- The lexicographic code for a block. -/
def code (B : Board X) (d : ℕ → X) (T : ℕ → Set X) (x : X) : Lex (ℕ → ℝ) :=
  toLex fun i => score B T (d i) x

/-- A noncentral block has nonzero score. -/
theorem score_ne_zero (B : Board X) (h : profile T x ≠ profile T p) : score B T p x ≠ 0 := by
  have hx : x ≠ p := by rintro rfl; exact h rfl
  rcases B.compare hx with hxp | hpx
  · exact (score_neg h hxp).ne
  · exact (score_pos h hpx).ne'

namespace Board.System

variable (S : B.System d T) (hd : DenseRange d)

include S hd

/-- All points of a block have the same scores. -/
theorem score_eq (e : profile T x = profile T y) (p : X) :
    score B T p x = score B T p y := by
  classical
  by_cases hx : profile T x = profile T p
  · rw [score_eq_zero B hx, score_eq_zero B (e.symm.trans hx)]
  have hy : profile T y ≠ profile T p := fun h => hx (e.trans h)
  have eq : Nat.find (exists_diff hx) = Nat.find (exists_diff hy) := by
    apply Nat.find_congr'
    intro n
    change (¬(n ∈ profile T x ↔ p ∈ T n)) ↔ ¬(n ∈ profile T y ↔ p ∈ T n)
    rw [e]
  rw [score, dite_eq_left hx, score, dite_eq_left hy]
  simp only [eq, (S.uniform hd e hx).1]

/-- The code distinguishes all blocks. -/
theorem code_eq_iff : code B d T x = code B d T y ↔ profile T x = profile T y := by
  constructor
  · intro e
    ext n
    obtain ⟨_, hz, i, rfl⟩ := mem_closure_iff_nhds.mp (hd x) _ (S.prefix_const x n)
    have h : |score B T (d i) x| < 1 / (n + 1 : ℝ) :=
      (score_lt_iff B n).mpr fun k hk => (hz k hk).symm
    have he : score B T (d i) x = score B T (d i) y :=
      congrArg (fun t : Lex (ℕ → ℝ) => ofLex t i) e
    rw [he] at h
    exact (hz n le_rfl).symm.trans (((score_lt_iff B n).mp h n le_rfl).symm)
  · intro e
    exact congrArg toLex (funext fun _ => S.score_eq hd e _)

omit hd in
/-- Earlier scores are locally constant on either side of a strict comparison of codes. -/
theorem earlier {n : ℕ} (h : profile T x ≠ profile T y)
    (he : ∀ i < n, score B T (d i) x = score B T (d i) y) :
    ∀ᶠ z in 𝓝 x, ∀ i < n, score B T (d i) z = score B T (d i) y := by
  refine (eventually_all_finite (Set.finite_Iio n)).mpr fun i hi => ?_
  have hx : profile T x ≠ profile T (d i) := by
    intro hx
    have hy : profile T y ≠ profile T (d i) := fun e => h (hx.trans e.symm)
    exact score_ne_zero B hy ((he i hi).symm.trans (score_eq_zero B hx))
  filter_upwards [S.score_const hx] with z hz using hz.trans (he i hi)

/-- Strict lower rays of the codes are open. -/
theorem code_lower (h : code B d T x < code B d T y) :
    ∀ᶠ z in 𝓝 x, code B d T z < code B d T y := by
  have ne := mt (S.code_eq_iff hd).mpr h.ne
  obtain ⟨n, he, hn⟩ := h
  have hf : ∀ᶠ z in 𝓝 x, score B T (d n) z < score B T (d n) y :=
    (S.score_continuous (d n)).continuousAt.eventually (gt_mem_nhds hn)
  filter_upwards [S.earlier ne he, hf] with z hz hzn using ⟨n, hz, hzn⟩

/-- Strict upper rays of the codes are open. -/
theorem code_upper (h : code B d T x < code B d T y) :
    ∀ᶠ z in 𝓝 y, code B d T x < code B d T z := by
  have ne := mt (S.code_eq_iff hd).mpr h.ne
  obtain ⟨n, he, hn⟩ := h
  have hf : ∀ᶠ z in 𝓝 y, score B T (d n) x < score B T (d n) z :=
    (S.score_continuous (d n)).continuousAt.eventually (lt_mem_nhds hn)
  filter_upwards [S.earlier (n := n) (Ne.symm ne) (fun i hi => (he i hi).symm), hf]
    with z hz hzn using ⟨n, fun i hi => (hz i hi).symm, hzn⟩

end Board.System

end TopologyByExample.OpenProblems.Resolved.JumpBlocks
