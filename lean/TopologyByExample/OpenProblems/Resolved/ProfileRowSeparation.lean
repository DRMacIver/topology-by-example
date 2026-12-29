/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileRowSupports
import Mathlib.Tactic

/-!
# Simultaneous separation of countably many columns

A pseudointersection reduces pairwise conflicts to finitely many rows.
We may then trim each column at finitely many rows to make all its
intervals disjoint from those of earlier columns. This also separates
averages with disjoint countable supports.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MarkerRows

open FilterSpace QagtPartQ1

private theorem pseudo (i : Column) {K : Type} [Countable K] [Nonempty K]
    (A : K → Set ℕ) (hA : ∀ k, A k ∈ i.p) :
    ∃ T ∈ i.p, Spaced i.h T ∧ ∀ k, (T \ A k).Finite := by
  obtain ⟨e, he⟩ := exists_surjective_nat K
  obtain ⟨S, hs, hd⟩ := i.pseudo (A ∘ e) fun n ↦ hA _
  obtain ⟨U, hu, ht⟩ := i.thin
  refine ⟨S ∩ U, inter_mem hs hu, fun n hn m hm ↦ ht n hn.2 m hm.2, fun k ↦ ?_⟩
  obtain ⟨n, rfl⟩ := he k
  exact (hd n).subset (fun _ h ↦ ⟨h.1.1, h.2⟩)

private theorem conflicts {i j : Column} {A B S T : Set ℕ}
    (hab : ∀ n ∈ A, ∀ m ∈ B, i.h n < m ∨ j.h m < n)
    (hs : (S \ A).Finite) (ht : (T \ B).Finite) :
    {n ∈ S | ∃ m ∈ T, ¬(i.h n < m ∨ j.h m < n)}.Finite := by
  apply (hs.union (ht.biUnion fun m _ ↦ finite_Iic (j.h m))).subset
  rintro n ⟨hn, m, hm, he⟩
  by_cases h : n ∈ A
  · exact .inr (mem_iUnion₂.mpr ⟨m, ⟨hm, fun h' ↦ he (hab _ h _ h')⟩,
      le_of_not_gt fun h' ↦ he (.inr h')⟩)
  exact .inl ⟨hn, h⟩

private theorem shrink (F : Family) {E : Set Column} (hc : E.Countable) (hs : E ⊆ F.F) :
    ∃ T : E → Set ℕ, (∀ i, T i ∈ i.val.p ∧ Spaced i.val.h (T i)) ∧
      ∀ i j, i ≠ j → {n ∈ T i | ∃ m ∈ T j, ¬(i.val.h n < m ∨ j.val.h m < n)}.Finite := by
  have := hc.to_subtype
  have pair (i j : E) : ∃ A ∈ i.val.p, ∃ B ∈ j.val.p,
      i ≠ j → ∀ n ∈ A, ∀ m ∈ B, i.val.h n < m ∨ j.val.h m < n := by
    rcases F.apart _ (hs i.property) _ (hs j.property) with he | ⟨A, ha, B, hb, ht⟩
    · exact ⟨_, univ_mem, _, univ_mem, fun h ↦ (h (Subtype.ext he)).elim⟩
    exact ⟨A, ha, B, hb, fun _ ↦ ht⟩
  choose A ha B hb ht using pair
  have aux (i : E) : ∃ T ∈ i.val.p, Spaced i.val.h T ∧ ∀ j,
      (T \ (A i j ∩ B j i)).Finite := by
    have : Nonempty E := ⟨i⟩
    exact pseudo i.val (fun j ↦ A i j ∩ B j i) fun j ↦ inter_mem (ha i j) (hb j i)
  choose T hT hd hi using aux
  refine ⟨T, fun i ↦ ⟨hT i, hd i⟩, fun i j hij ↦ conflicts (ht i j hij) ?_ ?_⟩
  · exact (hi i j).subset (fun _ h ↦ ⟨h.1, fun h' ↦ h.2 h'.1⟩)
  exact (hi j i).subset (fun _ h ↦ ⟨h.1, fun h' ↦ h.2 h'.2⟩)

