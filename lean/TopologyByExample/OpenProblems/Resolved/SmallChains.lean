/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Order.Interval.Set.Basic
public import Mathlib.Data.Set.Countable
import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# Chains of small closed sets

Every uncountable set is covered by an increasing chain of smaller sets that are closed under given
operations with countable values. The operations at a stage may depend on the union of the earlier
sets. Such chains can replace chains of elementary submodels.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved

private theorem exists_closure {U : Type} (F : U → U → Set U) (hF : ∀ a b, (F a b).Countable)
    (S : Set U) :
    ∃ N, S ⊆ N ∧ (∀ a ∈ N, ∀ b ∈ N, F a b ⊆ N) ∧ #N ≤ max #S ℵ₀ := by
  let κ := max #S ℵ₀
  have hκ : ℵ₀ ≤ κ := le_max_right _ _
  let step (T : Set U) : Set U := T ∪ ⋃ p : T × T, F p.1 p.2
  let G (n : ℕ) : Set U := Nat.rec S (fun _ ↦ step) n
  have hG (n : ℕ) : G (n + 1) = step (G n) := rfl
  have hmono : Monotone G := monotone_nat_of_le_succ fun n ↦ by
    rw [hG]
    exact subset_union_left
  have hcard (n : ℕ) : #↥(G n) ≤ κ := by
    induction n with
    | zero => exact le_max_left _ _
    | succ n ih =>
      rw [hG]
      refine (mk_union_le _ _).trans (add_le_of_le hκ ih ((mk_iUnion_le _).trans ?_))
      refine (mul_le_mul' (?_ : _ ≤ κ) (ciSup_le' fun p ↦ ?_)).trans (mul_eq_self hκ).le
      · rw [mk_prod]
        simp only [lift_id]
        exact (mul_le_mul' ih ih).trans (mul_eq_self hκ).le
      · exact (hF _ _).le_aleph0.trans hκ
  refine ⟨⋃ n, G n, subset_iUnion G 0, fun a ha b hb ↦ ?_, ?_⟩
  · obtain ⟨m, hm⟩ := mem_iUnion.mp ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb
    refine Subset.trans ?_ (subset_iUnion G (max m n + 1))
    rw [hG]
    refine Subset.trans ?_ subset_union_right
    exact subset_iUnion (fun p : ↥(G (max m n)) × ↥(G (max m n)) ↦ F p.1.val p.2.val)
      (⟨a, hmono (le_max_left m n) hm⟩, ⟨b, hmono (le_max_right m n) hn⟩)
  · refine (mk_iUnion_le _).trans ((mul_le_mul' ?_ (ciSup_le' hcard)).trans (mul_eq_self hκ).le)
    rw [mk_nat]
    exact hκ

/-- An uncountable set is covered by a chain of smaller closed sets. -/
public theorem exists_chain {U : Type} (F : Set U → U → U → Set U)
    (hF : ∀ S a b, (F S a b).Countable) (A : Set U) (hA : ℵ₀ < #A) :
    ∃ (C : Type) (_ : LinearOrder C) (_ : WellFoundedLT C) (M : C → Set U), Monotone M ∧
      (∀ i, #(M i) < #A) ∧ A ⊆ ⋃ i, M i ∧
      ∀ i, ∀ a ∈ M i, ∀ b ∈ M i, F (⋃ j : Iio i, M j) a b ⊆ M i := by
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt A
  have hlt (i : A) : #(Iio i) < #A := mk_Iio_lt i hord
  choose N' hSN' hN' hNc' using fun (S : Set U) (a : U) ↦ exists_closure (F S) (hF S) (insert a S)
  let M : A → Set U := WellFoundedLT.fix fun i prev ↦
    N' (⋃ j : Iio i, prev j.val j.property) i.val
  have hM (i : A) : M i = N' (⋃ j : Iio i, M j) i.val := WellFoundedLT.fix_eq _ i
  have hsub {i j : A} (h : j < i) : M j ⊆ M i := by
    rw [hM i]
    exact ((subset_iUnion (fun k : Iio i ↦ M k) ⟨j, h⟩).trans (subset_insert _ _)).trans
      (hSN' _ _)
  have hcard (i : A) : #(M i) ≤ max #(Iio i) ℵ₀ := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have hκ : ℵ₀ ≤ max #(Iio i) ℵ₀ := le_max_right _ _
      rw [hM]
      refine (hNc' _ _).trans (max_le (mk_insert_le.trans (add_le_of_le hκ ?_
        (one_le_aleph0.trans hκ))) hκ)
      refine (mk_iUnion_le _).trans ((mul_le_mul' (le_max_left _ ℵ₀) (ciSup_le' fun j ↦ ?_)).trans
        (mul_eq_self hκ).le)
      exact (ih j j.property).trans (max_le_max_right _
        (mk_le_mk_of_subset (Iio_subset_Iio (le_of_lt j.property))))
  refine ⟨A, inferInstance, inferInstance, M, fun j i h ↦ ?_,
    fun i ↦ (hcard i).trans_lt (max_lt (hlt i) hA), fun a ha ↦ mem_iUnion.mpr ⟨⟨a, ha⟩, ?_⟩,
    fun i a ha b hb ↦ ?_⟩
  · rcases h.eq_or_lt with rfl | h
    · exact Subset.rfl
    · exact hsub h
  · rw [hM]
    exact hSN' _ _ (mem_insert _ _)
  · rw [hM i] at ha hb ⊢
    exact hN' _ _ a ha b hb

end TopologyByExample.OpenProblems.Resolved
