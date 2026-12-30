/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanCodes
public import Mathlib.Topology.Algebra.Group.Subgroup
import Mathlib.Data.ZMod.Basic

/-!
# The subgroup of finite sums of rows

Rows of a binary matrix generate a subgroup of a Boolean cube. If on every
countable set of rows the columns realise all binary functions, then singleton
tests distinguish all finite sums. Each countable subset of the group then
has countable closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

open Cardinal

variable {r : OmegaOne → Cube}

/-- The finite sum of the indicated rows. -/
def total (r : OmegaOne → Cube) (s : Finset OmegaOne) : Cube := ∑ i ∈ s, r i

/-- Negation on the Boolean cube is the identity. -/
theorem neg_eq_self (x : Cube) : -x = x := funext fun _ ↦ ZMod.neg_eq_self_mod_two _

/-- The subgroup of all finite sums of rows. -/
def subgroup (r : OmegaOne → Cube) : AddSubgroup Cube where
  carrier := range (total r)
  zero_mem' := ⟨∅, Finset.sum_empty⟩
  add_mem' := by
    rintro _ _ ⟨s, rfl⟩ ⟨t, rfl⟩
    have h : s ∩ t ⊆ s ∪ t :=
      Finset.Subset.trans Finset.inter_subset_left Finset.subset_union_left
    refine ⟨(s ∪ t) \ (s ∩ t), ?_⟩
    unfold total
    rw [Finset.sum_sdiff_eq_sub h, sub_eq_add_neg, neg_eq_self, Finset.sum_union_inter]
  neg_mem' := by
    intro x hx
    rwa [neg_eq_self]

/-- The subgroup with its subspace topology. -/
abbrev Group (r : OmegaOne → Cube) := ↥(subgroup r)

/-- A row is the sum on a singleton. -/
theorem row_mem (r : OmegaOne → Cube) (i : OmegaOne) : r i ∈ subgroup r :=
  ⟨{i}, Finset.sum_singleton r i⟩

/-- All sums using only the designated set of rows. -/
def sums (r : OmegaOne → Cube) (S : Set OmegaOne) : Set Cube :=
  total r '' {s : Finset OmegaOne | (s : Set OmegaOne) ⊆ S}

/-- There are only countably many sums on countably many rows. -/
theorem countable_sums (r : OmegaOne → Cube) {S : Set OmegaOne} (hs : S.Countable) :
    (sums r S).Countable := by
  have h := (countable_ofPred_finite_subset hs).preimage
    (Finset.coe_injective (α := OmegaOne))
  unfold sums
  refine Set.Countable.image (Set.Countable.mono ?_ h) _
  intro s hsub
  exact ⟨s.finite_toSet, hsub⟩

/-- Every binary function on a countable set of rows agrees there with some column. -/
def AllTests (r : OmegaOne → Cube) : Prop :=
  ∀ S : Set OmegaOne, S.Countable → ∀ z : Cube, ∃ i, ∀ j ∈ S, r j i = z j

/-- One column reads membership of a fixed row index in all finite subsets of a
prescribed countable set. -/
theorem AllTests.singleton (hr : AllTests r) {S : Set OmegaOne} (hs : S.Countable)
    (a : OmegaOne) : ∃ i, ∀ s : Finset OmegaOne, (s : Set OmegaOne) ⊆ S →
      total r s i = if a ∈ s then 1 else 0 := by
  obtain ⟨i, hi⟩ := hr S hs fun j ↦ if a = j then 1 else 0
  refine ⟨i, fun s h ↦ ?_⟩
  unfold total
  rw [Finset.sum_apply, Finset.sum_congr rfl (fun j hj ↦ hi j (h hj))]
  exact Finset.sum_ite_eq s a (fun _ ↦ (1 : ZMod 2))

/-- Under the test condition every group element has a unique finite representation. -/
theorem AllTests.injective (hr : AllTests r) : Function.Injective (total r) := by
  intro s t he
  ext a
  obtain ⟨i, hi⟩ := hr.singleton (s.countable_toSet.union t.countable_toSet) a
  have h := congrFun he i
  rw [hi s subset_union_left, hi t subset_union_right] at h
  constructor
  · intro hs
    by_contra ht
    rw [ite_eq_left hs, ite_eq_right ht] at h
    exact one_ne_zero h
  · intro ht
    by_contra hs
    rw [ite_eq_right hs, ite_eq_left ht] at h
    exact zero_ne_one h

/-- Different rows give different subgroup elements. -/
theorem AllTests.row_injective (hr : AllTests r) :
    Function.Injective (fun i ↦ (⟨r i, row_mem r i⟩ : Group r)) := by
  intro i j he
  have ht : total r {i} = total r {j} := by
    rw [total, total, Finset.sum_singleton, Finset.sum_singleton]
    exact congrArg Subtype.val he
  exact Finset.singleton_injective (hr.injective ht)

/-- Under the test condition the subgroup has cardinality aleph one. -/
theorem AllTests.cardinality (hr : AllTests r) : #(Group r) = ℵ₁ := by
  change #(range (total r)) = _
  rw [mk_range_eq _ hr.injective, mk_finset_of_infinite, mk_index]

end TopologyByExample.LuzinBoolean
