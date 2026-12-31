/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EventualCovers
public import TopologyByExample.Theorems.MillerProductPrinciples
import TopologyByExample.Theorems.MillerReznichenko
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Eventual selections from compact covers under reaping and grouping

In a space of subsets, let the proper subsets be isolated and use the families of
open supersets of compact sets as a base at the whole space. Strong fan tightness
there follows from k-Rothberger selection. The Miller implication from strong fan
tightness to the Reznichenko property then gives groupings for compact covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.CoverGames

open SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

namespace CompactGroups

private def supersets (K : Set X) : Set (Set X) := {U | IsOpen U ∧ K ⊆ U}

@[instance_reducible]
private def testTopology (X : Type*) [TopologicalSpace X] : TopologicalSpace (Set X) where
  IsOpen U := univ ∈ U → ∃ K : Set X, IsCompact K ∧ supersets K ⊆ U
  isOpen_univ := fun _ ↦ ⟨∅, isCompact_empty, subset_univ _⟩
  isOpen_inter U V hu hv h := by
    obtain ⟨K, hk, hu⟩ := hu h.1
    obtain ⟨L, hl, hv⟩ := hv h.2
    refine ⟨K ∪ L, hk.union hl, fun W hw ↦ ?_⟩
    exact ⟨hu ⟨hw.1, subset_union_left.trans hw.2⟩,
      hv ⟨hw.1, subset_union_right.trans hw.2⟩⟩
  isOpen_sUnion S hs h := by
    obtain ⟨U, hu, hU⟩ := mem_sUnion.mp h
    obtain ⟨K, hk, hsub⟩ := hs _ hu hU
    exact ⟨K, hk, hsub.trans (subset_sUnion_of_mem hu)⟩

attribute [local instance] testTopology

private theorem open_supersets {K : Set X} (hk : IsCompact K) : IsOpen (supersets K) :=
  fun _ ↦ ⟨K, hk, Subset.rfl⟩

private theorem test_t1 : T1Space (Set X) where
  t1 W := isOpen_compl_iff.mp fun h ↦ by
    obtain ⟨x, hx⟩ := nonempty_compl.mpr fun he : W = univ ↦ h he.symm
    exact ⟨{x}, isCompact_singleton, fun V hv he ↦ hx (he ▸ hv.2 (mem_singleton _))⟩

private theorem select_one (h : Wins .compact .one .sequence X)
    (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .compact (U n)) :
    ∃ W : ℕ → Set X, (∀ n, W n ∈ U n) ∧ Covers .compact (range W) := by
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hr, hc⟩ := hw U hu
  choose W he using fun n ↦ (hr n).2
  refine ⟨W, fun n ↦ (hr n).1 (by rw [he n]; exact mem_singleton _), ?_⟩
  intro K hk
  obtain ⟨V, hv, hV⟩ := hc K hk
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  rw [he n] at hn
  exact ⟨V, ⟨n, (mem_singleton_iff.mp hn).symm⟩, hV⟩

private theorem closure_of_cover {U : Set (Set X)} (hc : Covers .compact U)
    (ho : ∀ W ∈ U, IsOpen W) :
    univ ∈ closure U := by
  refine mem_closure_iff.mpr fun V hv h ↦ ?_
  obtain ⟨K, hk, hs⟩ := hv h
  obtain ⟨W, hw, hW⟩ := hc K hk
  exact ⟨W, hs ⟨ho W hw, hW⟩, hw⟩

private theorem strong (h : Wins .compact .one .sequence X) : FanTightness .one (Set X) := by
  classical
  refine ⟨fun x S hs ↦ ?_⟩
  have hn (n : ℕ) : (S n).Nonempty := by
    obtain ⟨W, -, hw⟩ := mem_closure_iff.mp (hs n) _ isOpen_univ (mem_univ x)
    exact ⟨W, hw⟩
  by_cases hx : ∃ n, x ∈ S n
  · obtain ⟨n, hx⟩ := hx
    choose f hf using hn
    let g (m : ℕ) := if m = n then x else f m
    refine ⟨fun m ↦ {g m}, fun m ↦ singleton_subset_iff.mpr ?_,
      fun _ ↦ Size.allows_singleton _ _, subset_closure (mem_iUnion.mpr ⟨n, ?_⟩)⟩
    · by_cases hm : m = n
      · simpa [g, hm] using hx
      · simpa [g, hm] using hf m
    · simp [g]
  have he : x = univ := by
    by_contra he
    have hxo : IsOpen ({x} : Set (Set X)) := fun hu ↦ (he hu.symm).elim
    obtain ⟨W, hw, hW⟩ := mem_closure_iff.mp (hs 0) _ hxo (mem_singleton x)
    exact hx ⟨0, (mem_singleton_iff.mp hw) ▸ hW⟩
  subst x
  let U (n : ℕ) := {V ∈ S n | IsOpen V}
  have hu (n : ℕ) : Legal .compact (U n) := by
    have hc : Covers .compact (U n) := by
      intro K hk
      obtain ⟨V, hv, hV⟩ := mem_closure_iff.mp (hs n) (supersets K) (open_supersets hk)
        ⟨isOpen_univ, subset_univ _⟩
      exact ⟨V, ⟨hV, hv.1⟩, hv.2⟩
    obtain ⟨V, hv, -⟩ := hc ∅ isCompact_empty
    exact ⟨⟨V, hv⟩, fun _ hv ↦ hv.2, fun _ hv ↦ hx ⟨n, hv.1⟩, hc⟩
  obtain ⟨W, hw, hc⟩ := select_one h U hu
  refine ⟨fun n ↦ {W n}, fun n ↦ singleton_subset_iff.mpr (hw n).1,
    fun _ ↦ Size.allows_singleton _ _, ?_⟩
  have ho : ∀ V ∈ range W, IsOpen V := by
    rintro _ ⟨n, rfl⟩
    exact (hw n).2
  exact closure_mono (range_subset_iff.mpr fun n ↦ mem_iUnion.mpr ⟨n, rfl⟩)
    (closure_of_cover hc ho)

