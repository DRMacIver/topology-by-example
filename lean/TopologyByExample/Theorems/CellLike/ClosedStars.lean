/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Mesh

/-!
# Closed intersections of stars parametrized by a point

Use every vertex whose coordinate exceeds half the uniform
weight. At least one exists, and the resulting condition on
the pair of points is closed.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

/-- Half the uniform coordinate. -/
def cut (P : Type) [Fintype P] : ℝ := (2 * (Fintype.card P : ℝ))⁻¹

theorem cut_pos (P : Type) [Fintype P] [Nonempty P] : 0 < cut P := by
  unfold cut
  positivity

theorem large (x : Poly P) : ∃ p, cut P < x.weight p := by
  have : Nonempty P := ⟨x.greatestVertex⟩
  by_contra! h
  have he := Finset.sum_le_sum (s := Finset.univ) fun p _ ↦ h p
  rw [x.sum_weight, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at he
  have eq : (Fintype.card P : ℝ) * cut P = 2⁻¹ := by
    unfold cut
    have hp : 0 < (Fintype.card P : ℝ) := by positivity
    field_simp
  rw [eq] at he
  norm_num at he

theorem pos_of_large {x : Poly P} {p : P} (h : cut P < x.weight p) :
    0 < x.weight p := by
  have : Nonempty P := ⟨p⟩
  exact (cut_pos P).trans h

/-- The first point belongs to the stars of all large vertices of the second. -/
def Near (x y : Poly P) : Prop := ∀ p, cut P < y.weight p → x ∈ star p

namespace Near

theorem refl (x : Poly P) : Near x x := fun _ h ↦ star_of_pos (pos_of_large h)

theorem vertex {p : P} {y : Poly P} (h : cut P < y.weight p) : Near (pt p) y := by
  intro j hj i hi
  rw [pt_pos.mp hi]
  exact (refl y) j hj p (pos_of_large h)

theorem closed {X : Type*} [TopologicalSpace X] {f g : X → Poly P}
    (hf : Continuous f) (hg : Continuous g) : IsClosed {x | Near (f x) (g x)} := by
  let U := fun i j : P ↦ {x | (f x).weight i ≤ 0} ∪ {x | (g x).weight j ≤ cut P}
  have hu (i j : P) : IsClosed (U i j) :=
    (isClosed_le ((Realization.continuous_weight i).comp hf) continuous_const).union
      (isClosed_le ((Realization.continuous_weight j).comp hg) continuous_const)
  have h : {x | Near (f x) (g x)} = ⋂ i, ⋂ j, ⋂ (_ : ¬(i ≤ j ∨ j ≤ i)), U i j := by
    ext x
    simp only [Set.mem_ofPred_eq, Set.mem_iInter]
    constructor
    · intro hx i j hn
      by_cases hi : 0 < (f x).weight i
      · exact .inr (le_of_not_gt fun hj ↦ hn (hx j hj i hi))
      · exact .inl (le_of_not_gt hi)
    · intro hx j hj i hi
      by_contra hn
      exact (hx i j hn).elim (not_le.mpr hi) (not_le.mpr hj)
  rw [h]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ hu i j

end Near

end Poly

end TopologyByExample.CellLike
