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
# Why infinite intersections force a mixed test

Read the rows of the original array as labels. A new row can be
concentrated on a single label or consist of one representative from
each label in an infinite member of the hit ideal. A single answer to
all the new rows yields simultaneous constraints on two ideals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Triple

open Timing

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X} {P : Set ℕ → Prop}

private theorem representative (hs : Rows x s) (hd : Pairwise (Disjoint on s))
    (g : ℕ) (b : Set ℕ) (hb : b ∈ rowIdeal .hit x s) :
    ∃ t : Set X, (t.Countable ∧ t.Infinite ∧ Converges x t) ∧
      ∀ A, (t ∩ A).Infinite →
        (b.Finite ∧ (s g ∩ A).Infinite) ∨ (b ∩ {i | (s i ∩ A).Nonempty}).Infinite := by
  by_cases hf : b.Finite
  · exact ⟨s g, hs g, fun _ h ↦ .inl ⟨hf, h⟩⟩
  obtain ⟨D, hc, ht⟩ := hb
  choose u hu using fun i : b ↦ show (s i ∩ D).Nonempty from ht i i.property
  have hinj : Injective u := by
    intro i j he
    exact Subtype.ext (by_contra fun h ↦ disjoint_left.mp (hd h) (hu i).1
      (he.symm ▸ (hu j).1))
  have : Infinite b := Set.infinite_coe_iff.mpr hf
  refine ⟨range u, ⟨countable_range _, infinite_range_of_injective hinj,
    hc.subset (range_subset_iff.mpr fun i ↦ (hu i).2)⟩, fun A ha ↦ .inr ?_⟩
  intro hn
  apply ha
  apply ((hn.preimage Subtype.val_injective.injOn).image u).subset
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact ⟨i, ⟨i.property, u i, (hu i).1, hi⟩, rfl⟩

/-- Every successful infinite-intersection rule forces the mixed
test in the two weaker ideals of each disjoint array. -/
theorem mixed (h : InfiniteHits x P) (hs : Rows x s) (hd : Pairwise (Disjoint on s)) :
    Mixed (rowIdeal .infinite x s) (rowIdeal .hit x s) P := by
  intro g b hb
  choose t ht he using fun n ↦ representative hs hd (g n) (b n) (hb n)
  obtain ⟨E, ⟨A, ha, hm⟩, hp⟩ := h t ht
  exact ⟨{i | (s i ∩ A).Infinite}, ⟨A, ha, fun _ h ↦ h⟩,
    {i | (s i ∩ A).Nonempty}, ⟨A, ha, fun _ h ↦ h⟩, E, hp,
    fun n hn ↦ he n A (hm n hn)⟩

variable {H T : Set (Set ℕ)}

/-- For an arbitrary infinite set of successful rows the mixed test
separates into tallness of H and a thinning property of T. -/
theorem mixed_infinite (hh : WeakLaw H) (ht : WeakLaw T) :
    Mixed H T Set.Infinite ↔ Tall H ∧ MeetsInfinitely T := by
  constructor
  · intro h
    constructor
    · intro S hs
      let e := hs.natEmbedding S
      let g (n : ℕ) := (e n).val
      obtain ⟨M, hm, L, -, E, he, hw⟩ := h g (fun _ ↦ ∅) fun _ ↦ ht.finite finite_empty
      refine ⟨g '' E, image_subset_iff.mpr fun i _ ↦ (e i).property,
        he.image (Subtype.val_injective.comp e.injective).injOn, hh.lower ?_ hm⟩
      rintro _ ⟨i, hi, rfl⟩
      exact ((hw i hi).resolve_right fun h ↦ h (finite_empty.inter_of_left _)).2
    intro b hb
    obtain ⟨M, -, L, hl, E, he, hw⟩ := h (fun _ ↦ 0) b fun i ↦ (hb i).1
    exact ⟨L, hl, he.mono fun i hi ↦ (hw i hi).resolve_left fun h ↦ (hb i).2 h.1⟩
  rintro ⟨hH, hT⟩ g b hb
  by_cases h : {i | (b i).Infinite}.Infinite
  · let e := h.natEmbedding _
    let f (n : ℕ) := (e n).val
    have hi : Injective f := Subtype.val_injective.comp e.injective
    obtain ⟨L, hl, he⟩ := hT (b ∘ f) fun i ↦ ⟨hb _, (e i).property⟩
    refine ⟨∅, hh.finite finite_empty, L, hl, _, he.image hi.injOn, ?_⟩
    rintro _ ⟨i, hi, rfl⟩
    exact .inr hi
  obtain ⟨E, he, hg⟩ := hh.thin hH g
  exact ⟨_, hg, ∅, ht.finite finite_empty, _, he.sdiff (not_infinite.mp h),
    fun i hi ↦ .inl ⟨not_infinite.mp hi.2, mem_image_of_mem g hi.1⟩⟩

end TopologyByExample.Alpha.Triple