private theorem groups (hr : MillerReaping) (hg : MillerGrouping)
    (h : Wins .compact .one .sequence X) {U : Set (Set X)} (hu : Legal .compact U) :
    ∃ B : ℕ → Set (Set X), (∀ n, (B n).Finite ∧ B n ⊆ U) ∧
      Pairwise (fun i j ↦ Disjoint (B i) (B j)) ∧
      ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, ∃ W ∈ B n, K ⊆ W := by
  let : T1Space (Set X) := test_t1
  let := strong h
  obtain ⟨B, hb, hd, he⟩ := ReznichenkoSpace.iff_sets.mp
    (ReznichenkoSpace.of_strongFan_reaping_grouping (X := Set X) hr hg) U univ
    (closure_of_cover hu.2.2.2 hu.2.1) (hu.2.2.1 (by intro h; cases h))
  refine ⟨B, hb, hd, fun K hk ↦ ?_⟩
  filter_upwards [he _ (open_supersets hk) ⟨isOpen_univ, subset_univ _⟩] with n hn
  obtain ⟨W, hw, hW⟩ := hn
  exact ⟨W, hw, hW.2⟩

end CompactGroups

/-- Eventual compact selections hold under reaping and grouping for
every k-Rothberger space. -/
theorem EventualCompactSelection.of_reaping_grouping (hr : MillerReaping) (hg : MillerGrouping)
    (h : Wins .compact .one .sequence X) : EventualCompactSelection X := by
  classical
  intro U hu
  let D (n : ℕ) := {W : Set X | IsOpen W ∧ ∀ i ≤ n, ∃ V ∈ U i, W ⊆ V}
  have hd (n : ℕ) : Legal .compact (D n) := by
    have hc : Covers .compact (D n) := by
      intro K hk
      choose V hv hV using fun i ↦ (hu i).2.2.2 K hk
      refine ⟨⋂ i ∈ Finset.range (n + 1), V i, ⟨isOpen_biInter_finset fun i _ ↦
        (hu i).2.1 _ (hv i), fun i hi ↦ ?_⟩, subset_iInter₂ fun i _ ↦ hV i⟩
      exact ⟨V i, hv i, biInter_subset_of_mem (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))⟩
    obtain ⟨W, hw, -⟩ := hc _ isCompact_empty
    refine ⟨⟨W, hw⟩, fun _ hv ↦ hv.1, ?_, hc⟩
    intro hn hall
    obtain ⟨V, hv, hV⟩ := hall.2 n le_rfl
    exact (hu n).2.2.1 hn ((univ_subset_iff.mp hV) ▸ hv)
  obtain ⟨W, hw, hc⟩ := CompactGroups.select_one h D hd
  have hU : Legal .compact (range W) := by
    refine ⟨range_nonempty _, ?_, ?_, hc⟩
    · rintro _ ⟨n, rfl⟩
      exact (hw n).1
    · rintro hn ⟨n, he⟩
      exact (hd n).2.2.1 hn (he ▸ hw n)
  obtain ⟨B, hb, hdis, he⟩ := CompactGroups.groups hr hg h hU
  have late (i : ℕ) : ∀ᶠ j in atTop, W i ∉ B j := by
    by_cases hi : ∃ k, W i ∈ B k
    · obtain ⟨k, hk⟩ := hi
      filter_upwards [eventually_gt_atTop k] with j hj
      exact fun hh ↦ disjoint_left.mp (hdis hj.ne) hk hh
    · exact Eventually.of_forall fun j hj ↦ hi ⟨j, hj⟩
  have good (n : ℕ) : ∃ j ≥ n, ∀ V ∈ B j, ∃ P ∈ U n, V ⊆ P := by
    have ha : ∀ᶠ j in atTop, ∀ i ∈ Iio n, W i ∉ B j :=
      (eventually_all_finite (finite_Iio n)).mpr fun i _ ↦ late i
    obtain ⟨j, hj, hj'⟩ := ((eventually_ge_atTop n).and ha).exists
    refine ⟨j, hj, fun V hv ↦ ?_⟩
    obtain ⟨i, rfl⟩ := (hb j).2 hv
    exact (hw i).2 n (le_of_not_gt fun hi ↦ hj' i hi hv)
  choose j hj hj' using good
  choose! P hp hp' using hj'
  refine ⟨fun n ↦ P n '' B (j n), fun n ↦ ⟨image_subset_iff.mpr (hp n),
    (hb (j n)).1.image _⟩, fun K hk ↦ ?_⟩
  obtain ⟨m, hm⟩ := eventually_atTop.mp (he K hk)
  filter_upwards [eventually_ge_atTop m] with n hn
  obtain ⟨V, hv, hs⟩ := hm (j n) (hn.trans (hj n))
  exact ⟨P n V, mem_image_of_mem _ hv, hs.trans (hp' n V hv)⟩

/-- Eventual compact selections hold under the Miller principles for
every k-Rothberger space. -/
theorem EventualCompactSelection.of_miller (hm : MillerPrinciples)
    (h : Wins .compact .one .sequence X) : EventualCompactSelection X :=
  .of_reaping_grouping hm.1 hm.2.1 h

end TopologyByExample.CoverGames
