/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Generated

/-!
# Ideals obtained from orthogonals

Every bipolar family is an ideal, allowing also the full power set.
Each generated family is on a countable ground set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type*} {I J : Set (Set X)} {A B : Set X}

/-- Enlarging a family shrinks its orthogonal. -/
theorem orth_antitone (h : I ⊆ J) : orth J ⊆ orth I :=
  fun _ hb C hc ↦ hb C (h hc)

/-- Every set is orthogonal to the finite-set ideal. -/
theorem orth_fin (X : Type*) : orth {A : Set X | A.Finite} = univ :=
  eq_univ_of_forall fun _ _ ha ↦ Set.Finite.inter_of_right ha _

/-- Bipolar families are closed under subsets. -/
theorem Bipolar.lower (h : Bipolar I) (ha : A ∈ I) (hb : B ⊆ A) : B ∈ I := by
  rw [← show orth (orth I) = I from h]
  exact fun C hc ↦ (subset_bipolar I ha C hc).subset (inter_subset_inter hb Subset.rfl)

/-- Bipolar families are closed under finite unions. -/
theorem Bipolar.union (h : Bipolar I) (ha : A ∈ I) (hb : B ∈ I) : A ∪ B ∈ I := by
  rw [← show orth (orth I) = I from h]
  intro C hc
  rw [union_inter_distrib_right]
  exact (subset_bipolar I ha C hc).union (subset_bipolar I hb C hc)

/-- Every generated family has countable ground set. -/
theorem Generated.countable (h : Generated I) : Countable X := by
  induction h with
  | fin X => infer_instance
  | dual _ ih => exact ih
  | sum _ ih => infer_instance
  | iso e _ ih => exact e.countable_iff.mpr ih

end TopologyByExample.Alpha.Transversal.Separation