/-- Countably many columns have simultaneously disjoint interval supports. -/
public theorem Family.disjointize (F : Family) {E : Set Column}
    (hc : E.Countable) (hs : E ⊆ F.F) :
    ∃ D : Column → Set ℕ, (∀ i ∈ E, D i ∈ i.p) ∧
      ∀ i ∈ E, ∀ j ∈ E, ∀ n ∈ D i, ∀ m ∈ D j,
        (i = j ∧ n = m) ∨ i.h n < m ∨ j.h m < n := by
  classical
  have := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat E
  obtain ⟨T, ht, hf⟩ := shrink F hc hs
  let bad (i j : E) := {n ∈ T i | ∃ m ∈ T j, ¬(i.val.h n < m ∨ j.val.h m < n)}
  let U (i : E) := T i \ ⋃ j ∈ e ⁻¹' Iio (e i), bad i j
  have hu (i) : U i ∈ i.val.p := by
    have h : (⋃ j ∈ e ⁻¹' Iio (e i), bad i j).Finite :=
      ((finite_Iio _).preimage he.injOn).biUnion fun j h ↦
        hf i j fun he' ↦ (show e j < e i from h).ne (congrArg e he'.symm)
    exact inter_mem (ht i).1 (i.val.free h.compl_mem_cofinite)
  have sep {i j} (h : e j < e i) {n m} (hn : n ∈ U i) (hm : m ∈ U j) :
      i.val.h n < m ∨ j.val.h m < n := by
    by_contra h'
    exact hn.2 (mem_iUnion₂.mpr ⟨j, h, hn.1, m, hm.1, h'⟩)
  refine ⟨fun i ↦ if h : i ∈ E then U ⟨i, h⟩ else ∅, ?_, ?_⟩
  · intro i hi
    simpa only [dite_eq_left hi] using hu ⟨i, hi⟩
  intro i hi j hj n hn m hm
  simp only [dite_eq_left hi, dite_eq_left hj] at hn hm
  rcases lt_trichotomy (e ⟨i, hi⟩) (e ⟨j, hj⟩) with h | h | h
  · exact .inr (sep h hm hn).symm
  · obtain rfl : i = j := congrArg Subtype.val (he h)
    rcases lt_trichotomy n m with h' | h' | h'
    · exact .inr (.inl ((ht ⟨i, hi⟩).2 n hn.1 m hm.1 h'))
    · exact .inl ⟨rfl, h'⟩
    exact .inr (.inr ((ht ⟨i, hi⟩).2 m hm.1 n hn.1 h'))
  exact .inr (sep h hn hm)

/-- Equal ultrafilter averages concentrate on the same countable supports. -/
public theorem Family.transfer (F : Family) {X Y : Type} (f : X → Column) (g : Y → Column)
    {p : X → Ultrafilter ℕ} {u : Ultrafilter X} {v : Ultrafilter Y}
    {A : Set X} {B : Set Y} (ha : A ∈ u) (hb : B ∈ v) (hc : A.Countable) (hd : B.Countable)
    (hf : ∀ i ∈ A, f i ∈ F.F ∧ (f i).p = p i) (hg : ∀ j ∈ B, g j ∈ F.F)
    (he : u.bind p = v.bind fun j ↦ (g j).p) : {j | g j ∈ f '' A} ∈ v := by
  obtain ⟨D, hm, hs⟩ := F.disjointize ((hc.image f).union (hd.image g)) (by
    rintro _ (⟨i, hi, rfl⟩ | ⟨j, hj, rfl⟩)
    · exact (hf i hi).1
    exact hg j hj)
  let C := ⋃ i ∈ A, D (f i)
  have hu : C ∈ u.bind p := by
    change {i | C ∈ p i} ∈ u
    refine mem_of_superset ha fun i hi ↦ ?_
    change C ∈ p i
    rw [← (hf i hi).2]
    exact mem_of_superset (hm (f i) (.inl ⟨i, hi, rfl⟩)) (subset_iUnion₂_of_subset i hi .rfl)
  rw [he] at hu
  change {j | C ∈ (g j).p} ∈ v at hu
  refine mem_of_superset (inter_mem hb hu) fun j hj ↦ ?_
  have hj' : g j ∈ f '' A ∪ g '' B := .inr ⟨j, hj.1, rfl⟩
  obtain ⟨n, hn, hn'⟩ := Ultrafilter.nonempty_of_mem
    (inter_mem (show C ∈ (g j).p from hj.2) (hm _ hj'))
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp hn
  have hx := hs _ (.inl ⟨i, hi, rfl⟩) _ hj' n h n hn'
  exact ⟨i, hi, (hx.resolve_right (not_or.mpr
    ⟨((f i).high n).not_gt, ((g j).high n).not_gt⟩)).1⟩

end TopologyByExample.OpenProblems.Resolved.MarkerRows
