/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ManyDigits
public import TopologyByExample.Theorems.ConnectedCuts.Cardinality
public import TopologyByExample.Theorems.ConnectedCuts.Unions

/-!
# The Boolean coset ring cannot contain all unions

For many disjoint atoms choose a finite linear subspace meeting every
one of them. The numbers of points of the atoms inside that sample are
positive weights. The signed binary estimate would apply to every subset
sum of those weights, contradicting the arithmetic obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open scoped Function
open TopologyByExample.ConnectedCuts.Dyadic

variable {A : ℕ → Set Coordinate}

theorem value_toggle (hA : Pairwise (Disjoint on A)) (c : ℕ → Bool) (s : Finset ℕ)
    (x : Coordinate) :
    value ((assemble A c + assemble A (toggle s c)) x) =
      ∑ i ∈ s, value (mark (A i) x) := by
  rw [Pi.add_apply]
  by_cases h : ∃ i, x ∈ A i
  · obtain ⟨i, hi⟩ := h
    rw [assemble_at hA hi, assemble_at hA hi]
    have hz (j : ℕ) (hj : j ≠ i) : value (mark (A j) x) = 0 := by
      have hn : x ∉ A j := fun hx ↦ Set.disjoint_left.mp (hA hj) hx hi
      rw [mark_apply, ite_eq_right hn, value_zero]
    by_cases hs : i ∈ s
    · rw [Finset.sum_eq_single_of_mem i hs (fun j _ hj ↦ hz j hj), mark_apply, ite_eq_left hi,
        toggle, ite_eq_left hs]
      cases c i <;> simp
    · rw [Finset.sum_eq_zero (fun j hj ↦ hz j (fun h ↦ hs (h ▸ hj))), toggle, ite_eq_right hs,
        ZModModule.add_self, value_zero]
  · push Not at h
    rw [assemble_outside h, assemble_outside h, zero_add, value_zero]
    exact (Finset.sum_eq_zero fun i _ ↦ by rw [mark_apply, ite_eq_right (h i), value_zero]).symm

theorem weight_toggle (hA : Pairwise (Disjoint on A)) (c : ℕ → Bool) (s : Finset ℕ)
    (W : Window) :
    W.weight (assemble A c + assemble A (toggle s c)) =
      ∑ i ∈ s, W.weight (mark (A i)) := by
  unfold Window.weight
  simp_rw [value_toggle hA]
  rw [Finset.sum_comm]

theorem positive_samples (hne : ∀ i, (A i).Nonempty) (s : Finset ℕ) :
    ∃ W : Window, ∀ i ∈ s, 0 < W.weight (mark (A i)) := by
  classical
  let p := fun i ↦ (hne i).choose
  let S : Set V := (fun i ↦ (p i).val) '' (s : Set ℕ)
  let W : Window := ⟨Submodule.span Scalar S, finite_span (s.finite_toSet.image _)⟩
  refine ⟨W, fun i hi ↦ ?_⟩
  have hm : p i ∈ W.points :=
    Window.mem_points.mpr (Submodule.subset_span ⟨i, hi, rfl⟩)
  have hs : 0 < value (mark (A i) (p i)) := by
    rw [mark_apply, ite_eq_left (show p i ∈ A i from (hne i).choose_spec), value_one]
    decide
  exact hs.trans_le (Finset.single_le_sum (f := fun x ↦ value (mark (A i) x))
    (fun _ _ ↦ value_nonneg _) hm)

/-- An infinite disjoint family of nonempty sets of nonzero vectors has a
union outside the coset ring. -/
theorem exists_union_notMem_ring (hA : Pairwise (Disjoint on A))
    (hne : ∀ n, (A n).Nonempty) :
    ∃ J : Set ℕ, mark (⋃ i ∈ J, A i) ∉ ring := by
  by_contra! h
  obtain ⟨r, k, c, hc⟩ := tail_bound hA h
  let K := sizeBound r
  let s := Finset.Ico k (k + factor K ^ (K + 1))
  obtain ⟨W, hw⟩ := positive_samples hne s
  have hs : factor K ^ (K + 1) ≤ s.card := by simp [s]
  obtain ⟨u, hu, hbad⟩ := exists_not_sparse hw hs
  have hg := sparse_weight (hc u fun i hi ↦ (Finset.mem_Ico.mp (hu hi)).1) W
  rw [weight_toggle hA] at hg
  exact hbad hg

end TopologyByExample.ConnectedCuts.Boolean
