/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Diagonal
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Infinite intersections in a countable product of ideals

A fixed column with infinitely many infinite requests is enough.
Otherwise at stage n a new request can be chosen whose first n
sections are finite. Delete them so that only finitely many requests
contribute to each column.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Triple

variable {B H T : ℕ → Set (Set ℕ)}

private theorem single_column (ht : ∀ i, WeakLaw (T i))
    (hw : ∀ i, MeetsInfinitely (T i)) (b : ℕ → Set ℕ)
    (hb : ∀ n, b n ∈ columns T) (i : ℕ)
    (hi : {n | (Nat.pair i ⁻¹' b n).Infinite}.Infinite) :
    ∃ L ∈ columns T, {n | (b n ∩ L).Infinite}.Infinite := by
  let e := hi.natEmbedding _
  let g (n : ℕ) := (e n).val
  have hg : Injective g := Subtype.val_injective.comp e.injective
  obtain ⟨M, hm, he⟩ := hw i (fun n ↦ Nat.pair i ⁻¹' b (g n))
    fun n ↦ ⟨hb _ _, (e n).property⟩
  refine ⟨_, (column_iff ht i M).mpr hm, (he.image hg.injOn).mono ?_⟩
  rintro _ ⟨n, hn, rfl⟩
  have hj : Injective (Nat.pair i) := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2
  apply ((show (Nat.pair i ⁻¹' b (g n) ∩ M).Infinite from hn).image hj.injOn).mono
  rintro _ ⟨j, h, rfl⟩
  exact ⟨h.1, mem_image_of_mem _ h.2⟩

/-- Countable products preserve the infinite-meeting condition for α₃. -/
theorem meets_columns (ht : ∀ i, WeakLaw (T i)) (hw : ∀ i, MeetsInfinitely (T i)) :
    MeetsInfinitely (columns T) := by
  intro b hb
  let S (i : ℕ) := {n | (Nat.pair i ⁻¹' b n).Infinite}
  by_cases hf : ∀ i, (S i).Finite
  · let E (n : ℕ) := ⋃ i ∈ Iio n, S i
    have he (n) : (E n).Finite := (finite_Iio n).biUnion fun i _ ↦ hf i
    obtain ⟨u, hu, hm⟩ := choose_distinct (fun n ↦ (E n)ᶜ) fun n ↦ (he n).infinite_compl
    let V (n : ℕ) := ⋃ i ∈ Iio n, Nat.pair i '' (Nat.pair i ⁻¹' b (u n))
    have hv (n) : (V n).Finite := by
      apply (finite_Iio n).biUnion
      intro i hi
      apply Set.Finite.image
      exact not_infinite.mp fun h ↦ hm n (mem_iUnion₂.mpr ⟨i, hi, h⟩)
    let L := ⋃ n, b (u n) \ V n
    refine ⟨L, fun i ↦ ?_, (infinite_range_of_injective hu).mono ?_⟩
    · apply (ht i).lower _ ((ht i).biUnion (finite_Iic i)
        (a := fun n ↦ Nat.pair i ⁻¹' b (u n)) fun n ↦ (hb _).1 i)
      intro j hj
      obtain ⟨n, hn, h⟩ := mem_iUnion.mp hj
      have hle : n ≤ i := le_of_not_gt fun he ↦
        h (mem_iUnion₂.mpr ⟨i, he, j, hn, rfl⟩)
      exact mem_iUnion₂.mpr ⟨n, hle, hn⟩
    rintro _ ⟨n, rfl⟩
    change (b (u n) ∩ L).Infinite
    apply ((hb (u n)).2.sdiff (hv n)).mono
    exact fun _ h ↦ ⟨h.1, mem_iUnion.mpr ⟨n, h⟩⟩
  obtain ⟨i, hi⟩ := not_forall.mp hf
  exact single_column ht hw b (fun n ↦ (hb n).1) i hi

/-- For every α-property, a countable product of compatible triples
is still compatible. -/
theorem supports_columns (hc : ∀ i, Nested (B i) (H i) (T i)) (k : Kind)
    (hs : ∀ i, Supports (B i) (H i) (T i) k) :
    Supports (columns B) (columns H) (columns T) k := by
  cases k with
  | one => exact full_columns hs
  | half =>
    exact ⟨full_columns (fun i ↦ (hs i).1),
      subunions_columns (fun i ↦ (hc i).cofinite) fun i ↦ (hs i).2⟩
  | two => exact full_columns hs
  | three =>
    exact ⟨tall_columns (fun i ↦ (hc i).infinite) (fun i ↦ (hs i).1),
      meets_columns (fun i ↦ (hc i).hit) fun i ↦ (hs i).2⟩
  | four => exact tall_columns (fun i ↦ (hc i).hit) hs

end TopologyByExample.Alpha.Triple
