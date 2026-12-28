/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.JumpBlocks.BlockTests
public import Mathlib.Order.PiLex

/-!
# Signed distances to test blocks

The first test on which two points disagree gives an ultrametric on the blocks. Signing it
by the tournament orientation makes exterior points approach a block on the correct side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.JumpBlocks



variable {X : Type} [TopologicalSpace X] {B : Board X} {d : ℕ → X} {T : ℕ → Set X}
  {x y z p : X}

omit [TopologicalSpace X] in
/-- Distinct blocks differ at some test. -/
theorem exists_diff (h : profile T x ≠ profile T p) :
    ∃ n, ¬(x ∈ T n ↔ p ∈ T n) :=
  not_forall.mp (fun he => h (Set.ext he))

open Classical in
/-- Distance between the blocks, signed by comparison with the pivot. -/
def score (B : Board X) (T : ℕ → Set X) (p x : X) : ℝ :=
  if h : profile T x ≠ profile T p then
    let r : ℝ := 1 / (Nat.find (exists_diff h) + 1 : ℝ)
    if B.lt x p then -r else r
  else 0

/-- The pivot block itself has score zero. -/
theorem score_eq_zero (B : Board X) (e : profile T x = profile T p) : score B T p x = 0 := by
  simp [score, e]

/-- Noncentral scores are negative to the left of the pivot. -/
theorem score_neg (h : profile T x ≠ profile T p) (hx : B.lt x p) : score B T p x < 0 := by
  rw [score, dite_eq_left h]
  simp only [hx, ↓reduceIte]
  rw [neg_lt_zero]
  positivity

/-- Noncentral scores are positive to the right of the pivot. -/
theorem score_pos (h : profile T x ≠ profile T p) (hx : B.lt p x) : 0 < score B T p x := by
  rw [score, dite_eq_left h]
  simp only [B.asymm hx, ↓reduceIte]
  positivity

/-- Distances below the given threshold are precisely agreement up through test k. -/
theorem score_lt_iff (B : Board X) (k : ℕ) :
    |score B T p x| < 1 / (k + 1 : ℝ) ↔ ∀ n ≤ k, x ∈ T n ↔ p ∈ T n := by
  classical
  by_cases he : profile T x = profile T p
  · rw [score_eq_zero B he, abs_zero]
    refine iff_of_true (by positivity) ?_
    intro n _
    change n ∈ profile T x ↔ n ∈ profile T p
    rw [he]
  let m := Nat.find (exists_diff he)
  have hab : |score B T p x| = 1 / (m + 1 : ℝ) := by
    rw [score, dite_eq_left he]
    dsimp only
    split
    · rw [abs_neg, abs_of_pos (by positivity)]
    · rw [abs_of_pos (by positivity)]
  rw [hab, one_div_lt_one_div (by positivity) (by positivity), add_lt_add_iff_right,
    Nat.cast_lt]
  exact ⟨fun h n hn => not_not.mp (Nat.find_min (exists_diff he) (hn.trans_lt h)),
    fun h => lt_of_not_ge fun hm => Nat.find_spec (exists_diff he) (h m hm)⟩

namespace Board.System

variable (S : B.System d T)

include S

/-- A finite prefix of the test outcomes is locally constant. -/
theorem prefix_const (x : X) (k : ℕ) :
    ∀ᶠ z in 𝓝 x, ∀ n ≤ k, z ∈ T n ↔ x ∈ T n := by
  refine (eventually_all_finite (Set.finite_Iic k)).mpr ?_
  intro n _
  by_cases h : x ∈ T n
  · filter_upwards [(S.test n).1.isOpen.mem_nhds h] with z hz using iff_of_true hz h
  · filter_upwards [(S.test n).1.compl.isOpen.mem_nhds h] with z hz using iff_of_false hz h

/-- Scores away from the pivot block are locally constant. -/
theorem score_const (h : profile T x ≠ profile T p) :
    ∀ᶠ z in 𝓝 x, score B T p z = score B T p x := by
  classical
  have hx : x ≠ p := by rintro rfl; exact h rfl
  have ho : ∀ᶠ z in 𝓝 x, B.lt z p ↔ B.lt x p := by
    rcases B.compare hx with hxp | hpx
    · filter_upwards [(B.lower p).mem_nhds hxp] with z hz using iff_of_true hz hxp
    · filter_upwards [(B.upper p).mem_nhds hpx] with z hz using
        iff_of_false (B.asymm hz) (B.asymm hpx)
  let m := Nat.find (exists_diff h)
  filter_upwards [S.prefix_const x m, ho] with z hz he
  have hzm : ¬(z ∈ T m ↔ p ∈ T m) :=
    fun e => Nat.find_spec (exists_diff h) ((hz m le_rfl).symm.trans e)
  have hzp : profile T z ≠ profile T p := by
    intro eq
    apply hzm
    change m ∈ profile T z ↔ m ∈ profile T p
    rw [eq]
  have eq : Nat.find (exists_diff hzp) = m := by
    refine le_antisymm (Nat.find_min' (exists_diff hzp) hzm) (le_of_not_gt ?_)
    intro hl
    exact Nat.find_spec (exists_diff hzp)
      ((hz _ hl.le).trans (not_not.mp (Nat.find_min (exists_diff h) hl)))
  rw [score, dite_eq_left hzp, score, dite_eq_left h]
  simp only [he, eq, m]

/-- The signed distance to each pivot block is continuous. -/
theorem score_continuous (p : X) : Continuous (score B T p) := by
  refine continuous_iff_continuousAt.mpr fun x => ?_
  by_cases h : profile T x = profile T p
  · rw [Metric.continuousAt_iff']
    intro ε hε
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    filter_upwards [S.prefix_const x k] with z hz
    rw [score_eq_zero B h, Real.dist_eq, sub_zero]
    refine lt_trans ((score_lt_iff B k).mpr ?_) hk
    intro n hn
    apply (hz n hn).trans
    change n ∈ profile T x ↔ n ∈ profile T p
    rw [h]
  · exact tendsto_const_nhds.congr' ((S.score_const h).mono fun _ he => he.symm)

end Board.System

end TopologyByExample.OpenProblems.Resolved.JumpBlocks
