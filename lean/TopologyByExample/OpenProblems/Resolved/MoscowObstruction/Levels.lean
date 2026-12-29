/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MoscowObstruction.Gaps
public import Mathlib.Topology.ContinuousMap.Algebra
import Mathlib.Tactic

/-!
# The finite ranges at successive levels

Multiplying by a power of two makes the range after two separate shifts
identical to the unshifted range one level higher.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MoscowObstruction

/-- Auxiliary bits selecting a power of two. -/
abbrev Aux := ℕ → Bool

/-- The compact space on which we compare ranges. -/
abbrev Base := Panel × Aux

/-- A bit selecting a multiplier. -/
def factor (b : Bool) : ℝ := if b then 2 else 1

/-- The product of the first few multipliers. -/
def height : ℕ → Aux → ℝ
  | 0, _ => 1
  | n + 1, x => factor (x 0) * height n (fun i ↦ x (i + 1))

theorem height_cont (n : ℕ) : Continuous (height n) := by
  induction n with
  | zero => exact continuous_const
  | succ n ih =>
    exact ((show Continuous factor from continuous_of_discreteTopology).comp
      (show Continuous fun x : Aux ↦ x 0 from continuous_apply _)).mul
      (ih.comp (continuous_pi fun i ↦ continuous_apply _))

theorem height_finite (n : ℕ) : (range (height n)).Finite := by
  induction n with
  | zero => simp [height]
  | succ n ih =>
    apply ((finite_range factor).image2 (· * ·) ih).subset
    rintro _ ⟨x, rfl⟩
    exact ⟨_, ⟨x 0, rfl⟩, _, ⟨fun i ↦ x (i + 1), rfl⟩, rfl⟩

theorem height_top (n : ℕ) : height n (fun _ ↦ true) = 2 ^ n := by
  induction n with
  | zero => simp [height]
  | succ n ih => simp [height, factor, ih, pow_succ']

private theorem back (i k : Row) (j l : ℝ) (x : Panel) :
    ∃ (p : Panel) (b : Bool), moved i j x = factor b * gap k l p := by
  rcases moved_cases i j x with h | h | h | h | h
  · exact ⟨flat 0, false, by norm_num [h, flat_gap, score, factor]⟩
  · exact ⟨flat 1, false, by norm_num [h, flat_gap, score, factor]⟩
  · exact ⟨flat 2, false, by norm_num [h, flat_gap, score, factor]⟩
  · exact ⟨flat 1, true, by norm_num [h, flat_gap, score, factor]⟩
  · exact ⟨flat 2, true, by norm_num [h, flat_gap, score, factor]⟩

private theorem forth (i k : Row) (j l : ℝ) (x : Panel) (b : Bool) :
    ∃ p, moved i j p = factor b * gap k l x := by
  rcases gap_cases k l x with h | h | h
  · exact ⟨flat 0, by norm_num [h, flat_moved, score]⟩
  · cases b
    · exact ⟨flat 1, by norm_num [h, flat_moved, score, factor]⟩
    obtain ⟨p, hp⟩ := moved_extreme i j 1 2
    exact ⟨p, by norm_num [hp, score, factor, h]⟩
  · cases b
    · exact ⟨flat 2, by norm_num [h, flat_moved, score, factor]⟩
    obtain ⟨p, hp⟩ := moved_extreme i j 2 1
    exact ⟨p, by norm_num [hp, score, factor, h]⟩

/-- Individual readings with a prescribed initial scale. -/
def test (d : ℝ) (n : ℕ) (v : Vertex) : C(Base, ℝ) where
  toFun x := d * height n x.2 * read v x.1
  continuous_toFun := (continuous_const.mul ((height_cont n).comp continuous_snd)).mul
    ((read v).continuous.comp continuous_fst)

/-- Shift in the array factor only. -/
def swap (v : Vertex) : Base ≃ₜ Base :=
  (turn v).prodCongr (Homeomorph.refl _)

/-- Relative displacement before the shifts. -/
def initial (d : ℝ) (n : ℕ) (i : Row) (j : ℝ) : C(Base, ℝ) :=
  test d n (.inr j) - test d n (.inl i)

/-- Relative displacement after the shifts. -/
def finalGap (d : ℝ) (n : ℕ) (i : Row) (j : ℝ) : C(Base, ℝ) :=
  (test d n (.inr j)).comp (swap (.inr j)).toContinuousMap -
  (test d n (.inl i)).comp (swap (.inl i)).toContinuousMap

theorem initial_eq (d : ℝ) (n : ℕ) (i : Row) (j : ℝ) (x : Base) :
    initial d n i j x = d * height n x.2 * gap i j x.1 := by
  rw [gap, mul_sub]
  rfl

theorem final_eq (d : ℝ) (n : ℕ) (i : Row) (j : ℝ) (x : Base) :
    finalGap d n i j x = d * height n x.2 * moved i j x.1 := by
  rw [moved, mul_sub]
  rfl


theorem initial_finite (d : ℝ) (n : ℕ) (i : Row) (j : ℝ) :
    (range (initial d n i j)).Finite := by
  apply ((height_finite n).image2 (fun h v ↦ d * h * v)
    (show ({0, 1, -1} : Set ℝ).Finite by simp)).subset
  rintro _ ⟨x, rfl⟩
  exact ⟨_, ⟨x.2, rfl⟩, gap i j x.1, gap_cases i j x.1, (initial_eq d n i j x).symm⟩

/-- The range agrees with every unshifted pair at the following level. -/
theorem range_eq (d : ℝ) (n : ℕ) (i k : Row) (j l : ℝ) :
    range (finalGap d n i j) = range (initial d (n + 1) k l) := by
  apply Subset.antisymm
  · rintro _ ⟨⟨x, u⟩, rfl⟩
    obtain ⟨p, b, hp⟩ := back i k j l x
    refine ⟨(p, fun i ↦ Nat.casesOn i b u), ?_⟩
    rw [initial_eq, final_eq]
    change d * (factor b * height n u) * gap k l p = d * height n u * moved i j x
    rw [hp]
    ring
  · rintro _ ⟨⟨x, u⟩, rfl⟩
    obtain ⟨p, hp⟩ := forth i k j l x (u 0)
    refine ⟨(p, fun i ↦ u (i + 1)), ?_⟩
    rw [initial_eq, final_eq]
    dsimp only [height]
    rw [hp]
    ring

end TopologyByExample.OpenProblems.Resolved.MoscowObstruction
