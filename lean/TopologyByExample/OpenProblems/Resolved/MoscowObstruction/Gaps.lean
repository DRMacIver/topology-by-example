/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MoscowObstruction.Arrays
import Mathlib.Tactic

/-!
# Differences of the two tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MoscowObstruction

/-- The common input before translation. -/
def zeroBits : Bits := fun _ ↦ false

/-- Read the value of a vertex at the all-zero input. -/
def read (v : Vertex) : C(Panel, ℝ) where
  toFun p := score (p.val (v, zeroBits))
  continuous_toFun := score_continuous.comp
    ((show Continuous fun p : Board ↦ p (v, zeroBits) from continuous_apply _).comp
      continuous_subtypeVal)

/-- Difference of readings at the common input. -/
def gap (i : Row) (j : ℝ) (p : Panel) : ℝ := read (.inr j) p - read (.inl i) p

/-- Difference after the two separate shifts. -/
def moved (i : Row) (j : ℝ) (p : Panel) : ℝ :=
  read (.inr j) (turn (.inr j) p) - read (.inl i) (turn (.inl i) p)

theorem gap_cases (i : Row) (j : ℝ) (p : Panel) :
    gap i j p = 0 ∨ gap i j p = 1 ∨ gap i j p = -1 := by
  have h := p.property.2 i j zeroBits
  change score (p.val (.inr j, zeroBits)) - score (p.val (.inl i, zeroBits)) = 0 ∨
    score (p.val (.inr j, zeroBits)) - score (p.val (.inl i, zeroBits)) = 1 ∨
    score (p.val (.inr j, zeroBits)) - score (p.val (.inl i, zeroBits)) = -1
  generalize p.val (.inr j, zeroBits) = a, p.val (.inl i, zeroBits) = b at *
  fin_cases a <;> fin_cases b <;> norm_num [score] at *

theorem moved_cases (i : Row) (j : ℝ) (p : Panel) :
    moved i j p = 0 ∨ moved i j p = 1 ∨ moved i j p = -1 ∨
      moved i j p = 2 ∨ moved i j p = -2 := by
  unfold moved read
  simp only [ContinuousMap.coe_mk]
  generalize (turn (.inr j) p).val (.inr j, zeroBits) = a,
    (turn (.inl i) p).val (.inl i, zeroBits) = b
  fin_cases a <;> fin_cases b <;> norm_num [score]

/-- A constant row layer of zeros against a constant column layer. -/
def flat (d : Fin 3) : Panel := by
  refine ⟨fun vw ↦ Sum.elim (fun _ ↦ 0) (fun _ ↦ d) vw.1, fun _ _ _ _ ↦ rfl, ?_⟩
  intro i j w
  fin_cases d <;> norm_num [score]

instance : Nonempty Panel := ⟨flat 0⟩

theorem flat_gap (i : Row) (j : ℝ) (d : Fin 3) : gap i j (flat d) = score d := by
  change score d - score 0 = _
  norm_num [score]

theorem flat_moved (i : Row) (j : ℝ) (d : Fin 3) : moved i j (flat d) = score d := by
  change score d - score 0 = _
  norm_num [score]

/-- Two vertices watching the same bit. -/
def shared (i : Row) (j : ℝ) (u : Vertex) (hi : Sees (.inl i) u)
    (hj : Sees (.inr j) u) (f : Bool → Fin 3) : Panel := by
  refine ⟨fun vw ↦ if vw.1 = .inl i ∨ vw.1 = .inr j then f (vw.2 u) else 0, ?_, ?_⟩
  · intro v d w hd
    dsimp only
    split
    · next hv =>
      have hn : u ≠ d := by
        rintro rfl
        rcases hv with rfl | rfl
        · exact hd hi
        · exact hd hj
      simp [flipBit, hn]
    · rfl
  · intro k l w
    dsimp only
    generalize f (w u) = a
    split_ifs <;> fin_cases a <;> norm_num [score]

theorem moved_extreme (i : Row) (j : ℝ) (x y : Fin 3) :
    ∃ p, moved i j p = score x - score y := by
  by_cases h : j ∈ i
  · refine ⟨shared i j (.inr j) h (show j = j from rfl)
      (fun z ↦ if z then x else y), ?_⟩
    simp [moved, read, turn, shift, shared, flipBit, zeroBits]
  · refine ⟨shared i j (.inl i) (show i = i from rfl) h
      (fun z ↦ if z then y else x), ?_⟩
    simp [moved, read, turn, shift, shared, flipBit, zeroBits]

end TopologyByExample.OpenProblems.Resolved.MoscowObstruction
