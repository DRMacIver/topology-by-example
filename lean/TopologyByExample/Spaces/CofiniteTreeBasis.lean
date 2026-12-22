/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteTree

/-!
# A connected regular open basis for trees of filter blocks

Start at a point and its siblings in an open set, then move down
through children in that set. Closure adds only points in blocks meeting the piece.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteTree

variable {F : Filter ℕ}

private inductive Reach (x : Tree F) (U : Set (Tree F)) : Tree F → Prop
  | start : Reach x U x
  | sibling (y : Tree F) (b : Bool) (i j : ℕ) (he : x = child y b i) (hj : child y b j ∈ U) :
      Reach x U (child y b j)
  | down {y : Tree F} (b : Bool) (i : ℕ) (hy : Reach x U y) (hi : child y b i ∈ U) :
      Reach x U (child y b i)

private def piece (x : Tree F) (U : Set (Tree F)) : Set (Tree F) := {z | Reach x U z}

variable {x y : Tree F} {U : Set (Tree F)} {b : Bool} {n : ℕ}

private theorem piece_subset (hx : x ∈ U) : piece x U ⊆ U := by
  intro z hz
  cases hz with
  | start => exact hx
  | sibling _ _ _ _ _ h => exact h
  | down _ _ _ h => exact h

private theorem parent_or {z : Tree F} (h : z ∈ piece x U) :
    ∀ y b n, z = child y b n → y ∈ piece x U ∨ ∃ i, x = child y b i := by
  cases h with
  | start => exact fun _ _ n he ↦ Or.inr ⟨n, he⟩
  | sibling _ _ i _ he _ =>
    intro y b n h
    obtain ⟨rfl, rfl, rfl⟩ := child_inj.mp h
    exact Or.inr ⟨i, he⟩
  | down _ _ hy _ =>
    intro y b n h
    obtain ⟨rfl, rfl, rfl⟩ := child_inj.mp h
    exact Or.inl hy

private theorem open_piece (ho : IsOpen U) (hx : x ∈ U) : IsOpen (piece x U) := by
  rintro y b ⟨z, hz, h⟩
  have he := ho y b ⟨z, hz, piece_subset hx h⟩
  have hh : y ∈ piece x U ∨ ∃ i, x = child y b i := by
    rcases hz with rfl | ⟨i, hi⟩
    · exact Or.inl h
    exact parent_or h y b i hi.symm
  refine he.mono fun n hn ↦ ?_
  rcases hh with hy | ⟨i, hi⟩
  · exact Reach.down b n hy hn
  exact Reach.sibling y b i n hi hn

private def parent (x : Tree F) : Tree F := List.tail x

private def touched (x : Tree F) (U : Set (Tree F)) (y : Tree F) (b : Bool) : Prop :=
  y ∈ piece x U ∨ ∃ i, x = child y b i

private def envelope (x : Tree F) (U : Set (Tree F)) : Set (Tree F) :=
  insert (parent x) (piece x U ∪ {z | ∃ y b n, z = child y b n ∧ touched x U y b})

private theorem block_subset (h : touched x U y b) : block y b ⊆ envelope x U := by
  rintro z (rfl | ⟨n, rfl⟩)
  · rcases h with hy | ⟨i, rfl⟩
    · exact Or.inr (Or.inl hy)
    exact Or.inl rfl
  exact Or.inr (Or.inr ⟨_, _, _, rfl, h⟩)

private theorem touched_of_child (hne : child y b n ≠ parent x)
    (h : child y b n ∈ envelope x U) : touched x U y b := by
  rcases h.resolve_left hne with hp | ⟨z, c, i, he, ht⟩
  · exact parent_or hp y b n rfl
  obtain ⟨rfl, rfl, rfl⟩ := child_inj.mp he
  exact ht

section

variable [Fact (F ≤ atTop)]

