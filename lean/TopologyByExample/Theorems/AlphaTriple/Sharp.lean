/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Diagonal
public import TopologyByExample.Theorems.AlphaTriple.Profiles
public import TopologyByExample.Theorems.AlphaBlocks
import all TopologyByExample.Theorems.AlphaBlocks

/-!
# When testing just one row ideal is insufficient

Smallness apart from finitely many columns produces two examples.
With finite sections it gives a tall ideal failing the infinite-meeting
test. With ultrafilter-small sections it gives a nonmeagre ideal failing
the disjoint subunion test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Triple

open Timing

/-- Require smallness in all but finitely many columns. -/
def almostColumns (D : Set (Set ℕ)) : Set (Set ℕ) :=
  {S | {i | Nat.pair i ⁻¹' S ∉ D}.Finite}

variable {D : Set (Set ℕ)}

/-- Smallness on every column implies smallness on almost all of them. -/
theorem columns_subset (D : Set (Set ℕ)) : columns (fun _ ↦ D) ⊆ almostColumns D :=
  fun _ h ↦ finite_empty.subset fun i hi ↦ hi (h i)

/-- Allowing finitely many exceptions preserves the ideal laws. -/
theorem weak_almostColumns (hd : WeakLaw D) : WeakLaw (almostColumns D) := by
  refine ⟨fun hs h ↦ ?_, fun h h' ↦ ?_, fun hf ↦
    columns_subset D ((weak_columns (fun _ ↦ hd)).finite hf)⟩
  · exact Set.Finite.subset h fun i hi hm ↦ hi (hd.lower (preimage_mono hs) hm)
  apply (Set.Finite.union h h').subset
  exact fun i hi ↦ or_iff_not_imp_left.mpr fun e h ↦ hi (hd.union (not_not.mp e) h)

/-- Whole columns belong to the ideal, and they are mutually disjoint. -/
theorem whole_columns (hd : WeakLaw D) :
    (∀ i, range (Nat.pair i) ∈ almostColumns D) ∧
      Pairwise (Disjoint on fun i ↦ range (Nat.pair i)) := by
  constructor
  · intro i
    apply (finite_singleton i).subset
    intro j hj
    by_contra h
    apply hj
    apply hd.finite
    apply finite_empty.subset
    rintro _ ⟨_, he⟩
    exact h (Nat.pair_eq_pair.mp he).1.symm
  intro i j h
  apply disjoint_left.mpr
  rintro _ ⟨k, rfl⟩ ⟨l, he⟩
  exact h (Nat.pair_eq_pair.mp he).1.symm

/-- The almost-everywhere product is tall regardless of the factor. -/
theorem tall_almostColumns (hd : WeakLaw D) : Tall (almostColumns D) := by
  intro S hs
  by_cases he : ∀ i, (Nat.pair i ⁻¹' S).Finite
  · exact ⟨S, Subset.rfl, hs, columns_subset D (fun i ↦ hd.finite (he i))⟩
  obtain ⟨i, hi⟩ := not_forall.mp he
  have hj : Injective (Nat.pair i) := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2
  refine ⟨_, image_preimage_subset _ S, Set.Infinite.image hj.injOn hi,
    (weak_almostColumns hd).lower (image_subset_range _ _) ((whole_columns hd).1 i)⟩

/-- The whole columns obstruct the test on infinite subunions. -/
theorem not_subunions (hd : WeakLaw D) (hn : D ≠ univ) :
    ¬ Subunions (almostColumns D) Set.Infinite := by
  intro h
  obtain ⟨E, he, hm⟩ := h _ (whole_columns hd).1 (whole_columns hd).2
  apply he
  apply Set.Finite.subset hm
  intro i hi ht
  apply hn
  refine eq_univ_of_forall fun S ↦ hd.lower ?_ ht
  exact fun j _ ↦ mem_iUnion₂.mpr ⟨i, hi, mem_range_self j⟩

/-- With the finite-set factor, infinite intersections already fail. -/
theorem not_meets : ¬ MeetsInfinitely (almostColumns fin) := by
  intro h
  have hf : WeakLaw fin := ⟨law_fin.lower, law_fin.union, law_fin.finite⟩
  have hi (i) : Injective (Nat.pair i) := fun _ _ e ↦ (Nat.pair_eq_pair.mp e).2
  obtain ⟨L, hl, he⟩ := h _ fun i ↦
    ⟨(whole_columns hf).1 i, infinite_range_of_injective (hi i)⟩
  apply he
  apply Set.Finite.subset hl
  intro i hi hf
  apply hi
  apply (Set.Finite.image (Nat.pair i) hf).subset
  rintro _ ⟨⟨j, rfl⟩, hj⟩
  exact ⟨j, hj, rfl⟩

/-- In contrast, the dual of a free ultrafilter as factor makes the
ideal nonmeagre. It suffices that the factor has the subunion property. -/
theorem not_meagre (hd : WeakLaw D) (hu : Subunions D Set.Infinite) :
    ¬ IsMeagre (codes (almostColumns D)) := by
  apply (coversBlocks_iff fun _ _ hs h ↦ (weak_almostColumns hd).lower hs h).mp
  intro a ha h
  obtain ⟨E, he, hm⟩ := subunions_columns (B := fun _ ↦ D) (fun _ ↦ hd) (fun _ ↦ hu)
    a (fun n ↦ (weak_columns (fun _ ↦ hd)).finite (ha n).1) h
  exact ⟨_, columns_subset D hm, he.mono fun i hi _ hj ↦ mem_iUnion₂.mpr ⟨i, hi, hj⟩⟩

end TopologyByExample.Alpha.Triple
