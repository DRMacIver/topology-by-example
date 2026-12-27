/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointTags
public import TopologyByExample.Spaces.IdealPointMissing

/-!
# Rows of tagged well-founded trees

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

/-- Each entry contains a finite tag segment and all the finite descents
of one countable well-order in its own copy of the grid. -/
structure Panel where
  /-- Tags distinguishing the rows. -/
  T : Tags
  /-- The grid on which to code nodes. -/
  G : Grid
  /-- A label for each entry. -/
  x : OmegaOne → ℕ → Index
  /-- Exactly the prescribed children. -/
  children : ∀ a n, supp (x a n).val = T.segment a n ∪ G.dataSet a n

theorem panel : Nonempty Panel := by
  obtain ⟨T⟩ := tags
  obtain ⟨G⟩ := grid
  have h (a : OmegaOne) (n : ℕ) :
      ∃ y : Index, supp y.val = T.segment a n ∪ G.dataSet a n := by
    let S := T.segment a n ∪ G.dataSet a n
    have hc : S.Countable := (T.finite_segment a n).countable.union (G.data_countable a n)
    obtain ⟨r, hr⟩ := OmegaOne.bddAbove_of_countable (hc.image rank)
    have hd : ∀ d ∈ S, rank d < succ r ∧ RankedIdeal.Valid d := by
      intro d hd
      refine ⟨(hr (mem_image_of_mem _ hd)).trans_lt (lt_succ r), ?_⟩
      rcases hd with ⟨i, -, rfl⟩ | ⟨f, k, -, rfl⟩
      · exact (T.tag _).property
      exact (G.node _ _ _).property
    obtain ⟨y, _, he⟩ := admit_at hc hd
      fun b _ ↦ sparse_union (T.finite_segment a n) (G.sparse a n b)
    exact ⟨y, he⟩
  choose x hx using h
  exact ⟨T, G, x, hx⟩

namespace Panel

variable (P : Panel)

theorem row_eq {a b n m} (h : P.x a n = P.x b m) : a = b := by
  have ht : (P.T.tag (a, 0)).val ∈ supp (P.x a n).val := by
    rw [P.children]
    exact Or.inl ⟨0, mem_Iic.mpr (Nat.zero_le _), rfl⟩
  rw [h, P.children] at ht
  obtain ⟨i, _, hi⟩ := ht.resolve_right (P.T.outside P.G _ _ _)
  exact congrArg Prod.fst (P.T.inj (Subtype.ext hi.symm))

/-- Each row can be omitted by a neighbourhood of the ideal point. -/
theorem small_row (a) : family.Small (range (P.x a)) := by
  refine small_of_sparse (countable_range _) fun b ↦ ?_
  obtain ⟨i, hi⟩ := P.T.missing a b
  refine sparse_test hi (((finite_Iio i).image fun n ↦ (P.x a n).val).subset ?_)
  rintro _ ⟨⟨_, ⟨n, rfl⟩, rfl⟩, hn⟩
  refine ⟨n, mem_Iio.mpr (lt_of_not_ge fun h ↦ hn ?_), rfl⟩
  rw [P.children]
  exact Or.inl ⟨i, h, rfl⟩

end Panel

end Ranked.Tree

end TopologyByExample.IdealPoint