private theorem closure_piece (x : Tree F) (U : Set (Tree F)) :
    closure (piece x U) ⊆ envelope x U := by
  refine closure_minimal (fun _ h ↦ Or.inr (Or.inl h)) (isOpen_compl_iff.mp ?_)
  rintro y b ⟨z, hz, h⟩
  exact (eventually_ne y b (parent x)).mono fun _ hn hc ↦
    h (block_subset (touched_of_child hn hc) hz)

variable [F.NeBot]

private theorem regular_piece (ho : IsOpen U) (hx : x ∈ U) : IsRegularOpen (piece x U) := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (open_piece ho hx))
  intro y hy
  have ht (b : Bool) : touched x U y b := by
    have hi : IsOpen (interior (closure (piece x U))) := isOpen_interior
    obtain ⟨n, hn, he⟩ := ((hi y b ⟨y, self_mem_block y b, hy⟩).and
      (eventually_ne y b (parent x))).exists
    exact touched_of_child he (closure_piece x U (interior_subset hn))
  rcases ht false with h | ⟨i, hi⟩
  · exact h
  rcases ht true with h | ⟨j, hj⟩
  · exact h
  cases (child_inj.mp (hi.symm.trans hj)).2.1

instance : SemiregularSpace (Tree F) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  exact fun x U hx ho ↦ ⟨_, regular_piece ho hx, Reach.start, piece_subset hx⟩

end

variable [F.NeBot]

private theorem piece_side {A B : Set (Tree F)} (ho : IsOpen (piece x U))
    (ha : IsOpen A) (hb : IsOpen B) (hc : piece x U ⊆ A ∪ B)
    (hd : ¬ (piece x U ∩ (A ∩ B)).Nonempty) (hx : x ∈ A) : piece x U ⊆ A := by
  have step (y : Tree F) (b : Bool) {u v : Tree F} (hu : u ∈ block y b) (hv : v ∈ block y b)
      (hua : u ∈ A) (hvp : v ∈ piece x U) : v ∈ A := by
    refine (hc hvp).resolve_right fun hvb ↦ ?_
    obtain ⟨i, hi⟩ := ((ho y b ⟨v, hv, hvp⟩).and
      ((ha y b ⟨u, hu, hua⟩).and (hb y b ⟨v, hv, hvb⟩))).exists
    exact hd ⟨child y b i, hi⟩
  intro z hz
  change Reach x U z at hz
  induction hz with
  | start => exact hx
  | sibling y b i j he hj =>
    exact step y b (he ▸ child_mem_block y b i : x ∈ block y b) (child_mem_block y b j)
      hx (Reach.sibling y b i j he hj)
  | down b i hy hi ih =>
    exact step _ b (self_mem_block _ b) (child_mem_block _ b i) ih (Reach.down b i hy hi)

private theorem piece_preconnected (ho : IsOpen U) (hx : x ∈ U) :
    IsPreconnected (piece x U) := by
  rintro A B ha hb hc ⟨u, hu, hua⟩ ⟨v, hv, hvb⟩
  by_contra hd
  rcases hc (show x ∈ piece x U from Reach.start) with hxA | hxB
  · exact hd ⟨v, hv, piece_side (open_piece ho hx) ha hb hc hd hxA hv, hvb⟩
  have hsub := piece_side (open_piece ho hx) hb ha (by rwa [union_comm])
    (by rwa [inter_comm B A]) hxB
  exact hd ⟨u, hu, hua, hsub hu⟩

instance : LocallyConnectedSpace (Tree F) := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hu ↦ ?_
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  exact ⟨_, (open_piece ho hx).mem_nhds Reach.start, piece_preconnected ho hx,
    (piece_subset hx).trans hv⟩

instance : PreconnectedSpace (Tree F) := by
  have he : piece (F := F) [] univ = univ := by
    apply eq_univ_of_forall
    intro z
    change List (Bool × ℕ) at z
    induction z with
    | nil => exact Reach.start
    | cons a z ih => exact Reach.down a.1 a.2 ih trivial
  exact ⟨he ▸ piece_preconnected isOpen_univ (mem_univ ([] : Tree F))⟩

end TopologyByExample.CofiniteTree
