/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.Levels
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Data.List.Induction

/-!
# Realizing binary cylinder codes as Borel probability measures

Split the unit interval recursively in the given proportions. A point chooses
a branch of this subdivision, with right endpoints excluded throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

open MeasureTheory
open scoped ENNReal

/-- Prefix of a binary branch at level `k`. -/
def word (k : ℕ) (x : ℕ → Bool) : List Bool :=
  List.ofFn fun i : Fin k => x i.val

@[simp] theorem word_length (k : ℕ) (x : ℕ → Bool) : (word k x).length = k :=
  List.length_ofFn

theorem word_succ (k : ℕ) (x : ℕ → Bool) : word (k + 1) x = word k x ++ [x k] := by
  unfold word
  rw [List.ofFn_succ', List.concat_eq_append]
  rfl

/-- The cylinder in the definition of equivalence of measure codes. -/
def cell (s : List Bool) : Set (ℕ → Bool) :=
  {x | ∀ i : Fin s.length, x i.val = s[i]}

theorem mem_cell {s : List Bool} {x : ℕ → Bool} :
    x ∈ cell s ↔ word s.length x = s := by
  unfold word
  conv_rhs => rhs; rw [← List.ofFn_get s]
  rw [List.ofFn_inj, funext_iff]
  rfl

theorem cell_word (k : ℕ) (x : ℕ → Bool) : cell (word k x) = PiNat.cylinder x k := by
  ext y
  rw [mem_cell, word_length, PiNat.mem_cylinder_iff]
  change List.ofFn _ = List.ofFn _ ↔ _
  rw [List.ofFn_inj, funext_iff]
  exact ⟨fun h i hi => h ⟨i, hi⟩, fun h i => h i i.isLt⟩

theorem cell_eq {x : ℕ → Bool} {s : List Bool} (h : x ∈ cell s) :
    cell s = PiNat.cylinder x s.length := by
  conv_lhs => arg 1; rw [← mem_cell.mp h]
  exact cell_word _ _

theorem cell_measurable (s : List Bool) : MeasurableSet (cell s) := by
  unfold cell
  rw [ofPred_forall]
  exact MeasurableSet.iInter fun i =>
    (measurable_pi_apply (i.val : ℕ)) (measurableSet_singleton _)

variable (μ : CantorProbMeasure)

private def leftEnd (s : List Bool) : ℝ :=
  s.reverseRecOn 0 fun r b a => a + if b then μ.val (r ++ [false]) else 0

private def splitAt (s : List Bool) := leftEnd μ s + μ.val (s ++ [false])

private def walk (t : ℝ) : ℕ → List Bool
  | 0 => []
  | k + 1 => let s := walk t k
             s ++ [decide (splitAt μ s ≤ t)]

private def branch (t : ℝ) (k : ℕ) : Bool :=
  decide (splitAt μ (walk μ t k) ≤ t)

private theorem branch_walk (t : ℝ) (k : ℕ) : word k (branch μ t) = walk μ t k := by
  induction k with
  | zero => simp [word, walk]
  | succ k ih => rw [word_succ, ih, walk, branch]

private theorem branch_measurable : Measurable (branch μ) := by
  classical
  let : MeasurableSpace (List Bool) := ⊤
  let : DiscreteMeasurableSpace (List Bool) := ⟨fun _ => trivial⟩
  have hw (k : ℕ) : Measurable (fun t => walk μ t k) := by
    induction k with
    | zero => exact measurable_const
    | succ k ih =>
      have hm := measurableSet_le ((Measurable.of_discrete (f := splitAt μ)).comp ih)
        (measurable_id' : Measurable (fun t : ℝ => t))
      convert! ((Measurable.of_discrete (f := fun s : List Bool => s ++ [true])).comp ih).piecewise
        hm ((Measurable.of_discrete (f := fun s : List Bool => s ++ [false])).comp ih) using 1
      · ext t : 1
        simp [walk, Set.piecewise, apply_ite, decide_eq_true_eq]
      · exact Classical.decPred _
  apply Measurable.of_eval
  intro k
  have hm := measurableSet_le ((Measurable.of_discrete (f := splitAt μ)).comp (hw k))
    (measurable_id' : Measurable (fun t : ℝ => t))
  convert! (measurable_const (a := true)).piecewise hm (measurable_const (a := false)) using 1
  · ext t : 1
    simp [branch, Set.piecewise]
  · exact Classical.decPred _

private theorem preimage_branch (s : List Bool) :
    branch μ ⁻¹' cell s ∩ Ico 0 1 = Ico (leftEnd μ s) (leftEnd μ s + μ.val s) := by
  induction s using List.reverseRecOn with
  | nil =>
    simp [cell, leftEnd, μ.property.2.1]
  | append_singleton s b ih =>
    ext t
    have ht := Set.ext_iff.mp ih t
    simp only [mem_inter_iff, mem_preimage, mem_cell, mem_Ico] at ht ⊢
    rw [List.length_append, List.length_singleton, word_succ]
    have he : word s.length (branch μ t) ++ [branch μ t s.length] = s ++ [b] ↔
        word s.length (branch μ t) = s ∧ branch μ t s.length = b := by
      refine ⟨fun h => ?_, ?_⟩
      · simpa using List.append_inj h (word_length _ _)
      · rintro ⟨ha, hb⟩
        rw [ha, hb]
    rw [he, and_right_comm, ht]
    have hd : leftEnd μ (s ++ [b]) = leftEnd μ s +
        if b then μ.val (s ++ [false]) else 0 := by
      simp [leftEnd]
    rw [hd]
    have hs := μ.property.2.2 s
    have hf := μ.property.1 (s ++ [false])
    have hg := μ.property.1 (s ++ [true])
    have hw : (leftEnd μ s ≤ t ∧ t < leftEnd μ s + μ.val s) → walk μ t s.length = s :=
      fun h => (branch_walk μ t s.length).symm.trans (ht.mpr h).1
    have hi (h : leftEnd μ s ≤ t ∧ t < leftEnd μ s + μ.val s) :
        branch μ t s.length = decide (leftEnd μ s + μ.val (s ++ [false]) ≤ t) := by
      simp [branch, hw h, splitAt]
    cases b <;> simp only [Bool.false_eq_true, ite_false, ite_true, add_zero] <;>
      constructor
    all_goals
      first
      | rintro ⟨h : _ ∧ _, hbit⟩
        rw [hi h] at hbit
        simp only [decide_eq_true_eq, decide_eq_false_iff_not, not_le] at hbit
        constructor <;> linarith [h.1, h.2]
      | intro h
        have h' : leftEnd μ s ≤ t ∧ t < leftEnd μ s + μ.val s := by
          constructor <;> linarith [h.1, h.2]
        refine ⟨h', ?_⟩
        rw [hi h']
        simp only [decide_eq_true_eq, decide_eq_false_iff_not, not_le]
        linarith [h.1, h.2]

/-- The Borel probability measure realized by a binary cylinder code. -/
@[no_expose] def coded : Measure (ℕ → Bool) := (volume.restrict (Ico (0 : ℝ) 1)).map (branch μ)

theorem coded_cell (s : List Bool) : coded μ (cell s) = ENNReal.ofReal (μ.val s) := by
  rw [coded, Measure.map_apply (branch_measurable μ) (cell_measurable s),
    Measure.restrict_apply ((branch_measurable μ) (cell_measurable s)),
    preimage_branch, Real.volume_Ico, add_sub_cancel_left]

instance : IsProbabilityMeasure (coded μ) where
  measure_univ := by
    have h : cell [] = univ := by ext; simp [cell]
    rw [← h, coded_cell, μ.property.2.1, ENNReal.ofReal_one]

end TopologyByExample.OpenProblems.Solutions.TbeOp0568
