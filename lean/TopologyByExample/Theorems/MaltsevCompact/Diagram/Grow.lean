/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Diagram.Bound
public import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic.Linarith

/-!
# Growing a determinant bound through a connected diagram

An inverse diagonal lower bound of one passes to each newly attached
vertex. Thus a bound of four on the absolute determinant of an active
set persists all the way to a connected diagram if this diagonal
criterion holds on the initial set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Matrix

namespace TopologyByExample.MaltsevCompact.Diagram

variable {I : Type} [Fintype I] (D : Diagram I)

theorem row_le (x : I → ℝ) (hx : 0 ≤ x) {j : I} (hz : x j = 0) (i : I) :
    (D.C *ᵥ x) j ≤ D.C j i * x i := by
  classical
  have h := Finset.sum_le_sum_of_subset_of_nonpos (f := fun k ↦ D.C j k * x k)
    (Finset.subset_univ ({i} : Finset I)) (by
      intro k _ _
      by_cases he : j = k
      · subst k
        rw [hz, mul_zero]
      · exact mul_nonpos_of_nonpos_of_nonneg (D.off _ _ he) (hx k))
  rw [Finset.sum_singleton] at h
  exact h

variable [DecidableEq I] {D} {s : Finset I} {i j : I}

theorem Bound.attach (h : D.Bound s i 1) (e : D.Edge i j) (hj : j ∉ s) :
    D.Bound (insert j s) j 1 := by
  obtain ⟨x, hx, hz, he, ht⟩ := h
  refine ⟨x + Pi.single j 1,?_,?_,?_,?_⟩
  · refine add_nonneg hx (fun k ↦ ?_)
    simp only [Pi.single_apply, Pi.zero_apply]
    split <;> norm_num
  · intro k hk
    rw [Finset.mem_insert, not_or] at hk
    simp [hz k hk.2, hk.1]
  · rw [mulVec_add, mulVec_single_one]
    intro k
    rw [Pi.add_apply, col_apply]
    by_cases hk : k = j
    · subst k
      rw [D.diag, Pi.single_eq_same]
      have hh := D.row_le x hx (hz j hj) i
      have hm := mul_le_mul_of_nonneg_right e.symm.unit (hx i)
      linarith
    · rw [Pi.single_eq_of_ne hk]
      have he' := he k
      by_cases hki : k = i
      · subst k
        rw [Pi.single_eq_same] at he'
        linarith [e.unit]
      · rw [Pi.single_eq_of_ne hki] at he'
        exact add_nonpos he' (D.off k j hk)
  · simp [hz j hj]

/-- An active set suitable for propagation. -/
def Seed (D : Diagram I) (s : Finset I) :=
  s.Nonempty ∧ |(D.active s).det| ≤ 4 ∧ ∀ i ∈ s, D.Bound s i 1

theorem Seed.grow (h : D.Seed s) (hi : i ∈ s) (hj : j ∉ s) (e : D.Edge i j) :
    D.Seed (insert j s) := by
  have hb := (h.2.2 i hi).attach e hj
  refine ⟨Finset.insert_nonempty _ _,?_, fun k hk ↦ ?_⟩
  · simpa only [mul_one] using (hb.det hj).trans h.2.1
  · rcases Finset.mem_insert.mp hk with rfl | hk
    · exact hb
    · exact (h.2.2 k hk).mono (Finset.subset_insert _ _)

theorem Joined.bound (h : D.Joined) (hs : D.Seed s) : |D.C.det| ≤ 4 := by
  obtain ⟨t, ht, hm⟩ := (Set.toFinite {u : Finset I | D.Seed u}).exists_maximal ⟨s, hs⟩
  have hu : t = Finset.univ := by
    apply Finset.eq_univ_of_forall
    intro j
    by_contra hj
    obtain ⟨a, ha, b, hb, e⟩ := h (t : Set I) ht.1 ⟨j, hj⟩
    have hsub := hm (ht.grow ha hb e) (Finset.subset_insert b t)
    exact hb (hsub (Finset.mem_insert_self b t))
  simpa only [hu, D.active_univ] using ht.2.1

end TopologyByExample.MaltsevCompact.Diagram
