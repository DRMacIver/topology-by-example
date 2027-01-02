/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Conditions
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Countably many triples on disjoint columns

To prescribe a sequence of triples on mutually disjoint arrays, take
the product of the ideals in each of the three positions. Restriction
to a column recovers that component exactly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Triple

variable {B H T I : ℕ → Set (Set ℕ)}

/-- The ideal of all sets whose section at each column belongs to the
corresponding ideal. -/
def columns (I : ℕ → Set (Set ℕ)) : Set (Set ℕ) :=
  {S | ∀ i, Nat.pair i ⁻¹' S ∈ I i}

/-- Membership of a set supported on a single column. -/
theorem column_iff (hi : ∀ i, WeakLaw (I i)) (i : ℕ) (A : Set ℕ) :
    Nat.pair i '' A ∈ columns I ↔ A ∈ I i := by
  have hj : Injective (Nat.pair i) := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2
  have he := preimage_image_eq A hj
  constructor
  · intro h
    exact he ▸ h i
  intro h j
  by_cases he' : j = i
  · subst j
    exact he.symm ▸ h
  apply (hi j).finite
  apply finite_empty.subset
  rintro k ⟨l, -, hk⟩
  exact (he' (Nat.pair_eq_pair.mp hk).1.symm).elim

/-- The product of ideals is again an ideal. -/
theorem weak_columns (hi : ∀ i, WeakLaw (I i)) : WeakLaw (columns I) := by
  refine ⟨fun hs h i ↦ (hi i).lower (preimage_mono hs) (h i),
    fun h h' i ↦ (hi i).union (h i) (h' i), fun hf i ↦ (hi i).finite ?_⟩
  exact hf.preimage (fun _ _ _ _ h ↦ (Nat.pair_eq_pair.mp h).2)

/-- Take products simultaneously in the three positions. -/
theorem nested_columns (hc : ∀ i, Nested (B i) (H i) (T i)) :
    Nested (columns B) (columns H) (columns T) :=
  ⟨weak_columns fun i ↦ (hc i).cofinite, weak_columns fun i ↦ (hc i).infinite,
    weak_columns fun i ↦ (hc i).hit, fun _ h i ↦ (hc i).first (h i),
    fun _ h i ↦ (hc i).second (h i)⟩

/-- Fullness is preserved by products. -/
theorem full_columns (hi : ∀ i, I i = univ) : columns I = univ :=
  eq_univ_of_forall fun _ i ↦ (hi i).symm ▸ mem_univ _

/-- An infinite set with no infinite section already belongs to the
product. Otherwise thin just one infinite section. -/
theorem tall_columns (hi : ∀ i, WeakLaw (I i)) (ht : ∀ i, Tall (I i)) :
    Tall (columns I) := by
  intro S hs
  by_cases hf : ∀ i, (Nat.pair i ⁻¹' S).Finite
  · exact ⟨S, Subset.rfl, hs, fun i ↦ (hi i).finite (hf i)⟩
  obtain ⟨i, h⟩ := not_forall.mp hf
  obtain ⟨A, ha, he, hm⟩ := ht i _ h
  have hj : Injective (Nat.pair i) := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2
  exact ⟨_, image_subset_iff.mpr ha, he.image hj.injOn, (column_iff hi i A).mpr hm⟩

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- Display a sequence of triples with all rows of all arrays mutually disjoint. -/
def Together (x : X) (B H T : ℕ → Set (Set ℕ)) : Prop :=
  ∃ s : ℕ → ℕ → Set X, Pairwise (Disjoint on uncurry s) ∧
    ∀ i, Rows x (s i) ∧ rowIdeal .cofinite x (s i) = B i ∧
      rowIdeal .infinite x (s i) = H i ∧ rowIdeal .hit x (s i) = T i

/-- Each entry is displayed individually. -/
theorem Together.displays (h : Together x B H T) (i : ℕ) :
    Displays x (B i) (H i) (T i) := by
  obtain ⟨s, hd, hs⟩ := h
  exact ⟨s i, (hs i).1, fun j k h ↦ hd (i := (i, j)) (j := (i, k))
    (fun e ↦ h (congrArg Prod.snd e)), (hs i).2⟩

/-- Recover a single ideal by keeping only the rows of a given column. -/
theorem column_ideal (hi : ∀ i, WeakLaw (I i)) {q : Portion} {s : ℕ → Set X}
    (he : rowIdeal q x s = columns I) (i : ℕ) :
    rowIdeal q x (s ∘ Nat.pair i) = I i := by
  ext A
  rw [← column_iff hi i A, ← he]
  constructor
  · rintro ⟨C, hc, hm⟩
    refine ⟨C, hc, ?_⟩
    rintro _ ⟨j, hj, rfl⟩
    exact hm j hj
  rintro ⟨C, hc, hm⟩
  exact ⟨C, hc, fun j hj ↦ hm _ (mem_image_of_mem _ hj)⟩

/-- One display of the products gives mutually disjoint displays of
all the original triples at the same point. -/
theorem together_of_columns (hc : ∀ i, Nested (B i) (H i) (T i))
    (h : Displays x (columns B) (columns H) (columns T)) : Together x B H T := by
  obtain ⟨s, hs, hd, hb, hh, ht⟩ := h
  refine ⟨fun i ↦ s ∘ Nat.pair i, ?_, fun i ↦ ⟨hs.reindex _,
    column_ideal (fun j ↦ (hc j).cofinite) hb i, column_ideal (fun j ↦ (hc j).infinite) hh i,
    column_ideal (fun j ↦ (hc j).hit) ht i⟩⟩
  rintro ⟨i, j⟩ ⟨k, l⟩ h
  apply hd (i := Nat.pair i j) (j := Nat.pair k l)
  exact fun e ↦ h (Prod.ext (Nat.pair_eq_pair.mp e).1 (Nat.pair_eq_pair.mp e).2)

end TopologyByExample.Alpha.Triple
