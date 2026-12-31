/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneStagesFinite
public import TopologyByExample.Theorems.StarSeparated
import all TopologyByExample.Theorems.StarCovering

/-!
# Counting star selections by compact-finite sets

Even without separation, a set meeting each member of an open cover in
at most one point is compact-finite. Countability of these sets therefore
gives countable star selections. With point-countable refinements at
varying levels this yields countable subcovers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OnePointTests

open RadialMore CoverGames StarCover

variable {X : Type*} [TopologicalSpace X]

/-- A compact set lies in a finite union of members of the cover. -/
private theorem compact_finite_of_separated {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v)
    (hc : ⋃₀ V = univ) {D : Set X} (hd : ∀ v ∈ V, (D ∩ v).Subsingleton) :
    D ∈ compactFinite X := by
  intro K hk
  obtain ⟨F, hf, hfin, hcov⟩ := hk.elim_finite_subcover_image ho
    (by rw [← sUnion_eq_biUnion, hc]; exact subset_univ _)
  refine (hfin.biUnion (t := fun v ↦ D ∩ v) fun v hv ↦ (hd v (hf hv)).finite).subset
    fun x hx ↦ ?_
  obtain ⟨v, hv, hxv⟩ := mem_iUnion₂.mp (hcov hx.2)
  exact mem_iUnion₂.mpr ⟨v, hv, hx.1, hxv⟩

/-- A countable set with full star comes from a maximal separated subset. -/
theorem strong_star_of_points [Weak (OnePoint X)]
    (h : ∀ x : X, IsCompact (closure {x})) : StronglyStarLindelof X := by
  intro V ho hc
  obtain ⟨D, hd, he⟩ := exists_separated_star hc
  exact ⟨D, countable_compact_finite h _ (compact_finite_of_separated ho hc hd), he⟩

/-- Restrict the star selection to a prescribed subset, still testing
compact-finiteness in the whole space. -/
private theorem countable_star (h : ∀ D ∈ compactFinite X, D.Countable)
    {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v) (hc : ⋃₀ V = univ) (S : Set X) :
    ∃ C ⊆ S, C.Countable ∧ ∀ x ∈ S, ∃ v ∈ V, x ∈ v ∧ ∃ y ∈ C, y ∈ v := by
  let W : Set (Set X) := insert Sᶜ ((fun v ↦ S ∩ v) '' V)
  have hw : ⋃₀ W = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ S
    · obtain ⟨v, hv, hxv⟩ := Refinements.member hc x
      exact mem_sUnion.mpr ⟨S ∩ v, Or.inr ⟨v, hv, rfl⟩, hx, hxv⟩
    exact mem_sUnion.mpr ⟨Sᶜ, Or.inl rfl, hx⟩
  obtain ⟨D, hd, he⟩ := exists_separated_star hw
  refine ⟨D ∩ S, inter_subset_right, h _ (compact_finite_of_separated ho hc ?_),
    fun x hx ↦ ?_⟩
  · intro v hv x hx y hy
    exact hd (S ∩ v) (Or.inr ⟨v, hv, rfl⟩) ⟨hx.1.1, hx.1.2, hx.2⟩
      ⟨hy.1.1, hy.1.2, hy.2⟩
  obtain ⟨U, hu, hxu, y, hy, hyu⟩ := mem_star.mp (he.symm ▸ mem_univ x)
  rcases hu with rfl | ⟨v, hv, rfl⟩
  · exact (hxu hx).elim
  exact ⟨v, hv, hxu.2, y, ⟨hy, hyu.1⟩, hyu.2⟩

/-- If all compact-finite sets are countable and each point belongs to
only countably many members of some level of an open refinement, a
countable collection of stars yields a countable subcover. -/
theorem lindelof_of_stars (hc : ∀ D ∈ compactFinite X, D.Countable)
    (h : CoverRefinable X fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Countable) :
    LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun U ho hu ↦ ?_⟩
  obtain ⟨V, hv, hf⟩ := h.refineCover (range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hu)
  let S (n : ℕ) := {x : X | {v ∈ V n | x ∈ v}.Countable}
  choose C hs hcnt hstar using fun n ↦ countable_star hc (hv n).isOpen (hv n).cover (S n)
  let W := ⋃ n : ℕ, ⋃ c ∈ C n, {v ∈ V n | c ∈ v}
  have hw : W.Countable := countable_iUnion fun n ↦
    (hcnt n).biUnion fun _ hcn ↦ hs n hcn
  have : Countable W := hw.to_subtype
  have hpick (w : W) : ∃ i, w.val ⊆ U i := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp w.property
    obtain ⟨_, _, hw, _⟩ := mem_iUnion₂.mp hn
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := (hv n).refines _ hw
    exact ⟨i, hi⟩
  choose f hfU using hpick
  refine ⟨range f, countable_range _, fun x _ ↦ ?_⟩
  obtain ⟨n, hn⟩ := hf x
  obtain ⟨v, hvn, hxv, c, hcn, hcv⟩ := hstar n x hn
  have hwv : v ∈ W := mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨c, hcn, hvn, hcv⟩⟩
  let w : W := ⟨v, hwv⟩
  exact mem_iUnion₂.mpr ⟨f w, mem_range_self w, hfU w hxv⟩

end TopologyByExample.OnePointTests
