/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairedFans
import all TopologyByExample.Spaces.PairedFans
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.Networks

/-!
# Compact subspaces of fans with paired vertices

If the second vertex of a block is missing, a compact set uses only
finitely many rows in the block. A countable collection of neighbourhoods
relative to compact sets then supplies a k-network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.PairedFans

open Space

theorem finiteRank : FiniteCantorBendixsonRankSpace Space := by
  let D := cbDerivedSet (univ : Set Space)
  have hleaf (n i j : ℕ) : leaf n i j ∉ D := by
    intro hx
    obtain ⟨y, hy, -, hn⟩ := mem_closure_iff.mp hx.2 _ (open_leaf n i j) rfl
    exact hn hy
  have hvertex (n : ℕ) {x : Space} (hx : x ∈ cbDerivedSet D)
      (hx' : x ∈ box n 0) (z : Space) (h : z ≠ x) (hz' : z = first n ∨ z = second n) : False := by
    have ho := (open_box n 0).sdiff (isClosed_singleton (x := z))
    obtain ⟨y, ⟨hy, hyz⟩, hyd, hne⟩ :=
      mem_closure_iff.mp hx.2 _ ho ⟨hx', Ne.symm h⟩
    have haux (u : Space) (hu : u ∈ box n 0) (hd : u ∈ D) :
        u = first n ∨ u = second n := by
      cases u with
      | apex => exact False.elim hu
      | first m => exact .inl (congrArg first hu)
      | second m => exact .inr (congrArg second hu)
      | leaf _ _ _ => exact (hleaf _ _ _ hd).elim
    have hxv := haux x hx' hx.1
    have hyv := haux y hy hyd
    simp only [mem_singleton_iff] at hyz hne
    grind
  have h2 (x : Space) (hx : x ∈ cbDerivedSet D) : x = apex := by
    cases x with
    | apex => rfl
    | first n => exact (hvertex n hx rfl (second n) (by simp) (.inr rfl)).elim
    | second n => exact (hvertex n hx rfl (first n) (by simp) (.inl rfl)).elim
    | leaf _ _ _ => exact (hleaf _ _ _ hx.1).elim
  refine ⟨3, eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  change x ∈ cbDerivedSet (cbDerivedSet D) at hx
  obtain ⟨y, -, hy, hn⟩ := mem_closure_iff.mp hx.2 _ isOpen_univ trivial
  exact hn ((h2 y hy).trans (h2 x hx.1).symm)

private theorem finite_rows {K : Set Space} (hk : IsCompact K) {n : ℕ} (hn : second n ∉ K) :
    ∃ r : ℕ, ∀ i j, leaf n i j ∈ K → i < r := by
  have h (i : ℕ) : ∃ j, (∃ l, leaf n i l ∈ K) → leaf n i j ∈ K := by
    by_cases he : ∃ l, leaf n i l ∈ K
    · exact ⟨he.choose, fun _ ↦ he.choose_spec⟩
    · exact ⟨0, fun h ↦ (he h).elim⟩
  choose d hd using h
  obtain ⟨r, hr⟩ := avoid_tail hk hn d
  exact ⟨r, fun i j hj ↦ lt_of_not_ge fun hi ↦ hr (hd i ⟨j, hj⟩) rfl hi rfl⟩

private inductive Code
  | point (x : Space)
  | tip (k : ℕ)
  | pair (n k : ℕ)
  | single (n k : ℕ)
  | rows (n r k : ℕ)
  deriving Countable

private def piece : Code → Set Space
  | .point x => {x}
  | .tip k => tail k
  | .pair n k => box n k
  | .single n k => box n k \ {first n}
  | .rows n r k => insert (first n) {x | ∃ i < r, ∃ j ≥ k, x = leaf n i j}

