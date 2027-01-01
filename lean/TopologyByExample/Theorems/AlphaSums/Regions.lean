/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSums.Iteration
public import TopologyByExample.Theorems.AlphaSums.Ultrafilters
import all TopologyByExample.Theorems.AlphaTests

/-!
# An ultrafilter preserving the positive set of available innings

An inning is available in a region if its offer contains a converging
row inside that region. This operation preserves finite unions. We can
therefore stay positive in every member of a suitable ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.Alpha.Timing

open Tests

variable {X : Type*} [TopologicalSpace X] {x : X} {D U V : Set X}
  {s : ℕ → Set X} {J : Set (Set ℕ)}

/-- Innings where some row on the support fits inside the given region. -/
def available (x : X) (D : Set X) (s : ℕ → Set X) (U : Set X) : Set ℕ :=
  {i | s i ∩ U ∉ testFamily x D}

/-- Enlarging the region preserves availability. -/
theorem available_mono (h : U ⊆ V) : available x D s U ⊆ available x D s V := by
  intro i hi he
  exact hi fun A hd ha ↦ (he A hd ha).subset
    (inter_subset_inter Subset.rfl (inter_subset_inter Subset.rfl h))

/-- No inning has a row in a set orthogonal to all converging sets. -/
theorem available_empty (h : U ∈ testFamily x D) : available x D s (V ∩ U) = ∅ := by
  apply eq_empty_of_forall_notMem
  exact fun i hi ↦ hi fun A hd ha ↦ (h A hd ha).subset
    (inter_subset_inter Subset.rfl (inter_subset_right.trans inter_subset_right))

/-- An infinite converging set has an infinite part on one of the two sides. -/
theorem available_union (x : X) (D : Set X) (s : ℕ → Set X) (U V : Set X) :
    available x D s (U ∪ V) = available x D s U ∪ available x D s V := by
  refine Subset.antisymm ?_ (union_subset (available_mono subset_union_left)
    (available_mono subset_union_right))
  intro i hi
  by_contra hn
  have hu : s i ∩ U ∈ testFamily x D := of_not_not fun he ↦ hn (.inl he)
  have hv : s i ∩ V ∈ testFamily x D := of_not_not fun he ↦ hn (.inr he)
  refine hi fun A hd ha ↦ ?_
  rw [inter_union_distrib_left, inter_union_distrib_left]
  exact (hu A hd ha).union (hv A hd ha)

/-- Choose an ultrafilter so every further restriction inside it keeps
a positive set of available innings. -/
theorem WeakLaw.ultrafilter (hj : WeakLaw J) (h : available x D s V ∉ J) :
    ∃ p : Ultrafilter X, (∀ U ∈ p, U ∉ testFamily x D) ∧
      ∀ U ∈ p, available x D s (V ∩ U) ∉ J := by
  let l : Filter X := {
    sets := {U | available x D s (V ∩ Uᶜ) ∈ J}
    univ_sets := by
      change available x D s (V ∩ univᶜ) ∈ J
      rw [compl_univ, available_empty (fun _ _ _ ↦ finite_empty.subset inter_subset_right)]
      exact hj.empty
    sets_of_superset := fun h he ↦ hj.lower
      (available_mono (inter_subset_inter Subset.rfl (compl_subset_compl.mpr he))) h
    inter_sets := fun h he ↦ by
      rw [mem_ofPred_eq, compl_inter, inter_union_distrib_left, available_union]
      exact hj.union h he }
  have : l.NeBot := by
    refine neBot_iff.mpr fun he ↦ h ?_
    have hm : available x D s (V ∩ ∅ᶜ) ∈ J := show ∅ ∈ l from empty_mem_iff_bot.mpr he
    rwa [compl_empty, inter_univ] at hm
  let p := Ultrafilter.of l
  have hp : (p : Filter X) ≤ l := Ultrafilter.of_le _
  have hu (U) (hm : U ∈ p) : available x D s (V ∩ U) ∉ J := by
    intro he
    refine Ultrafilter.compl_mem_iff_notMem.mp (hp ?_) hm
    change available x D s (V ∩ Uᶜᶜ) ∈ J
    rwa [compl_compl]
  refine ⟨p, fun U hm he ↦ hu U hm ?_, hu⟩
  rw [available_empty he]
  exact hj.empty

end TopologyByExample.Alpha.Timing
