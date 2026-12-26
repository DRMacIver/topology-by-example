/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeightLines.Family

/-!
# The almost disjoint family of split branches at all heights

Combine the assigned set with the upper side of each label. At any fixed cut
every countably infinite set of points approaching that cut meets one of the
resulting branches infinitely. Every countable list of upper sides there has a
single branch meeting them all.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.HeightLines

open SplitBranch

theorem assigned_countable (t : Cut) (i : Label) : (assigned t i).Countable := by
  rcases assigned_cases t i with h | ⟨A, -, h⟩
  · rw [h]
    exact countable_empty
  rw [h]
  exact (eligible A).small

theorem assigned_approaches (t : Cut) (i : Label) : Approaches t (assigned t i) := by
  rcases assigned_cases t i with h | ⟨A, -, h⟩
  · rw [h]
    exact fun _ _ _ _ ↦ finite_empty.subset fun _ hx ↦ hx.1
  rw [h]
  exact (eligible A).approach

theorem assigned_positive (t : Cut) (i : Label) : ∀ x ∈ assigned t i, 0 < height x := by
  rcases assigned_cases t i with h | ⟨A, -, h⟩
  · rw [h]
    exact fun _ hx ↦ hx.elim
  rw [h]
  exact (eligible A).positive

theorem assigned_upper (t : Cut) (i j : Label) : (assigned t i ∩ upper t j).Finite := by
  rcases assigned_cases t i with h | ⟨A, -, h⟩
  · rw [h, empty_inter]
    exact finite_empty
  rw [h]
  exact (eligible A).finite j

theorem assigned_pair (t : Cut) {i j : Label} (hij : i ≠ j) :
    (assigned t i ∩ assigned t j).Finite := by
  rcases assigned_cases t i with h | ⟨A, rfl, h⟩
  · rw [h, empty_inter]
    exact finite_empty
  rcases assigned_cases t j with k | ⟨B, rfl, k⟩
  · rw [k, inter_empty]
    exact finite_empty
  rw [h, k]
  exact finite_inter (mt (congrArg label) hij)

/-- A branch is supported by the assigned set and the entire upper side. -/
def branch (t : Cut) (i : Label) : Branch Point where
  lower := assigned t i \ upper t i
  upper := upper t i
  cut := t.val
  disjoint := disjoint_sdiff_left
  upper_infinite := upper_infinite _ _
  countable := ((assigned_countable t i).mono sdiff_subset).union (countable_range _)
  positive := by
    rintro x (h | ⟨n, rfl⟩)
    · exact assigned_positive t i x h.1
    exact t.property.trans_lt (lt_above t i n)
  above := forall_mem_range.mpr (lt_above t i)
  approach := by
    rw [sdiff_union_self]
    exact (assigned_approaches _ _).union (upper_approaches _ _)

theorem support (t : Cut) (i : Label) :
    (branch t i).support = assigned t i ∪ upper t i :=
  sdiff_union_self

theorem supports_inter (t : Cut) {i j : Label} (h : i ≠ j) :
    ((branch t i).support ∩ (branch t j).support).Finite := by
  rw [support, support, union_inter_distrib_right, inter_union_distrib_left,
    inter_union_distrib_left, disjoint_iff_inter_eq_empty.mp (upper_disjoint t h), union_empty,
    inter_comm (upper t i)]
  exact ((assigned_pair t h).union (assigned_upper t i j)).union (assigned_upper t j i)

/-- Use all nonnegative cuts. -/
instance : Family Point where
  branches := range fun p : Cut × Label ↦ branch p.1 p.2
  ad := by
    rintro _ ⟨⟨r, i⟩, rfl⟩ _ ⟨⟨t, j⟩, rfl⟩ hne
    by_cases h : r = t
    · subst t
      exact supports_inter r (mt (congrArg (branch r)) hne)
    exact Approaches.inter_finite (branch r i).approach (branch t j).approach h

theorem branch_mem (t : Cut) (i : Label) : branch t i ∈ branches := ⟨(t, i), rfl⟩

/-- Every countably infinite set of positive points approaching the cut meets
one of its branches infinitely. -/
theorem meets_branch {A : Set Point} {t : Cut} (ha : A.Countable) (hi : A.Infinite)
    (hp : ∀ x ∈ A, 0 < height x) (ht : Approaches t A) :
    ∃ i, (A ∩ (branch t i).support).Infinite := by
  by_contra! hn
  have he : Eligible t A :=
    ⟨ha, hi, hp, ht, fun i ↦ (hn i).subset (inter_subset_inter_right _ (fun _ hx ↦ Or.inr hx))⟩
  obtain ⟨B, hb⟩ := meets_member he
  apply hb
  have h := hn (label B)
  rw [support, assigned_label] at h
  exact h.subset (inter_subset_inter_right _ subset_union_left)

/-- A single branch meets every upper side on an injective list. -/
theorem meets_list (t : Cut) (f : ℕ ↪ Label) :
    ∃ i, ∀ n, ((branch t i).support ∩ upper t (f n)).Nonempty := by
  let A : Member t := ⟨transversal t f, (exists_family t).choose_spec.1 (mem_range_self f)⟩
  refine ⟨label A, fun n ↦ ?_⟩
  rw [support, assigned_label]
  exact (transversal_hits t f n).mono (inter_subset_inter_left _ subset_union_left)

end TopologyByExample.HeightLines