private theorem refine_rows {K U : Set Space} (hk : IsCompact K)
    (hu : IsOpen U) (hs : K ⊆ U) (n : ℕ) (ha : first n ∈ K) (hb : second n ∉ U) :
    ∃ t W, IsOpen W ∧ first n ∈ W ∧ W ∩ K ⊆ piece t ∧ piece t ⊆ U := by
  obtain ⟨r, hr⟩ := finite_rows hk (fun h ↦ hb (hs h))
  choose f hf using hu.2.1 n (hs ha)
  let k := (Finset.range r).sup f
  let l := max r k
  refine ⟨.rows n r k, box n l, open_box _ _, rfl, ?_, ?_⟩
  · rintro x ⟨hx, hx'⟩
    cases x with
    | apex => exact False.elim hx
    | first _ => exact .inl (congrArg first hx)
    | second m =>
      obtain rfl : m = n := hx
      exact (hb (hs hx')).elim
    | leaf m i j =>
      obtain ⟨rfl, h⟩ := hx
      have hi := hr i j hx'
      have hj := (le_max_iff.mp h).resolve_left (fun h' ↦ hi.not_ge ((le_max_left _ _).trans h'))
      exact .inr ⟨i, hi, j, (le_max_right _ _).trans hj, rfl⟩
  · rintro x (rfl | ⟨i, hi, j, hj, rfl⟩)
    · exact hs ha
    exact hf i j ((Finset.le_sup (f := f) (Finset.mem_range.mpr hi)).trans hj)

private theorem refine_piece {K U : Set Space} (hk : IsCompact K) (hu : IsOpen U) (hs : K ⊆ U)
    (x : Space) (hx : x ∈ K) :
    ∃ t W, IsOpen W ∧ x ∈ W ∧ W ∩ K ⊆ piece t ∧ piece t ⊆ U := by
  have hbox (n : ℕ) (hn : second n ∈ U) : ∃ k, box n k ⊆ insert (first n) U := by
    obtain ⟨k, hk⟩ := hu.2.2 n hn
    refine ⟨k, fun x hx ↦ ?_⟩
    cases x with
    | apex => exact False.elim hx
    | first _ => exact .inl (congrArg first hx)
    | second m =>
      obtain rfl : m = n := hx
      exact .inr hn
    | leaf m i j =>
      obtain ⟨rfl, h⟩ := hx
      exact .inr (hk i j h)
  cases x with
  | apex =>
    obtain ⟨k, hk⟩ := hu.1 (hs hx)
    exact ⟨.tip k, tail k, open_tail _, trivial, inter_subset_left, hk⟩
  | first n =>
    by_cases h : second n ∈ U
    · obtain ⟨k, hk⟩ := hbox n h
      exact ⟨.pair n k, box n k, open_box _ _, rfl, inter_subset_left,
        hk.trans (insert_subset (hs hx) Subset.rfl)⟩
    exact refine_rows hk hu hs n hx h
  | second n =>
    obtain ⟨k, hk⟩ := hbox n (hs hx)
    refine ⟨.single n k, _, (open_box n k).sdiff (isClosed_singleton (x := first n)),
      ⟨rfl, by simp⟩, inter_subset_left, ?_⟩
    exact fun y hy ↦ (hk hy.1).resolve_left hy.2
  | leaf n i j =>
    exact ⟨.point _, _, open_leaf n i j, rfl, inter_subset_left, singleton_subset_iff.mpr (hs hx)⟩

theorem countableKNetwork : CountableKNetwork Space := by
  refine ⟨range piece, countable_range _, fun K hk U hu hs ↦ ?_⟩
  choose t W ho hx hw ht using fun x : K ↦ refine_piece hk hu hs x.val x.property
  obtain ⟨s, hcov⟩ := hk.elim_finite_subcover W ho
    (fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx ⟨x, h⟩⟩)
  refine ⟨(piece ∘ t) '' (s : Set K), ?_, s.finite_toSet.image _, ?_, ?_⟩
  · rintro _ ⟨x, _, rfl⟩
    exact mem_range_self _
  · intro x h
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov h)
    exact mem_sUnion.mpr ⟨_, ⟨y, hy, rfl⟩, hw y ⟨hxy, h⟩⟩
  · refine sUnion_subset fun S h ↦ ?_
    obtain ⟨x, _, rfl⟩ := h
    exact ht x

end TopologyByExample.PairedFans
