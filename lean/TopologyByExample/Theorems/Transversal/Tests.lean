/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Choices
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Large sets of a single matrix

A set is large if it meets infinitely many rows infinitely. Under the
full selection hypothesis a convergent set meets each member of any
prescribed countable list of large sets infinitely. In the other
direction, one can trim the rows against countably many small sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal

variable {X : Type*} {s : ℕ → Set X}

/-- A set with infinite trace on infinitely many rows. -/
def Large (s : ℕ → Set X) (E : Set X) : Prop :=
  {i | (s i ∩ E).Infinite}.Infinite

variable [TopologicalSpace X] {x : X}

/-- Every thinning using all indices has a convergent full transversal. -/
def HasFull (x : X) (s : ℕ → Set X) : Prop :=
  ∀ t : ℕ → Set X, (∀ n, t n ⊆ s n) → (∀ n, (t n).Infinite) →
    univ ∈ rowIdeal .hit x t

/-- Repeatedly assign fresh rows to each of countably many demands. -/
theorem HasFull.simultaneous (h : HasFull x s) (hs : Rows x s)
    (hd : Pairwise (Disjoint on s)) (E : ℕ → Set X) (he : ∀ j, Large s (E j)) :
    ∃ A ⊆ ⋃ i, s i, Converges x A ∧ ∀ j, (A ∩ E j).Infinite := by
  classical
  obtain ⟨f, hf, hm⟩ := choose_distinct
    (fun n ↦ {i | (s i ∩ E (Nat.unpair n).1).Infinite}) fun n ↦ he _
  let t (i) := if i ∈ range f then s i ∩ E (Nat.unpair (invFun f i)).1 else s i
  have sub (i) : t i ⊆ s i := by
    unfold t
    split
    · exact inter_subset_left
    · exact Subset.rfl
  have eq (n) : t (f n) = s (f n) ∩ E (Nat.unpair n).1 := by
    simp only [t, ite_eq_left (mem_range_self _), leftInverse_invFun hf n]
  have hi (i) : (t i).Infinite := by
    by_cases hif : i ∈ range f
    · obtain ⟨n, rfl⟩ := hif
      rw [eq]
      exact hm n
    simpa only [t, ite_eq_right hif] using (hs i).2.1
  obtain ⟨a, ha, hl⟩ := full_transversal_iff.mp (h t sub hi)
  have hsa (i) := sub i (ha i)
  have hai : Injective a := fun i j hij ↦ by_contra fun hn ↦
    disjoint_left.mp (hd hn) (hsa i) (hij.symm ▸ hsa j)
  refine ⟨_, range_subset_iff.mpr fun i ↦ mem_iUnion.mpr ⟨i, hsa i⟩, hl, fun j ↦ ?_⟩
  have hj : Injective (Nat.pair j) := fun _ _ he ↦
    (Prod.mk.inj (Nat.pairEquiv.injective he)).2
  refine (infinite_range_of_injective (hai.comp (hf.comp hj))).mono ?_
  rintro _ ⟨k, rfl⟩
  have hk := ha (f (Nat.pair j k))
  rw [eq, Nat.unpair_pair] at hk
  exact ⟨mem_range_self _, hk.2⟩

omit [TopologicalSpace X] in
/-- Keep almost all of every row while meeting each row-finite set
almost contained in one of the prescribed small sets only finitely. -/
theorem trim (E : ℕ → Set X) (h : ∀ j, ¬ Large s (E j)) :
    ∃ A ⊆ ⋃ i, s i, (∀ i, (s i \ A).Finite) ∧
      ∀ B : Set X, (∀ i, (s i ∩ B).Finite) → ∀ j, (B \ E j).Finite → (A ∩ B).Finite := by
  let R i := {j ∈ Iic i | (s i ∩ E j).Finite}
  let t i := s i \ ⋃ j ∈ R i, E j
  refine ⟨⋃ i, t i, iUnion_mono fun _ ↦ sdiff_subset, fun i ↦ ?_, fun B hb j hj ↦ ?_⟩
  · have hr : (R i).Finite := (finite_Iic i).subset fun _ hz ↦ hz.1
    refine (hr.biUnion (t := fun j ↦ s i ∩ E j) fun _ hz ↦ hz.2).subset ?_
    rintro z ⟨hz, hn⟩
    have : z ∈ ⋃ j ∈ R i, E j :=
      by_contra fun he ↦ hn (mem_iUnion.mpr ⟨i, hz, he⟩)
    obtain ⟨j, hm, he⟩ := mem_iUnion₂.mp this
    exact mem_iUnion₂.mpr ⟨j, hm, hz, he⟩
  have hf := not_infinite.mp (show ¬ {i | (s i ∩ E j).Infinite}.Infinite from h j)
  refine (hj.union (((finite_Iio j).union hf).biUnion (fun i _ ↦ hb i))).subset ?_
  rintro z ⟨hz, hB⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hz
  by_cases he : z ∈ E j
  · refine .inr (mem_iUnion₂.mpr ⟨i, ?_, hi.1, hB⟩)
    by_contra hn
    have hji : j ≤ i := le_of_not_gt fun hlt ↦ hn (.inl hlt)
    have hfin : (s i ∩ E j).Finite := not_infinite.mp fun hin ↦ hn (.inr hin)
    exact hi.2 (mem_iUnion₂.mpr ⟨j, ⟨hji, hfin⟩, he⟩)
  exact .inl ⟨hB, he⟩

end TopologyByExample.Alpha.Transversal
