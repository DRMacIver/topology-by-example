/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# Choosing disjoint finite sets

If at most `𝔠` families of finite sets are given, and each family contains sets that miss any
given set of size less than `𝔠`, then one can choose a member of each family so that the chosen
sets are pairwise disjoint.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved

/-- Pairwise disjoint finite sets can be chosen from at most `𝔠` families if each family avoids
all sets of size less than `𝔠`. -/
public theorem exists_disjoint_choice {ι A : Type} (hι : #ι ≤ 𝔠) (ℱ : ι → Set (Set A))
    (h : ∀ i (Z : Set A), #Z < 𝔠 → ∃ P ∈ ℱ i, P.Finite ∧ Disjoint P Z) :
    ∃ P : ι → Set A, (∀ i, P i ∈ ℱ i) ∧ Pairwise fun i j ↦ Disjoint (P i) (P j) := by
  classical
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt ι
  have hlt (i : ι) : #(Iio i) < 𝔠 := (mk_Iio_lt i hord).trans_le hι
  let step (i : ι) (prev : ∀ j, j < i → Set A) : Set A :=
    if hP : ∃ P ∈ ℱ i, P.Finite ∧ Disjoint P (⋃ j : Iio i, prev j.val j.property)
      then hP.choose else ∅
  let P : ι → Set A := WellFoundedLT.fix step
  have key (i : ι) : P i ∈ ℱ i ∧ (P i).Finite ∧ Disjoint (P i) (⋃ j : Iio i, P j) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have hsmall : #(⋃ j : Iio i, P j) < 𝔠 := by
        have hle : #(⋃ j : Iio i, P j) ≤ #(Iio i) * ℵ₀ := by
          refine (mk_iUnion_le _).trans (mul_le_mul_right ?_ _)
          exact ciSup_le' fun j ↦ (ih j.val j.property).2.1.lt_aleph0.le
        exact hle.trans_lt (mul_lt_of_lt aleph0_le_continuum (hlt i) aleph0_lt_continuum)
      have hP := h i _ hsmall
      have he : P i = hP.choose := (WellFoundedLT.fix_eq step i).trans (dite_eq_left hP)
      rw [he]
      exact hP.choose_spec
  refine ⟨P, fun i ↦ (key i).1, fun i j hij ↦ ?_⟩
  rcases lt_or_gt_of_ne hij with h | h
  · exact ((key j).2.2.mono_right (subset_iUnion (fun k : Iio j ↦ P k) ⟨i, h⟩)).symm
  · exact (key i).2.2.mono_right (subset_iUnion (fun k : Iio i ↦ P k) ⟨j, h⟩)

end TopologyByExample.OpenProblems.Resolved
