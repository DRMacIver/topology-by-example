/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapLocal
import Mathlib.Tactic

/-!
# Relative evaluation of the mixed-difference square

Sum over all 36 parameterizations of the standard simplex. The resulting
cochain vanishes on the boundary by the pairing of staircase faces, and
evaluates to one on the original ordered vertices.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Convexity Set

/-- Evaluate the mixed difference using the fixed sheet of a simplex. -/
def marked (a : Index) (t : Domain) : Vertex := label (cell a t)

/-- Evaluation of the square using the fixed sheet. -/
def sheetSquare (a : Index) (w : Plot 4) : Bit :=
  let v := marked a ∘ w
  value a.1 (v 0) (v 1) (v 2) * value a.1 (v 2) (v 3) (v 4)

/-- Aggregate all sheets and staircases on a single standard simplex. -/
def total (w : Plot 4) : Bit := ∑ a : Index, sheetSquare a w

/-- The total on the original vertices is one. -/
theorem total_corners : total corners = 1 := by
  simp only [total, sheetSquare, Function.comp_apply, marked, label_corners]
  rw [Fintype.sum_prod_type]
  exact sq_sum

private theorem square_closed (s : Fin 6) (x y z u v w : Vertex) :
    value s y z u * value s u v w + value s x z u * value s u v w +
    value s x y u * value s u v w + value s x y z * value s z v w +
    value s x y z * value s z u w + value s x y z * value s z u v = 0 := by
  have he := value_closed s x y z u
  have hf := value_closed s z u v w
  grind only

private theorem diff_square (a : Index) (w : Plot 5) : diff (sheetSquare a) w = 0 := by
  rw [diff, Fin.sum_univ_six]
  exact square_closed a.1 (marked a (w 0)) (marked a (w 1)) (marked a (w 2))
    (marked a (w 3)) (marked a (w 4)) (marked a (w 5))

/-- The total is closed on arbitrary tuples of parameter points. -/
theorem diff_total (w : Plot 5) : diff total w = 0 := by
  unfold diff total
  rw [Finset.sum_comm]
  exact Finset.sum_eq_zero fun a _ ↦ diff_square a w

/-- Summing identical terms on paired facets gives zero. -/
theorem paired_zero (i : Fin 5) (f : Index → Bit) (h : ∀ a, f a = f (mate i a)) :
    ∑ a, f a = 0 := by
  refine Finset.sum_ninvolution (mate i) (fun a ↦ ?_) (fun a _ ↦ (mate_inv i a).2)
    (fun _ ↦ Finset.mem_univ _) (fun a ↦ (mate_inv i a).1)
  rw [← h a]
  grind only

private theorem marked_mem (a : Index) (i : Fin 5) (w : StdSimplex ℝ (Fin 4)) :
    Carried (cell a (facet i w)) (marked a (facet i w)) :=
  ⟨(label_spec _).1.1, (label_spec _).2.1⟩

private theorem marked_value (a : Index) (i : Fin 5) (x y z : StdSimplex ℝ (Fin 4)) :
    value a.1 (marked a (facet i x)) (marked a (facet i y)) (marked a (facet i z)) =
      value (mate i a).1 (marked (mate i a) (facet i x)) (marked (mate i a) (facet i y))
        (marked (mate i a) (facet i z)) := by
  let v := path a.2 ∘ i.succAbove
  have hm : ∀ t, (∃ j, (v j).1 = (marked a (facet i t)).1) ∧
      (∃ j, (v j).2 = (marked a (facet i t)).2) := by
    intro t
    have h := marked_mem a i t
    change 0 < project (Prod.fst ∘ path a.2) (facet i t) _ ∧
      0 < project (Prod.snd ∘ path a.2) (facet i t) _ at h
    rw [project_facet, project_facet] at h
    exact ⟨project_support _ _ _ h.1.ne', project_support _ _ _ h.2.ne'⟩
  obtain ⟨j, hj⟩ := (hm x).1
  obtain ⟨k, hk⟩ := (hm y).1
  obtain ⟨l, hl⟩ := (hm y).2
  obtain ⟨m, hm'⟩ := (hm z).2
  have eq : ∀ t, marked (mate i a) (facet i t) = marked a (facet i t) :=
    fun t ↦ congrArg label (cell_mate a i t).symm
  rw [eq, eq, eq, value, value, ← hj, ← hk, ← hl, ← hm']
  exact (mate_face i a).2 j k l m

/-- The square is relative to the boundary after summation. -/
theorem relative_total : Relative total := by
  intro i w
  apply paired_zero i
  intro a
  exact congrArg₂ (· * ·) (marked_value a i (w 0) (w 1) (w 2))
    (marked_value a i (w 2) (w 3) (w 4))

end TopologyByExample.OpenProblems.Resolved.Gap
