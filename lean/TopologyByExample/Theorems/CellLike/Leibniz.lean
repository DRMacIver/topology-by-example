/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Cup
public import TopologyByExample.Theorems.CellLike.AcyclicModels
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Leibniz rule for the simplicial cup product

For each vertex of a face, separate deletions before and after that vertex.
In the two corresponding products of coboundaries a common summand occurs
at the join. Those two copies cancel in characteristic two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X : SSet.{0}} {n p q : ℕ}

theorem split_sum (h : p + q = n) (f : Fin n → F) :
    ∑ i, f i = (∑ i : Fin p, f ⟨i.val, by omega⟩) +
      ∑ i : Fin q, f ⟨p + i.val, by omega⟩ := by
  subst n
  exact Fin.sum_univ_add f

private theorem seam_d (a b : Co X) (x : X _⦋n + 1⦌)
    (i : Fin (n + 1)) (hi : i.val = p) (h : p + q = n) :
    (∑ j, seam a b (X.δ j x) i) = seam (d a) b x i.succ + seam a (d b) x i.castSucc := by
  rw [split_sum (show (p + 1) + (q + 1) = n + 2 by omega),
    seam_eq _ _ x _ (show i.succ.val = p + 1 from congrArg Nat.succ hi)
      (show p + 1 + q = n + 1 by omega),
    seam_eq _ _ x _ (show i.castSucc.val = p from hi) (show p + (q + 1) = n + 1 by omega),
    d_mk, d_mk, Finset.sum_mul, Finset.mul_sum]
  rw [Fin.sum_univ_castSucc (n := p + 1), Fin.sum_univ_succ (n := q + 1),
    slice_face_last, slice_face_zero, add_assoc (∑ _ : Fin (p + 1), _) _ (_ + _), cancel_left]
  congr 1
  · refine Finset.sum_congr rfl fun j _ ↦ ?_
    rw [seam_eq _ _ _ _ hi h, slice_face_inside _ _ _ j.castSucc (by simp),
      slice_face_before _ _ (show p + q ≤ n from h.le) (by dsimp; omega)]
  · refine Finset.sum_congr rfl fun j _ ↦ ?_
    rw [seam_eq _ _ _ _ hi h, slice_face_after _ _ _ (by dsimp; omega),
      slice_face_inside _ _ _ j.succ (by dsimp; omega)]

/-- The cochain product rule, for arbitrary inhomogeneous cochains. -/
theorem d_cup (a b : Co X) : d (cup a b) = cup (d a) b + cup a (d b) := by
  funext t
  obtain ⟨n, x, rfl⟩ := t.mk_surjective
  cases n with
  | zero => simp [cup_mk, seam]
  | succ n =>
    simp only [d_mk, cup_mk, Pi.add_apply]
    rw [Finset.sum_comm, Fin.sum_univ_succ (seam (d a) b x),
      Fin.sum_univ_castSucc (seam a (d b) x)]
    have ha : seam (d a) b x 0 = 0 := by
      rw [seam_eq _ _ _ _ (show (0 : Fin (n + 2)).val = 0 from rfl) (zero_add _),
        d_vertex, zero_mul]
    have hb : seam a (d b) x (Fin.last _) = 0 := by
      rw [seam_eq _ _ _ _ (Fin.val_last _) (add_zero _), d_vertex, mul_zero]
    rw [ha, zero_add, hb, add_zero, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ ↦ seam_d a b x i rfl (q := n - i.val) (by omega)

end TopologyByExample.CellLike
