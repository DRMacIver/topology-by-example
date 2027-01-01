/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Basic
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Disjoint subunions forced by tail selection

Replace a block of row indices by the union of almost all of each
indicated row. Reserving one original row, split into infinite pieces,
keeps the new rows infinite even for empty blocks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Triple

open Choice

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X} {P : Set ℕ → Prop}

private theorem join_blocks (hs : Rows x s) (hd : Pairwise (Disjoint on s))
    (a : ℕ → Set ℕ) (ha : ∀ n, a n ∈ rowIdeal .cofinite x s)
    (had : Pairwise (Disjoint on a)) :
    ∃ t, Rows x t ∧ Pairwise (Disjoint on t) ∧
      ∀ E ∈ rowIdeal .cofinite x t, (⋃ n ∈ E, a n) ∈ rowIdeal .cofinite x s := by
  choose A hc hm using ha
  obtain ⟨r, hr, hd', he⟩ := (hs.reindex fun _ ↦ 0).split
  let t n := r n ∪ ⋃ i ∈ a n \ {0}, s i ∩ A n
  have loc (n) {z} (hz : z ∈ t n) :
      (z ∈ r n ∧ z ∈ s 0) ∨ ∃ i ∈ a n, i ≠ 0 ∧ z ∈ s i := by
    rcases hz with hz | hz
    · exact .inl ⟨hz, he _ hz⟩
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hz
    exact .inr ⟨i, hi.1, hi.2, hx.1⟩
  refine ⟨t, fun n ↦ ⟨?_, (hr n).2.1.mono subset_union_left, ?_⟩, ?_, ?_⟩
  · apply (countable_iUnion fun i ↦ (hs i).1).mono
    intro z hz
    rcases loc n hz with h | ⟨i, -, -, h⟩
    · exact mem_iUnion.mpr ⟨0, h.2⟩
    exact mem_iUnion.mpr ⟨i, h⟩
  · apply ((hr n).2.2.union (hc n)).subset
    exact union_subset_union Subset.rfl (iUnion₂_subset fun _ _ ↦ inter_subset_right)
  · intro n m h
    apply disjoint_left.mpr
    intro z hn hm
    rcases loc n hn with hn | ⟨i, hi, h0, hzi⟩ <;>
      rcases loc m hm with hm | ⟨j, hj, h1, hzj⟩
    · exact disjoint_left.mp (hd' h) hn.1 hm.1
    · exact disjoint_left.mp (hd h1) hzj hn.2
    · exact disjoint_left.mp (hd h0) hzi hm.2
    have hne : i ≠ j := fun e ↦ disjoint_left.mp (had h) hi (e.symm ▸ hj)
    exact disjoint_left.mp (hd hne) hzi hzj
  rintro E ⟨D, hd, ht⟩
  refine ⟨D ∪ s 0, hd.union (hs 0).2.2, fun i hi ↦ ?_⟩
  obtain ⟨n, hn, hin⟩ := mem_iUnion₂.mp hi
  by_cases h : i = 0
  · subst i
    exact finite_empty.subset fun _ e ↦ e.2 (.inr e.1)
  have h₁ : (s i \ A n).Finite := hm n i hin
  have h₂ : (t n \ D).Finite := ht n hn
  apply (h₁.union h₂).subset
  intro z hz
  by_cases hw : z ∈ A n
  · exact .inr ⟨.inr (mem_iUnion₂.mpr ⟨i, ⟨hin, h⟩, hz.1, hw⟩), fun e ↦ hz.2 (.inl e)⟩
  exact .inl ⟨hz.1, hw⟩

/-- Every successful tail rule forces the corresponding disjoint
subunion test in the cofinite ideal of every disjoint array. -/
theorem subunions (h : StaticTails x P) (hs : Rows x s) (hd : Pairwise (Disjoint on s)) :
    Subunions (rowIdeal .cofinite x s) P := by
  intro a ha had
  obtain ⟨t, ht, htd, he⟩ := join_blocks hs hd a ha had
  obtain ⟨E, hm, hp⟩ := staticTails_iff.mp h _ ht htd
  exact ⟨E, hp, he E hm⟩

/-- Conversely it suffices to test the partition into singletons. -/
theorem staticTails_iff_subunions :
    StaticTails x P ↔ ∀ s, Rows x s → Pairwise (Disjoint on s) →
      Subunions (rowIdeal .cofinite x s) P := by
  refine ⟨fun h _ hs hd ↦ subunions h hs hd, fun h ↦ staticTails_iff.mpr fun s hs hd ↦ ?_⟩
  obtain ⟨E, he, hu⟩ := h s hs hd (fun n ↦ {n})
    (fun n ↦ rowIdeal.finite hs (finite_singleton n))
    (fun _ _ hn ↦ disjoint_singleton.mpr hn)
  exact ⟨E, rowIdeal.lower (fun i hi ↦ mem_iUnion₂.mpr ⟨i, hi, rfl⟩) hu, he⟩

end TopologyByExample.Alpha.Triple
